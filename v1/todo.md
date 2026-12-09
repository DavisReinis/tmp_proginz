# Atlikušie darbi (v1)

Sagatavots 2026-12-09 pēc datubāzes un funkciju izmaiņām zarā `big_fixes_Davis`.
Saraksts aptver to, ko šīs izmaiņas skāra. Tas nav visa dokumenta pārbaude.

## Mūsu izmaiņas: kas vēl jāpielāgo

### Lietotāja saskarne (3.3. nodaļa)

- [ ] **Iestatījumu skats:** nav slēdža atrašanās vietas redzamībai (`LM_09`). Pēc noklusējuma tā ir izslēgta, tāpēc skatā to nevar ieslēgt. Jāmaina teksts un attēls (`skats_3_3_30_1.png`).
- [ ] **Iestatījumu skats:** slēdzis "Messages from other travelers" neatbilst iestatījumam "neverificētu lietotāju paziņojumu klusināšana" (`klusinat_neverificetos`). Jāprecizē nosaukums vai nozīme.
- [ ] **Reģistrācijas skats:** nav `LM_01` neobligāto lauku (profila apraksts, atrašanās vieta, dzimšanas datums, dzimums). Pietiktu ar teikumu, ka tos var aizpildīt vēlāk profilā.
- [ ] **Mans profils skats:** pie "Edit profile" nav uzskaitīts, ko var rediģēt, tostarp jaunie `LM_03` lauki (dzimums, valsts, pilsēta, atrašanās vieta).
- [ ] **Saderības skats:** nav `SM_02` filtru (vecums, rādiuss, dzimums).
- [ ] **Pieslēgšanās skats:** minēti `EMSG_10`–`EMSG_12`, bet ne `EMSG_13` (virslietotāja aktīvais periods).
- [ ] **Moderācijas skati:** 3.3. nodaļā un navigācijas kartē nav neviena virslietotāja vai administratora skata, arī jaunajai funkcijai `MD_09`.

### Datu plūsmu diagrammas

- [ ] **Lietotāju moduļa DPD2:** `LM_01` un `LM_03` ievaddatu uzrakstos nav jauno lauku.
- [ ] **Kartes moduļa DPD2:** `MP_01` saglabā lietotāja koordinātas, bet diagrammā nav plūsmas uz "Lietotāju dati".

### Funkcijas un datubāze

- [ ] **Ceļojuma grupas arhivēšana:** 3.2. nodaļā teikts, ka pēc ceļojuma beigām sistēma iestata `arhivets` uz TRUE, bet 2.2. nodaļā nav funkcijas, kas to dara.
- [ ] **Deaktivizācijas termiņa beigas:** statusu atjauno tikai `LM_05` un `LM_06` pieslēdzoties. Līdz tam lietotājs netiek rādīts meklēšanā un kartē.
- [ ] **Bloķēta lietotāja saturs:** nav aprakstīts, vai tā ieraksti, tikšanās un grupas paliek redzamas.
- [ ] **`db.typ` funkciju saraksti (C/R/U/D):** jāpārbauda arī attiecībā uz jaunajiem laukiem (sk. `CLAUDE.md` TODO).

## Atliktie lielie darbi

- [ ] **Moderācijas dati:** nav tabulu ziņojumiem (`moderacijas_zinojums`), auditācijas žurnālam (`auditacijas_zurnals`), brīdinājumiem un platformas noteikumiem. Nekur netiek saglabāts bloķēšanas, deaktivizēšanas, atjaunošanas vai dzēšanas iemesls. Saistītie `//todo` ir `main.typ`.
- [ ] **Saderības aprēķins (`SM_02`):** kārtošana vienādu procentu gadījumā un lietotāji bez MBTI testa. Nav prioritāte.

## Jāzina

- `assets/ModeracijasDPD2.png` un `assets/SaderibaDPD2.png` nav avota failu. Tie laboti tieši attēlā.
- `problems.md` daļa problēmu jau ir atrisināta, saraksts nav atjaunots.
- Pamanīts garāmejot: reģistrācijas skata attēlā (`image13.png`) izvēles rūtiņa pārklāj tekstu "I agree".
