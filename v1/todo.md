# Atlikušie darbi (v1)

Sagatavots 2026-12-09 pēc datubāzes un funkciju izmaiņām zarā `big_fixes_Davis`.
Saraksts aptver to, ko šīs izmaiņas skāra. Tas nav visa dokumenta pārbaude.

## Mūsu izmaiņas: kas vēl jāpielāgo

### Lietotāja saskarne (3.3. nodaļa)

- [ ] **Iestatījumu skats:** nav slēdža atrašanās vietas redzamībai (`LM_09`). Pēc noklusējuma tā ir izslēgta, tāpēc skatā to nevar ieslēgt. Jāmaina teksts un attēls (`skats_3_3_30_1.png`).
- [ ] **Iestatījumu skats:** slēdzis "Messages from other travelers" neatbilst iestatījumam "neverificētu lietotāju paziņojumu klusināšana" (`klusinat_neverificetos`). Jāprecizē nosaukums vai nozīme.
- [ ] **Reģistrācijas skats:** nav `LM_01` neobligāto lauku (profila apraksts, atrašanās vieta, dzimšanas datums, dzimums). Pietiktu ar teikumu, ka tos var aizpildīt vēlāk profilā.
- [ ] **Mans profils skats:** pie "Edit profile" nav uzskaitīts, ko var rediģēt, tostarp jaunie `LM_03` lauki (dzimums, valsts, pilsēta, atrašanās vieta).
- [ ] **Iestatījumu skats:** pie "Push notifications" minēti "nearby matches", bet šāda paziņojuma vairs nav.
- [ ] **Saderības skats:** nav `SM_02` filtru (vecums, rādiuss, dzimums).
- [ ] **Pieslēgšanās skats:** minēti `EMSG_10`–`EMSG_12`, bet ne `EMSG_13` (virslietotāja aktīvais periods).
- [ ] **Moderācijas skati:** 3.3. nodaļā un navigācijas kartē nav neviena virslietotāja vai administratora skata. Trūkst:
  - ziņojumu saraksts un izskatīšana (`MD_02`, `MD_10`);
  - publicētā satura pārraudzība (`MD_03`);
  - darbības ar saturu un kontiem (`MD_04`–`MD_09`), ar saiti uz ziņojumu;
  - virslietotāju kontu pārvaldība un darbību žurnāls (`AM_01`–`AM_05`).
- [ ] **Ziņošanas iespēja citos skatos:** `MD_01` ļauj ziņot par profilu, ierakstu, komentāru, tikšanos un grupu, bet 3.3. nodaļā ziņošana minēta tikai cita lietotāja profila un sarunas skatā. Jāpapildina sākuma, kartes (tikšanās) un ceļojuma grupas skati.

### Datu plūsmu diagrammas

- [ ] **Lietotāju moduļa DPD2:** `LM_01` un `LM_03` ievaddatu uzrakstos nav jauno lauku.
- [ ] **Lietotāju moduļa DPD2:** `LM_04` anonimizē moderācijas ziņojumus un žurnālu, bet diagrammā nav plūsmas uz šīm datu krātuvēm.
- [ ] **Ziņojumapmaiņu moduļa DPD2:** `CH_04` raksta "Paziņojuma vēstures ierakstu", bet paziņojumu vēsture netiek glabāta.
- [ ] **Lietotāju moduļa DPD2:** `LM_05`–`LM_07` saglabā vai dzēš push žetonu, bet diagrammā tas nav parādīts.
- [ ] **Kartes moduļa DPD2:** `MP_01` saglabā lietotāja koordinātas, bet diagrammā nav plūsmas uz "Lietotāju dati".


### Moderācijas loģika

- [ ] **Drukas kļūda:** `MD_04`–`MD_07` ievaddatos pēc "neobligāts lauks" ir lieka iekava.

### Funkcijas un datubāze

- [ ] **Push žetons bloķētiem kontiem:** `MD_06`, `MD_07` un `AM_04` pārtrauc sesijas, bet nedzēš `push_zetons`, tāpēc šāds lietotājs joprojām saņem paziņojumus.
- [ ] **Ceļojuma grupas arhivēšana:** 3.2. nodaļā teikts, ka pēc ceļojuma beigām sistēma iestata `arhivets` uz TRUE, bet 2.2. nodaļā nav funkcijas, kas to dara.
- [ ] **Deaktivizācijas termiņa beigas:** statusu atjauno tikai `LM_05` un `LM_06` pieslēdzoties. Līdz tam lietotājs netiek rādīts meklēšanā un kartē.
- [ ] **Bloķēta lietotāja saturs:** nav aprakstīts, vai tā ieraksti, tikšanās un grupas paliek redzamas.
- [ ] **Brīdinājumi:** tos nosūta tikai kā push paziņojumu. Ja lietotājs push paziņojumus ir izslēdzis, par brīdinājumu viņš neuzzina.
- [ ] **Ziņojumi par komentāriem:** par komentāru var ziņot, bet `MD_03` komentārus neparāda.
- [ ] **`db.typ` funkciju saraksti (C/R/U/D):** daudz kļūdu, jāpārbauda tabula pa tabulai. Piemēri:
  - `seko` lasīšana "nav paredzēts", bet `SP_01` to lasa;
  - `lietotajs_valoda` lasīšana "nav paredzēts", bet `SP_07` rāda valodas;
  - `blokesana` trūkst `SM_02`, `MP_02`;
  - `lietotajs` trūkst `SM_02`, `SM_04`, `MP_02`, `IN_02`;
  - `tiksanas` trūkst `MP_01`, `MD_03`.

## Atliktie lielie darbi

- [ ] **Saderības aprēķins (`SM_02`):** kārtošana vienādu procentu gadījumā un lietotāji bez MBTI testa. Nav prioritāte.

## Jāzina

- `assets/SaderibaDPD2.png` nav avota faila, tas labots tieši attēlā. Moderācijas un administrēšanas DPD2 ģenerē `tools/gen_dpd_drawio.py`.
- `problems.md` daļa problēmu jau ir atrisināta, saraksts nav atjaunots.
- Pamanīts garāmejot: reģistrācijas skata attēlā (`image13.png`) izvēles rūtiņa pārklāj tekstu "I agree".
