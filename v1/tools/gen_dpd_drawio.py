"""Moderācijas un administrēšanas moduļa 2. līmeņa DPD (draw.io).

    python tools/gen_dpd_drawio.py

Izveido assets/drawio/ModeracijasDPD2.drawio un AdministresanasDPD2.drawio.
Eksportējiet uz assets/ar tādu pašu nosaukumu .png (drawio -x -f png -s 2 -b 10).
UZMANĪBU: palaišana pārraksta draw.io failus un jūsu sakārtojumu.
"""
import os
from xml.sax.saxutils import quoteattr

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BOX = "rounded=0;html=1;whiteSpace=wrap;fillColor=none;fontSize=13;"
PROC = "ellipse;html=1;whiteSpace=wrap;fillColor=#ffffff;fontSize=13;"
STORE = "shape=partialRectangle;left=0;right=0;strokeWidth=2;html=1;whiteSpace=wrap;fillColor=#ffffff;fontSize=13;"
EDGE = "endArrow=block;endFill=1;html=1;rounded=0;jumpStyle=arc;jumpSize=8;"
TEXT = "text;html=1;whiteSpace=nowrap;fontSize=11;align={};verticalAlign=bottom;"
CX, RX, RY = 640, 115, 42          # procesu kolonna
LEFT = 200                         # lietotāju rāmju labā mala


class Page:
    def __init__(self):
        self.cells, self.n = [], 1

    def _id(self):
        self.n += 1
        return f"c{self.n}"

    def node(self, value, style, x, y, w, h):
        self.cells.append(f'<mxCell id="{self._id()}" value={quoteattr(value)} style="{style}" vertex="1" parent="1">'
                          f'<mxGeometry x="{x:.0f}" y="{y:.0f}" width="{w:.0f}" height="{h:.0f}" as="geometry"/></mxCell>')

    def edge(self, *pts):
        mid = "".join(f'<mxPoint x="{x:.0f}" y="{y:.0f}"/>' for x, y in pts[1:-1])
        self.cells.append(f'<mxCell id="{self._id()}" value="" style="{EDGE}" edge="1" parent="1"><mxGeometry relative="1" as="geometry">'
                          f'<mxPoint x="{pts[0][0]:.0f}" y="{pts[0][1]:.0f}" as="sourcePoint"/>'
                          f'<mxPoint x="{pts[-1][0]:.0f}" y="{pts[-1][1]:.0f}" as="targetPoint"/>'
                          f'<Array as="points">{mid}</Array></mxGeometry></mxCell>')

    def label(self, text, x, y, align="center"):
        w = 270
        x0 = {"center": x - w / 2, "left": x, "right": x - w}[align]
        self.node(text, TEXT.format(align), x0, y - 32, w, 30)

    def process(self, name, ident, cy):
        self.node(f"{name}<br>{ident}", PROC, CX - RX, cy - RY, 2 * RX, 2 * RY)

    def entity(self, name, y, h, inner=True):
        self.node("" if inner else name, BOX, 10, y, LEFT - 10, h)
        if inner:
            self.node(name, BOX, 28, y + 18, LEFT - 46, h - 36)

    def store(self, name, x, y, w=220):
        self.node(name, STORE, x, y, w, 46)

    def save(self, name):
        path = os.path.join(ROOT, "assets", "drawio", name + ".drawio")
        with open(path, "w", encoding="utf-8") as fh:
            fh.write(f'<mxfile host="app.diagrams.net"><diagram name="{name}" id="{name}"><mxGraphModel><root>'
                     '<mxCell id="0"/><mxCell id="1" parent="0"/>' + "".join(self.cells)
                     + "</root></mxGraphModel></diagram></mxfile>")
        print("OK", path)


def side(cy, dy):
    """x koordināta procesa ovāla malā augstumā cy+dy (attālums no centra)."""
    return RX * (1 - (dy / RY) ** 2) ** 0.5


def flow_in(p, cy, text):
    p.edge((LEFT, cy - 18), (CX - side(cy, 18), cy - 18))
    p.label(text, (LEFT + CX - RX) / 2 + 10, cy - 19)


def flow_out(p, cy, text):
    p.edge((CX - side(cy, 18), cy + 18), (LEFT, cy + 18))
    p.label(text, (LEFT + CX - RX) / 2 + 10, cy + 36)


def to_store(p, cy, dy, lane, store_y, text):
    """process -> krātuve pa vertikālu joslu; store_y - krātuves mala, kurā ienāk."""
    x = CX + side(cy, dy)
    p.edge((x, cy + dy), (lane, cy + dy), (lane, store_y))
    p.label(text, CX + RX + 8, cy + dy - 1, "left")


def from_store(p, cy, dy, lane, store_y, text):
    x = CX + side(cy, dy)
    p.edge((lane, store_y), (lane, cy + dy), (x, cy + dy))
    p.label(text, CX + RX + 8, cy + dy - 1, "left")


def moderation():
    p = Page()
    order = ["01", "02", "10", "03", "04", "05", "06", "07", "08", "09"]
    Y = {k: 80 + 140 * i for i, k in enumerate(order)}
    names = {"01": "Ziņot par profilu<br>vai saturu", "02": "Apskatīt ziņojumus", "10": "Izskatīt ziņojumu",
             "03": "Apskatīt visu<br>publicēto saturu", "04": "Dzēst lietotāja<br>saturu", "05": "Izdot brīdinājumu",
             "06": "Bloķēt lietotāju", "07": "Uz laiku<br>deaktivizēt kontu", "08": "Rediģēt lietotāja<br>profilu",
             "09": "Atjaunot konta<br>piekļuvi"}
    p.entity("Verificēts<br>reģistrēts lietotājs", 20, 120)
    p.entity("Virslietotājs<br>un<br>administrators", Y["02"] - 60, Y["09"] - Y["02"] + 120)
    for k in order:
        p.process(names[k], "MD_" + k, Y[k])
    inputs = {"01": ("Objekta ID, kategorija, apraksts", "Apstiprinājums"),
              "02": ("Filtri (statuss, kategorija, datumi)", "Ziņojumu saraksts"),
              "10": ("Ziņojuma ID, statuss, lēmums", "Apstiprinājums"),
              "03": ("Filtri (veids, lietotājs, datumi)", "Publicētā satura saraksts"),
              "04": ("Satura ID, noteikuma nr., paskaidrojums, ziņojuma ID", "Apstiprinājums"),
              "05": ("Lietotāja ID, noteikuma nr., paskaidrojums, ziņojuma ID", "Apstiprinājums"),
              "06": ("Lietotāja ID, noteikuma nr., iemesls, ziņojuma ID", "Apstiprinājums"),
              "07": ("Lietotāja ID, dienas, noteikuma nr., iemesls, ziņojuma ID", "Apstiprinājums"),
              "08": ("Lietotāja ID, labojamie lauki, iemesls, ziņojuma ID", "Apstiprinājums"),
              "09": ("Konta ID, iemesls", "Apstiprinājums")}
    for k, (a, b) in inputs.items():
        flow_in(p, Y[k], a)
        flow_out(p, Y[k], b)

    # paziņojumu notikumi uz ziņojumapmaiņu moduli (CH_04)
    mid = Y["04"] + 75
    p.node("Ziņojumapmaiņas<br>modulis", PROC, 920, mid - 28, 220, 56)
    for k, y_from, y_to, text in (("04", Y["04"] + RY - 4, mid - 10, "Satura dzēšanas notikums"),
                                  ("05", Y["05"] - RY + 4, mid + 10, "Brīdinājuma notikums")):
        p.edge((CX + 50, y_from), (CX + 50, y_to), (924, y_to))
        p.label(text, CX + RX + 8, y_to - 1, "left")

    # Moderācijas dati (ziņojumi)
    S, top = 920, Y["02"] - 23
    p.store("Moderācijas dati", S, top)
    to_store(p, Y["01"], 0, S + 40, top, "Jauns ziņojums")
    p.edge((S, Y["02"]), (CX + RX, Y["02"]))
    p.label("Iesniegtie ziņojumi", CX + RX + 8, Y["02"] - 1, "left")
    from_store(p, Y["10"], -18, S + 70, top + 46, "Ziņojuma dati")
    to_store(p, Y["10"], 18, S + 150, top + 46, "Statuss, lēmums")

    # Publicētā satura dati
    top = (Y["03"] + Y["04"]) // 2 - 23
    p.store("Publicētā satura dati", S, top)
    from_store(p, Y["03"], 0, S + 60, top, "Ieraksti, tikšanās, grupas")
    to_store(p, Y["04"], -18, S + 150, top + 46, "Saturs dzēsts vai arhivēts")

    # Lietotāju dati
    top = (Y["07"] + Y["08"]) // 2 - 23
    p.store("Lietotāju dati", S, top)
    to_store(p, Y["06"], -18, S + 190, top, "Statuss: bloķēts")
    to_store(p, Y["07"], -18, S + 130, top, "Statuss, beigu termiņš")
    from_store(p, Y["07"], 0, S + 90, top, "Konta statuss")
    from_store(p, Y["08"], -18, S + 30, top + 46, "Profila dati")
    to_store(p, Y["08"], 0, S + 70, top + 46, "Atjaunotie profila dati")
    from_store(p, Y["09"], -18, S + 130, top + 46, "Konta statuss")
    to_store(p, Y["09"], 0, S + 180, top + 46, "Statuss: aktīvs")

    # Audita žurnāls
    A, top = 1190, (Y["06"] + Y["07"]) // 2 - 23
    p.store("Audita žurnāla dati", A, top)
    to_store(p, Y["04"], 18, A + 180, top, "Darbības ieraksts")
    to_store(p, Y["05"], 0, A + 120, top, "Brīdinājuma ieraksts")
    to_store(p, Y["06"], 18, A + 60, top, "Darbības ieraksts")
    to_store(p, Y["07"], 18, A + 60, top + 46, "Darbības ieraksts")
    to_store(p, Y["08"], 24, A + 120, top + 46, "Darbības ieraksts")
    to_store(p, Y["09"], 24, A + 180, top + 46, "Darbības ieraksts")
    p.save("ModeracijasDPD2")


def administration():
    p = Page()
    Y = {k: 150 + 140 * i for i, k in enumerate(["01", "02", "03", "04", "05"])}
    names = {"01": "Izveidot<br>virslietotāja kontu", "02": "Norādīt aktīvo<br>periodu",
             "03": "Apskatīt<br>virslietotāju darbības", "04": "Ātri deaktivizēt<br>virslietotāja kontu",
             "05": "Dzēst virslietotāja<br>kontu"}
    inputs = {"01": ("Lietotājvārds, e-pasts, parole", "Paziņojums par konta izveidi"),
              "02": ("Konta ID, aktivizācijas un deaktivizācijas laiki", "Paziņojums par saglabāšanu"),
              "03": ("Filtri (konts, darbības veids, datumi)", "Virslietotāju darbību saraksts"),
              "04": ("Konta ID, deaktivizācijas iemesls", "Paziņojums par deaktivizāciju"),
              "05": ("Konta ID, iemesls, apstiprinājums", "Apstiprinājuma vaicājums, paziņojums")}
    p.entity("Administrators", Y["01"] - 60, Y["05"] - Y["01"] + 120)
    for k in Y:
        p.process(names[k], "AM_" + k, Y[k])
        flow_in(p, Y[k], inputs[k][0])
        flow_out(p, Y[k], inputs[k][1])

    S = 920
    p.store("Lietotāju dati", S, 10)
    from_store(p, Y["01"], -18, S + 20, 56, "Esošie konti")
    to_store(p, Y["01"], 0, S + 55, 56, "Jauns virslietotāja konts")
    to_store(p, Y["02"], -18, S + 95, 56, "Aktīvais periods")
    to_store(p, Y["04"], -18, S + 140, 56, "Statuss: deaktivizēts")
    to_store(p, Y["05"], -18, S + 185, 56, "Konta dzēšana")

    A, top = 1180, Y["05"] + 100
    p.store("Audita žurnāla dati", A, top, 240)
    to_store(p, Y["01"], 18, A + 210, top, "Darbības ieraksts")
    to_store(p, Y["02"], 18, A + 170, top, "Darbības ieraksts")
    from_store(p, Y["03"], 0, A + 130, top, "Žurnāla ieraksti")
    to_store(p, Y["04"], 18, A + 80, top, "Darbības ieraksts")
    to_store(p, Y["05"], 18, A + 40, top, "Darbības ieraksts, iemesls")
    p.save("AdministresanasDPD2")


moderation()
administration()
