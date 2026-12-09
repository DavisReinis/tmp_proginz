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
- [ ] **Tikšanās izveides skats:** nav lauka norises vietai, lai gan `ET_01` to prasa. Kartes poga "My interests" nav saistīta ar tikšanām (`veids` ir brīvs teksts).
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
- [ ] **MBTI rezultātu plūsmas:** `SM_04` un `SP_07` nolasa MBTI rezultātu, bet saderības un sociālo plūsmu DPD2 (un 1. līmeņa DPD sociālo plūsmu modulim) šādas plūsmas nav.
- [ ] **Krātuvju nosaukumi:** 1. līmeņa DPD ir "Pārkāpumu un moderācijas dati", bet 2. līmenī "Moderācijas dati" un "Audita žurnāla dati".
- [ ] **Saderības DPD2:** `SM_03` un `SM_04` nolasa un saglabā saderības rezultātus, bet diagrammā nav bultu uz "Saderības dati".
- [ ] **Saderības kārtošana:** vienādu procentu gadījumā nav noteikta secība (`//todo: tiebreaker` `SM_02`).
- [ ] **Interešu un valodu nolasīšana DPD2:** `LM_03`, `SM_02`, `SM_04`, `SP_07` nolasa interešu un valodu sarakstus, bet bultu nav.
- [ ] **Čata DPD2:** `CH_02` atjaunina piegādes statusu, bet diagrammā ir tikai lasīšana.
- [ ] **Sociālo plūsmu DPD2:** `SP_01` un `SP_06` lasa sekošanas saites, bet bultu nav.
- [ ] **Bloķēto saraksts DPD2:** `SM_02` un `MP_02` lasa čata bloķēšanas sarakstu, bet bultu nav.
- [ ] **Notikumu DPD2:** `ET_01` ievades uzrakstā nav tikšanās vietas.
- [ ] **Kartes DPD2:** `MP_01` nolasa tikšanās un vietas, bet diagrammā nav krātuves "Notikumu un grupu dati".
- [ ] **Sociālo plūsmu DPD2:** `SP_04` nolasa un dzēš esošo atzīmi, `SP_02` pārbauda esošu kopīgošanu, `SP_04` un `SP_05` nolasa ierakstu un komentārus, bet bultu nav.
- [ ] **Moderācijas DPD2:** `MD_01` un `MD_04` nolasa saturu autora noteikšanai, bultu nav.
- [ ] **Kartes moduļa DPD2:** `MP_01` saglabā lietotāja koordinātas, bet diagrammā nav plūsmas uz "Lietotāju dati".


### Moderācijas loģika

- [ ] **Drukas kļūda:** `MD_04`–`MD_07` ievaddatos pēc "neobligāts lauks" ir lieka iekava.

### Funkcijas un datubāze

- [ ] **Deaktivizācijas termiņa beigas:** statusu atjauno tikai `LM_05` un `LM_06` pieslēdzoties. Līdz tam lietotājs netiek rādīts meklēšanā un kartē.
- [ ] **Bloķēta lietotāja saturs:** nav aprakstīts, vai tā ieraksti, tikšanās un grupas paliek redzamas.
- [ ] **Sevis bloķēšana un sekošana:** `CH_03` un `SP_06` nepārbauda, vai lietotājs nebloķē vai neseko pats sev.
- [ ] **Lietotnes valoda:** 2.3.2. prasa četras lietotnes valodas, bet to izvēle nekur netiek glabāta.
- [ ] **`SP_04`, `SP_05`:** nepārbauda piekļuvi ierakstam "tikai sekotājiem" un neaizliedz atzīmēt vai komentēt paša ierakstu.
- [ ] **`ET_03`:** neapraksta, kā nosaka galamērķa valsti un pilsētu (kā `ET_01`).
- [ ] **Mediju faili:** nav pateikts, vai, dzēšot ierakstu vai kontu, tiek dzēsti arī paši faili (GDPR).
- [ ] **"Mans profils":** 3.3. rāda paša saturu, bet nevienai funkcijai tas nav piešķirts.
- [ ] **Ceļojuma grupu atrašana:** nav funkcijas, kas rāda vai meklē ceļojuma grupas pirms `ET_04`, un nav funkcijas "mans ceļojums", lai gan 3.3. Ceļojumu skatā ir "plānotā ceļojuma bloks".
- [ ] **Grupas izveides skats:** UI ir lauki "Description" un "Goals", kā arī "Destination or route", bet tabulā ir viens `apraksts` un viens galamērķis.
- [ ] **Teksta garums:** `apraksts`, `lemums` un `paskaidrojums` ir līdz 500 rakstzīmēm, bet funkcijas garumu nenorāda.
- [ ] **`MD_01`:** neliedz ziņot par sevi.
- [ ] **Žurnāla `satura_veids`:** kods "1 – lietotāja profils" netiek lietots, un 2.3. prasība uzskaita mazāk darbību nekā reāli reģistrē.
- [ ] **Brīdinājumi:** tos nosūta tikai kā push paziņojumu. Ja lietotājs push paziņojumus ir izslēdzis, par brīdinājumu viņš neuzzina.
- [ ] **Ziņojumi par komentāriem:** par komentāru var ziņot, bet `MD_03` komentārus neparāda.
- [ ] **`db.typ` funkciju saraksti (C/R/U/D):** daudz kļūdu, jāpārbauda tabula pa tabulai. Piemēri:
  - `seko` lasīšana "nav paredzēts", bet `SP_01` to lasa;
  - `lietotajs_valoda` lasīšana "nav paredzēts", bet `SP_07` rāda valodas;
  - `blokesana` trūkst `SM_02`, `MP_02`;
  - `lietotajs` trūkst `SM_02`, `SM_04`, `MP_02`, `IN_02`;
  - `tiksanas` trūkst `MP_01`, `MD_03`.

## Atliktie lielie darbi


## Jāzina

- `assets/SaderibaDPD2.png` nav avota faila, tas labots tieši attēlā. Moderācijas un administrēšanas DPD2 ģenerē `tools/gen_dpd_drawio.py`.
- `problems.md` daļa problēmu jau ir atrisināta, saraksts nav atjaunots.
- Pamanīts garāmejot: reģistrācijas skata attēlā (`image13.png`) izvēles rūtiņa pārklāj tekstu "I agree".
