#import "db.typ": *
#import "assets/template-fork/src/lib.typ": *
#show table: set text(size: 10pt)
#show table: set par(leading: 0.5em)

#show: ludf.with(
  title: "Ceļojumu plānošanas un ceļabiedru meklēšanas platforma",
  thesis-type: "bachelor",
  locale: "lv",
  labels: (
    thesis: (
      label: (
        bachelor: "PROGRAMMINŽENIERIJAS PRAKTISKAIS DARBS",
      ),
    ),
    title: (
      page: (
        authors: (
          plural: strong[Darba autori],
          singular: strong[Darba autors],
        ),
        advisors: (
          prefix: strong[Darba],
          singular: strong[vadītāja],
          plural: strong[vadītāji],
        ),
      ),
    ),
  ),
  authors: (
    (
      name: "Madara Luīze Verpakovska",
      code: "mv25071",
      location: [Rīga, Latvija],
      email: "mv25071@edu.lu.lv",
    ),
     (
      name: "Viktorija Mihailova ",
      code: "vm23071",
      location: [Rīga, Latvija],
      email: "vm23071@edu.lu.lv",
    ),
    (
      name: "Dāvis Reinis",
      code: "dr24039",
      location: [Rīga, Latvija],
      email: "dr24039@edu.lu.lv",
    ),
    (
      name: "Mariuss Krasavcevs",
      code: "mk25150",
      location: [Rīga, Latvija],
      email: "mk25150@edu.lu.lv",
    ),
     (
      name: "Annija Maslovska",
      code: "am25136",
      location: [Rīga, Latvija],
      email: "am25136@edu.lu.lv",
    ),
  ),
  advisors: (
    (
      title: "Dr. sc. comp.",
      name: "Laila Niedrīte",
    ),
  ),
  submission-date: datetime.today(),
  // submission-date: datetime(
  //   year: 2026,
  //   month: 1,
  //   day: 1,
  // ),
  // defaults to datetime.today()
  defense-date: datetime.today(),
  // defense-date: datetime(
  //   year: 2026,
  //   month: 1,
  //   day: 15,
  // ),
  place: "Rīga",
  bibliography: bibliography("bibliography.yml"),
  abstract: (
    primary: ( //anotacijas
      text: [Praktiskajā darbā ir izstrādāta koncepcija un funkcionalitātes apraksts jaunai starptautiskai sociālajai mobilajai lietotnei (iOS un Android vidēm), kas radīta, lai palīdzētu cilvēkiem atrast jaunus draugus un domubiedrus gan ikdienā, gan ceļojot. Lietotnes galvenais mērķis ir veicināt reālu draudzību veidošanos un kultūru apmaiņu, apvienojot sociālā tīkla, interešu kopienu un ceļošanas rīku priekšrocības. Aplikācija piedāvā integrētu sociālo plūsmu satura dalīšanai, kā arī interaktīvu pasaules karti, kas ļauj atklāt reāllaika notikumus. Lai nodrošinātu veiksmīgu komunikāciju un palīdzētu atrast cilvēkus ar līdzīgu pasaules uztveri, sistēmā ir iestrādāts draudzības saderības aprēķina mehānisms, kas balstās uz lietotāju interesēm un MBTI personības testu rezultātiem. Īpaša uzmanība darbā pievērsta aktivitāšu un tikšanos organizēšanas rīkiem, kā arī iespējai iepazīties ar vietējiem iedzīvotājiem vēl pirms ceļojuma, tādējādi radot uzticamu vidi, kas iedrošina ne tikai redzēt pasauli, bet iepazīt cilvēkus, kuri tajā dzīvo.],



       keywords: ( "Mobilā lietotne", "MBTI personības tests", "Sociālā lietotne", "Ceļošana",
    ),
    
    ),
    secondary: (
      text: [
   This practical work presents the concept and functional description of a new international social mobile application (for iOS and Android platforms), designed to help people find new friends and like-minded individuals both in their daily lives and while traveling. The main objective of the app is to foster real friendships and cultural exchange by combining the features of a social network, interest-based communities, and travel networking tools. The application offers an integrated social feed for content sharing, alongside an interactive world map that allows users to discover real-time events. To ensure successful communication and help users connect with people sharing similar mindsets, the system integrates a friendship compatibility mechanism based on user interests and MBTI personality test results. Special attention is given to the activity and meetup organization tools, as well as the feature enabling users to connect with locals before a trip. This creates a trusted environment that encourages users not just to see the world, but to get to know the people who live in it.
      ],

      
      keywords: ( "Mobile application", "MBTI test", "Social app", "Travel"
    ),
      ),
  ),
  description: [Programminženierijas praktiskais darbs: starptautiskas sociālās mobilās lietotnes (iOS un Android) ceļojumu plānošanai un ceļabiedru meklēšanai programmatūras prasību specifikācija un projektējuma apraksts.],
)


#set heading(numbering: none)
= Apzīmējumu saraksts

/ API: Application Programming Interface - Lietojumprogrammas saskarne.
/ Android: Mobilā operētājsistēma.
/ GDPR: General Data Protection Regulation - Vispārīgā datu aizsardzības regula (Regula (ES) 2016/679).
/ ID: Identification - Identifikācija.
/ iOS: Apple mobilā operētājsistēma.
/ MBTI: Myers-Briggs Type Indicator - Maiersas-Brigsas tipu indikators.
/ DPD: Datu plūsmas diagramma.
/ Push paziņojums: Paziņojums, ko lietotājs saņem mobilās ierīces saskarnē.
/ Ziņojums (sūdzība): Lietotāja iesniegta informācija virslietotājiem par noteikumus pārkāpjošu profilu vai saturu. Tas nav ne čata ziņa, ne sistēmas paziņojums.
/ OAuth2: Open Authorization - Atvērta standarta autorizācijas protokols.




= Ievads
==== Nolūks
Šis dokuments ir izstrādāts programminženierijas kursa praktiskā darba ietvaros. Dokuments paredzēts, lai aprakstītu izstrādājamās lietotnes vispārējo aprakstu,  funkcionālās un nefunkcionālās prasības, darbības procesus, kā arī lietotnes projektējumu. Dokuments paredzēts izstrādes komandai, sistēmas administratoriem un projekta vērtēšanas komisijai. 
==== Darbības sfēra
Izstrādājamā sistēma ir starptautiska sociālā lietotne, kas paredzēta cilvēkiem, kuri vēlas atrast jaunus draugus, domubiedrus, ceļošanas biedrus un kopīgu aktivitāšu dalībniekus. Sistēmas galvenais mērķis ir nodrošināt iespēju lietotājiem veidot sociālos kontaktus, dalīties ar saturu, organizēt kopīgas aktivitātes un iepazīt cilvēkus savā valstī vai ceļojot. Mobilā lietotne paredzēta izmantošanai iOS un Android operētājsistēmās. Sistēmā lietotāji varēs izveidot un pārvaldīt savu profilu, publicēt saturu, kā arī lietotnes sākumlapā apskatīt sociālo tīklu plūsmu ar citu lietotāju publicētām fotogrāfijām, video un ierakstiem. Lietotāji varēs sekot citiem lietotājiem, reaģēt uz publikācijām un sazināties privātajā čatā. Profilā iespējams norādīt intereses, hobijus, valodas un citu informāciju, kā arī aizpildīt MBTI personības testu. Testa rezultāti un kopīgās intereses tiks izmantotas piemērotu cilvēku meklēšanai. Sistēmā būs pieejama interaktīva karte, kurā varēs apskatīt lietotājus un publiskas aktivitātes noteiktās atrašanās vietās. Lietotāji varēs izveidot tikšanās un aktivitāšu piedāvājumus, kā arī veidot un pievienoties ceļojumu grupām. Sistēmā paredzētas vairākas lietotāju lomas: vieslietotājs, reģistrēts lietotājs, verificēts lietotājs, virslietotājs un administrators. Lietotāji varēs ziņot par neatbilstošu saturu vai citu lietotāju. Sistēma paredzēta jaunu sociālo kontaktu, draudzības un kopīgu aktivitāšu veidošanai, nevis romantisko attiecību meklēšanai vai iepazīšanās pāru veidošanai.
==== Saistība ar citiem dokumentiem
Dokumenta struktūra un noformējums veidots, ņemot vērā standarta LVS 68:1996 “Programmatūras prasību specifikācijas ceļvedis” @LVS68 un LVS 72:1996 “Ieteicamā prakse programmatūras projektējuma aprakstīšanai” @LVS72 prasības, kā arī programminženierijas kursa praktisko darbu materiālus un vadlīnijas.
#pagebreak()
==== Pārskats
Dokumenta struktūru veido trīs galvenās daļas:
1.	Vispārējais apraksts, kurā sniegts izstrādājamās sistēmas esošā stāvokļa apraksts, produkta perspektīva, darījumprasības, sistēmas lietotāju raksturojums, kā arī vispārējie ierobežojumi un pieņēmumi un atkarības.
2.	Programmatūras prasību specifikācija, kurā aprakstīts sistēmas konceptuālais datu modelis, funkcionālās un nefunkcionālās prasības.
3.	Programmatūras projektējuma apraksts, kurā ietverts datu bāzes projektējums, svarīgāko funkciju daļējs projektējums un lietotāja saskarņu projektējums.


#set heading(numbering: "1.")

= Vispārējais apraksts

== Esošā stāvokļa apraksts
Mūsdienās sociālo tīklu lietotājiem un ceļotājiem ir grūti atrast reālus domubiedrus un kopīgas brīvā laika aktivitātes, jo esošās platformas ir sadalītas un pilda tikai atsevišķas funkcijas. Viena lietotne fokusējas tikai uz vizuālā satura publicēšanu, cita uz pasākumu organizēšanu vai iepazīšanās nolūkiem, liekot patērēt daudz laika vairākās vidēs un nesniedzot skaidru priekšstatu par personu savstarpējo saderību. Rezultātā iebraucot jaunā pilsētā vai meklējot kompāniju saviem hobijiem, trūkst droša un vienkārša veida, kā iepazīties ar līdzīgi domājošiem cilvēkiem. Mūsu sistēmas mērķis ir apvienot šīs funkcijas vienotā platformā, nodrošinot interaktīvu karti ar jaunākajiem notikumiem, MBTI un interešu saderības aprēķinu, kā arī ērtas iespējas plānot kopīgas aktivitātes un atrast īstos cilvēkus, ar kuriem pavadīt laiku.

== Pasūtītājs
Platforma aprakstīta pēc studentu grupas iniciatīvas programminženierijas kursa ietvaros.

== Produkta perspektīva
Lietotne ir patstāvīga mobilā platforma Android un iOS viedtālruņiem, kas nebūs daļa no citas sistēmas. Tomēr platforma nebūs neatkarīga, jo pilnvērtīgai funkcionalitātei tajā tiks integrēti vairāki ārējie servisi: karšu un ģeoplānošanas API (Google Maps) @GoogleMaps, kas tiks izmantots lietotāju un notikumu attēlošanai interaktīvajā kartē; sociālo tīklu un kontu autentifikācijas servisi (Google/Apple Sign-In) @OAuth2, lai nodrošinātu ātru un drošu lietotāju pieteikšanos; kā arī izlecošo paziņojumu serviss (Firebase Cloud Messaging) @FCM, kas nodrošinās operatīvu paziņojumu sūtīšanu par jaunām ziņām, jauniem sekotājiem, reakcijām uz ierakstiem un moderācijas darbībām; lietotāju verifikācijas serviss (Sumsub) @Sumsub, lai veidotu uzticamību starp reģistrētajiem lietotājiem un lai paaugstinātu lietotāju drošību.


== Darījumprasības
=== Vieslietotāja iespējas
- Iespēja apskatīt vispārīgo informāciju par aplikāciju.
- Iespēja reģistrēties/autorizēties.
- Iespēja redzēt statistiku par aplikāciju.
- Iespēja izlasīt aplikācijas noteikumus, GDPR regulu @GDPR un citu svarīgo informāciju.



=== Parastā reģistrēta lietotāja iespējas
- Iespēja vēlreiz iepazīties ar aplikācijas noteikumiem un GDPR regulu.
- Iespēja pārskatīt citu lietotāju veidotos ierakstus.
- Iespēja dalīties ar citu lietotāju veidotiem ierakstiem.
- Iespēja verificēt savu profilu, izmantojot ID dokumentu.
- Iespēja rediģēt savu profilu.
- Iespēja izmantot sarakstes funkciju sarunai ar citiem lietotājiem.
- Iespēja dzēst profilu. 
- Iespēja atslēgties.
- Iespēja mainīt privātuma iestatījumus.
- Iespēja sekot lietotājiem.
- Iespēja apskatīt profilus.
- Iespēja bloķēt lietotājus čatā.
- Iespēja saņemt push paziņojumus.
=== Verificētā reģistrētā lietotāja iespējas
- Visas parastā reģistrētā lietotāja iespējas, izņemot sākotnējo identitātes verifikāciju.
- Iespēja izpildīt MBTI testu, kura rezultāti pievienosies pie profila.
- Iespēja bez ierobežojumiem rakstīt citiem verificētiem lietotājiem.
- Iespēja izmantot aplikācijas iebūvēto interaktīvo karti.
- Iespēja bez ierobežojumiem komentēt un atzīmēt saturu, kas iepatīkas.
- Iespēja veidot savu saturu (ierakstus, jaunas tikšanās, u.c.).
- Iespēja atrast un iepazīt jaunus cilvēkus pirms ceļojuma.
- Iespēja atrast un piebiedroties kādai esošai grupai.
- Iespēja nosūtīt ziņojumu virslietotājiem par kādu profilu vai saturu.
- Iespēja meklēt lietotājus pēc interesēm.
- Iespēja apskatīt saderības rezultātu.
- Iespēja izveidot ceļojumu grupas.
- Iespēja pieteikties aktivitātēm.
=== Virslietotāja iespējas
- Iespēja apskatīties verificēto lietotāju ziņojumus.
- Iespēja izskatīt ziņojumus un mainīt to statusu.
- Iespēja apskatīt visu saturu, kas tika publicēts platformā.
- Iespēja apskatīt citu lietotāju profilus.
- Iespēja dzēst citu lietotāju veidoto saturu.
- Iespēja dot lietotājiem brīdinājumus par noteikumu pārkāpšanu.
- Iespēja bloķēt lietotājus no aplikācijas.
- Iespēja rediģēt citu lietotāju profilus.
- Iespēja uz laiku deaktivizēt lietotāju kontus.
- Iespēja atjaunot piekļuvi bloķētiem vai deaktivizētiem lietotāju kontiem.
=== Administratora iespējas
- Visas iespējas, kas ir virslietotājam.
- Iespēja izveidot jaunus virslietotāja kontus.
- Iespēja norādīt virslietotāju kontu deaktivizācijas un aktivizācijas laikus.
- Iespēja redzēt virslietotāju jaunākās veiktās darbības.
- Iespēja ātri deaktivizēt virslietotāju kontus.
- Iespēja atjaunot piekļuvi deaktivizētiem virslietotāju kontiem.
- Iespēja dzēst virslietotāja kontus.

== Sistēmas lietotāji
Vieslietotājs, parastais reģistrētais lietotājs, verificētais reģistrētais lietotājs, virslietotājs, administrators.

Vieslietotāji var apskatīt vispārīgo informāciju par aplikāciju, tajā informācija ietilpst aplikācijas reklāmas materiāls, kas izskaidro platformas priekšrocības salīdzinājumā ar citām lietotnēm, populāru cilvēku viedokļi par šo aplikāciju un citu cilvēku nesenās labās atsauksmes. Tajā pašā lapā būs parādīta statistika par aplikāciju - reģistrēto lietotāju skaits, krāsu karte, kurā tiek parādīts no kurām valstīm/pilsētām cilvēki visvairāk izmanto šo aplikāciju. Vieslietotājiem arī tiks piedāvāts iepazīties ar aplikācijas GDPR regulu un aplikācijas noteikumiem, lai turpmāk būtu iespējams izmantot šo aplikāciju. Tāpat arī tiks piedāvāts reģistrēties jauniem klientiem vai autorizēties jau esošiem lietotājiem. 

Parastiem reģistrētiem lietotājiem būs iespēja vēlreiz iepazīties ar platformas noteikumiem un GDPR regulu. Šiem lietotājiem būs pieeja pie aplikācijas iebūvētā čata. Tiem ir iespēja rakstīt visiem cilvēkiem, kurus atradīs uz platformas, bet gadījumā, ja ziņas saņēmējs savos privātuma iestatījumos norādījis, lai neziņotu par ziņām no neverificētiem lietotājiem, tad to ziņas tiek piegādātas bez notifikācijas un atsevišķā sadaļā no citām ziņām. Tie varēs pārskatīt un dalīties ar citu lietotāju izveidotiem ierakstiem, bet nebūs iespēja atzīmēt ierakstu ar „patīk” vai to komentēt. Nebūs iespējas izmantot daudzas citas aplikācijas funkcijas, jo tie nav verificējuši savu identitāti, tāpēc jebkurā laikā parastie lietotāji varēs apstiprināt savu identitāti, lai izmantotu visas aplikācijas funkcijas. Šo lietotāju grupa varēs brīvi rediģēt profila noteiktos datus - profila bildi, vārdu, uzvārdu, dzimšanas datumu, dzimumu, profila aprakstu, valsti, pilsētu, atrašanās vietu, intereses, hobijus, valodas. Parastajiem reģistrētajiem lietotājiem būs iespēja dzēst savu profilu, atslēgties no lietotnes un mainīt privātuma iestatījumus. Tie varēs sekot citiem lietotājiem, apskatīt citu lietotāju profilus, bloķēt lietotājus čatā un saņemt push paziņojumus atbilstoši saviem privātuma iestatījumiem.

Verificētajiem reģistrētajiem lietotājiem būs pieejamas visas parasto reģistrēto lietotāju iespējas, izņemot sākotnējo identitātes verifikāciju. Atšķirībā no neverificētiem lietotājiem, verificētajiem kontiem noņemas ierobežojumi uz aplikāciju funkcijām. Tie var brīvi komentēt un atzīmēt ar „patīk” citu lietotāju ierakstus. Šo lietotāju grupa var izpildīt MBTI testu, kura rezultāti parādīsies profilā, kas ļaus izmantot papildus algoritmus saderīgo cilvēku atrašanai. Ierobežojumi no ziņu sūtīšanas tiek noņemti un pilnīgi visas ziņas tiek piegādātas pie adresāta, ja iepriekš nebija aizbloķējuši. Arī ir iespēja izmantot aplikācijas interaktīvo karti, kurā varēs atrast citus cilvēkus. Šai lietotāju grupai ir noņemts ierobežojums no satura veidošanas. Var veidot jaunas tikšanās, ierakstus un grupas. Var arī brīvi piebiedroties kādai esošai grupai. Drošas platformas realizēšanai, verificētiem lietotājiem būs iespēja nosūtīt ziņojumu virslietotājam par kādu profilu vai saturu, kas pārkāpj platformas noteikumus.Verificētajiem reģistrētajiem lietotājiem būs iespēja meklēt citus lietotājus pēc interesēm un noteiktiem meklēšanas kritērijiem, kā arī apskatīt savstarpējās saderības rezultātus. Tie varēs pieteikties citu lietotāju organizētajām tikšanās reizēm un aktivitātēm.

Virslietotājiem būs atsevišķie konti, tāpēc visas iepriekšminētās tiesības uz virslietotāju neattiecas. Virslietotājiem ir iespēja ērti apskatīties visu saturu, kas tika publicēts aplikācijā. Tāpat būs iespēja apskatīties verificēto lietotāju ziņojumus par kādu profilu vai saturu, kas neatbilst platformas noteikumiem. Izskatot ziņojumu, virslietotājs maina tā statusu un pieraksta pieņemto lēmumu. Brīdinājumi lietotājam tiek nosūtīti kā push paziņojumi. Noteikumu pārkāpuma konstatēšanas gadījumā, šo lietotāju grupai būs iespēja dot brīdinājumus par noteikumu pārkāpšanu, bloķēt lietotājus no platformas, deaktivizēt lietotāju kontus uz noteiktu laiku, dzēst lietotāju veidoto saturu un rediģēt lietotāju profilus. Virslietotāji var arī atjaunot piekļuvi bloķētiem vai deaktivizētiem lietotāju kontiem.

Administratoriem būs pieejamas visas virslietotāja tiesības un papildus tie pēc vajadzības varēs izveidot jaunus virslietotāju kontus, kuriem būs norādīti deaktivizācijas un aktivizācijas laiki un datumi, balstoties uz virslietotāja darba laiku. Administratoriem būs iespēja redzēt visas jaunākas darbības, kuras veica virslietotāji savā darba laikā. Gadījumā, ja tiek konstatēts pārkāpums virslietotāja darbībā, administratori var ātri deaktivizēt virslietotāja kontu un vēlāk atjaunot tā piekļuvi. Virslietotāju kontu piekļuvi var atjaunot tikai administrators. Tāpat arī šo lietotāju grupa pēc vajadzības var dzēst ārā virslietotāju kontus.

Visa informācija, ko var veikt lietotāji, shematiski parādīta 1.1. Attēlā.
#figure( image("assets/DPD0.png", width: 110%), caption: [Programmatūras 0.līmeņa DPD], )

== Vispārējie ierobežojumi
*Interneta savienojums*: Lietotnes darbībai nepieciešams stabils interneta savienojums, lai autentificētu lietotāju, nodrošinātu reāllaika darbības, piemēram saziņu ar citiem lietotājiem, satura ielādi no servera un jaunāko datu piegādi uz lietotāja ierīces.

*Platformas atbalsts*: Lietotne būs pieejama tikai ierīcēm ar iOS un Android 
operētājsistēmām. Lietotājiem, kuri izmanto citas mobilās platformas vai vecākas iOS un Android 
versijas, iespējams, nebūs piekļuves lietotnei vai tiks ierobežota tās funkcionalitāte.

*Lietotāja ierīces jauda*: Lietotnes darbība ir atkarīga no lietotāja ierīces tehniskajiem 
parametriem, piemēram, procesora jaudas un atmiņas. Lietotne var nedarboties optimāli vecākās 
vai lēnākās ierīcēs, īpaši attiecībā uz kartes, video, bilžu un audio funkcionalitāti un parādīšanu lietotājam, kas prasa 
lielākus resursus.

*Lietotnei pieejamā jauda un resursi*: Lietotāja ierīcē paralēli darbojas daudz dažādas programmas un procesi. Šie procesi viens otru ietekmē, un kāds process vai programma var patērēt visus ierīces resursus, samazinot konkrētas lietotnes ātrdarbību, radot aizturi un palēninot lietotnes darbības.

*Servera resursi un lietojums*: Plašā mērogā lietotai aplikācijai vienlaikus var būt daudz lietotāju, palielinot programmas noslodzi un palielinot darbību skaitu un datu apjomu. Šie var būt arī neregulāri pīķveidīgi noslodzes palielinājumu, kas var bremzēt visus procesus, izsmelt visus sistēmas resursus. Uz neparedzētu daudz lietotāju skaitu ir risks ka programmatūrai nepietiks resursi, kas var izraisīt kļūdu darbībā un ietekmēt visus lietotājus.

*Valodu atbalsts*: Lai gan lietotne piedāvās vairākvalodu atbalstu (latviešu, angļu, krievu, spāņu), 
lietotāju pieredze citās valodās var tikt ierobežota, jo ne visi lietotāji zin visas valodas. Publiski pieejamas var būt publikācijas un saturs, kas nav atbalstītā vai lietotājam saprotamā valodā.

*Datu aizsardzība*: Lietotnes funkcionalitāte, kas balstās uz personīgo datu ievākšanu, 
piemēram, personalizētie maršruti vai lietotāju atsauksmes, ir ierobežota ar Vispārīgās datu 
aizsardzības regulas (GDPR) prasībām @GDPR. Lietotne būs pilnībā atkarīga no lietotāju piekrišanas datu 
apstrādei un iespējām nodrošināt datu drošību.

*Navigācija un kartēšanas pakalpojumi*: Lietotnes navigācijas funkcijas ir atkarīgas no 
trešo pušu kartēšanas un ģeogrāfisko datu pakalpojumu, piemēram, Google Maps API @GoogleMaps. Ja šie ārējie 
pakalpojumi piedzīvo traucējumus vai kļūmes, lietotne var nebūt spējīga pareizi rādīt maršrutus 
vai objektu atrašanās vietas.

*Lietotāju verifikācija*: Lietotāju verifikācijas funkcionalitāte ir atkarīga tikai no trešās puses. Datu apstrādi nodrošina ārpakalpojums, kā piemēram Sumsub API @Sumsub.


== Pieņēmumi un atkarības
1. Lai piekļūtu lietotnei, lietotājam ir jāizmanto Android (vismaz 12) vai iOS (vismaz 15) 
operētājsistēma.
2. Lietotne darbojas tikai, pie stabila interneta savienojuma, un pietiekama augšuplādes un lejuplādes ātruma, kas atkarīgs no lietojuma.
3. Ir lietotāji, kas lieto lietotni, nodrošinot informāciju, datus un pieejamību citiem lietotājiem.
4. Karšu serviss (Google Maps) @GoogleMaps ir visu laiku pieejams.
5. Autentifikācijas servisi(Google/Apple Sign-In) uz autentifikācijas brīdi ir pieejami.
6. Serveris, kur glabājas dati ir visu laiku pieejams.
7. Paziņojumu serviss (Firebase Cloud Messaging) @FCM ir pieejams paziņojuma nosūtīšanas brīdi.
8. Lietotāja ierīce ir pietiekami jaudīga.
9. Serveris ir pietiekami jaudīgs, iekļaujot pietiekamu ātrumu, atmiņu un diska vietu.
10. Verifikācijas serviss (Sumsub) ir pieejams verifikācijas laikā.



= Programmatūras prasību specifikācija


== Konceptuālais datu modelis
#figure( image("assets/konceptualais_modelis.drawio.png", width: 110%), caption: [Konceptuālais datu modelis], )
Konceptuālajā datu modelī attēlotas sistēmas galvenās entitātes, to atribūti un savstarpējās attiecības. Sistēmas centrālā entitāte ir lietotājs, kas var norādīt intereses un valodas, iegūt MBTI testa rezultātu, publicēt ierakstus, sazināties ar citiem lietotājiem, organizēt tikšanās un veidot ceļojumu grupas.

== Funkcionālās prasības
=== Sistēmas moduļi, to funkcijas, identifikatori un lietotāji
Lietotāju tipu saīsinājumi, kuri izmantoti @function-modules[tabulā]: ADM - administrators, MOD - virslietotājs, PRL - parasts reģistrēts lietotājs, VRL - verificēts reģistrēts lietotājs, GUEST - vieslietotājs.
#figure(
  caption: "Funkciju sadalījums pa moduļiem",
  table(
    columns: (1.75fr, 1.5fr, 1.6fr, 1.1fr, 1fr, 1fr, 1fr, 1fr),
    align: (x, y) => if y <= 1 or x >= 2 { center + horizon } else { left },
    inset: 5pt,
    table.header(
      table.cell(rowspan: 2)[Modulis],
      table.cell(rowspan: 2)[Funkcija],
      table.cell(rowspan: 2)[Identifikators],
      table.cell(colspan: 5)[Lietotāju tipi],
      [GUEST], [PRL], [VRL], [MOD], [ADM]
    ),
    //INFO modulis (app landing page)
    table.cell(rowspan: 3)[Informāciju modulis],
    [Apskatīt vispārīgo informāciju par lietotni], [IN_01], [x], [], [], [], [],
    [Apskatīt lietotnes statistiku], [IN_02], [x], [], [], [], [],
    [Izlasīt noteikumus un GDPR], [IN_03], [x], [x], [x], [x], [x],
    
    //Lietotāja modulis
    table.cell(rowspan: 9)[Lietotāju modulis],
    [Izveidot profilu], [LM_01], [x], [], [], [], [],
    [Izveidot profilu OAuth2], [LM_02], [x], [], [], [], [],
    [Rediģēt profilu], [LM_03], [], [x], [x], [], [],
    [Dzēst profilu], [LM_04], [], [x], [x], [], [],
    [Pieslēgties], [LM_05], [x], [], [], [], [],
    [Pieslēgties OAuth2], [LM_06], [x], [], [], [], [],
    [Atslēgties], [LM_07], [], [x], [x], [x], [x],
    [Verificēt kontu], [LM_08], [], [x], [], [], [],
    [Mainīt privātuma iestatījumus], [LM_09], [], [x], [x], [], [],

    //Matchmaking modulis
    table.cell(rowspan: 4)[Saderības modulis],
    [Izpildīt MBTI testu], [SM_01], [], [], [x], [], [],
    [Meklēt lietotājus pēc interesēm], [SM_02], [], [], [x], [], [],
    [Apskatīt saderības rezultātu], [SM_03], [], [], [x], [], [],
    [Atrast vietējos cilvēkus pirms ceļojuma], [SM_04], [], [], [x], [], [],

    //Sociālo plūsmu modulis
    table.cell(rowspan: 7)[Sociālo plūsmu modulis],
    [Apskatīt sociālo plūsmu], [SP_01], [], [x], [x], [], [],
    [Dalīties ar ierakstu], [SP_02], [], [x], [x], [], [],
    [Izveidot ierakstu], [SP_03], [], [], [x], [], [],
    [Atzīmēt ierakstu "patīk"], [SP_04], [], [], [x], [], [],
    [Komentēt ierakstu], [SP_05], [], [], [x], [], [],
    [Sekot lietotājam], [SP_06], [], [x], [x], [], [],
    [Apskatīt cita lietotāja profilu], [SP_07], [], [x], [x], [x], [x],

    //Ziņojumapmaiņu modulis
    table.cell(rowspan: 4)[Ziņojum-apmaiņu modulis],
    [Sūtīt ziņu], [CH_01], [], [x], [x], [], [],
    [Lasīt ziņas], [CH_02], [], [x], [x], [], [],
    [Bloķēt lietotāju čatā], [CH_03], [], [x], [x], [], [],
    [Saņemt push paziņojumus], [CH_04], [], [x], [x], [], [],

    //Interaktīvās kartes modulis
    table.cell(rowspan: 2)[Interaktīvās kartes modulis],
    [Apskatīt interaktīvo karti], [MP_01], [], [], [x], [], [],
    [Apskatīt lietotājus kartē], [MP_02], [], [], [x], [], [],

    //Notikumu modulis
    table.cell(rowspan: 4)[Notikumu modulis],
    [Izveidot tikšanos vai aktivitāti], [ET_01], [], [], [x], [], [],
    [Pieteikties tikšanās vai aktivitātei], [ET_02], [], [], [x], [], [],
    [Izveidot ceļojuma grupu], [ET_03], [], [], [x], [], [],
    [Pievienoties grupai], [ET_04], [], [], [x], [], [],

    //Moderāciju modulis
    table.cell(rowspan: 10)[Moderāciju modulis],
    [Ziņot par profilu vai saturu], [MD_01], [], [], [x], [], [],
    [Apskatīt ziņojumus], [MD_02], [], [], [], [x], [x],
    [Apskatīt visu publicēto saturu], [MD_03], [], [], [], [x], [x],
    [Dzēst lietotāja saturu], [MD_04], [], [], [], [x], [x],
    [Izdot brīdinājumu], [MD_05], [], [], [], [x], [x],
    [Bloķēt lietotāju], [MD_06], [], [], [], [x], [x],
    [Uz laiku deaktivizēt kontu], [MD_07], [], [], [], [x], [x],
    [Rediģēt lietotāja profilu], [MD_08], [], [], [], [x], [x],
    [Atjaunot konta piekļuvi], [MD_09], [], [], [], [x], [x],
    [Izskatīt ziņojumu], [MD_10], [], [], [], [x], [x],

    //Administrēšanas modulis
    table.cell(rowspan: 5)[Administrēšanas modulis],
    [Izveidot virslietotāja kontu], [AM_01], [], [], [], [], [x],
    [Norādīt virslietotāja konta aktivizācijas un deaktivizācijas laikus], [AM_02], [], [], [], [], [x],
    [Apskatīt virslietotāju jaunākās darbības], [AM_03], [], [], [], [], [x],
    [Ātri deaktivizēt virslietotāja kontu], [AM_04], [], [], [], [], [x],
    [Dzēst virslietotāja kontu], [AM_05], [], [], [], [], [x],
  ),
) <function-modules>

=== Sistēmas paziņojumi
Apzīmējumi, kuri ir izmantoti @system-messages[tabulā]: SMSG - vispārējie sistēmas paziņojumi (System message), EMSG - kļūdu paziņojumi (Error message).
#figure(
  caption: "Paziņojumu saraksts",
  table(
    columns: (1fr, 1.5fr, 2fr),
    align: (x, y) => if y == 0 or x == 0 { center + horizon } else { left },
    inset: 5pt,
    table.header[Identifikators][Funkcijas, kas lieto paziņojumu][Paziņojums],

    [SMSG_01], [LM_01, LM_02], [Profils veiksmīgi izveidots!],
    [SMSG_02], [LM_03, MD_08], [Profila izmaiņas saglabātas!],
    [SMSG_03], [LM_04], [Vai tiešām vēlaties dzēst profilu? Šo darbību nevar atsaukt.],
    [SMSG_04], [LM_04], [Profils ir dzēsts.],
    [SMSG_05], [LM_07], [Jūs esat veiksmīgi atslēdzies no lietotnes.],
    [SMSG_06], [LM_08], [Verifikācijas dati nosūtīti pārbaudei.],
    [SMSG_07], [LM_08], [Jūsu profils ir veiksmīgi verificēts!],
    [SMSG_08], [LM_09], [Privātuma iestatījumi saglabāti.],
    [SMSG_09], [SM_01], [MBTI tests pabeigts. Rezultāts pievienots profilam.],
    [SMSG_10], [SM_02, SM_04], [Pēc norādītajiem kritērijiem lietotāji netika atrasti.],
    [SMSG_11], [SP_01], [Pagaidām nav neviena ieraksta, ko attēlot.],
    [SMSG_12], [SP_02], [Ieraksts ir kopīgots.],
    [SMSG_13], [SP_03], [Ieraksts ir publicēts.],
    [SMSG_14], [SP_06], [Jūs tagad sekojat lietotājam {lietotājvārds}.],
    [SMSG_15], [CH_03], [Lietotājs {lietotājvārds} ir bloķēts.],
    [SMSG_16], [CH_01, CH_04], [Jauna ziņa no lietotāja {lietotājvārds}.],
    [SMSG_17], [SP_06, CH_04], [Lietotājs {lietotājvārds} sāka Jums sekot.],
    [SMSG_18], [SP_04, SP_05, CH_04], [Lietotājs {lietotājvārds} atzīmēja vai komentēja Jūsu ierakstu.],
    [SMSG_21], [CH_04, MD_05], [Jūs saņēmāt brīdinājumu par platformas noteikumu pārkāpšanu. Tika pārkāpts {noteikuma numurs}.],
    [SMSG_22], [CH_04, MD_04], [Jūsu saturs tika dzēsts vai arhivēts, jo tas pārkāpa platformas noteikumus. Tika pārkāpts {noteikuma numurs}. ],
    [SMSG_24], [ET_01], [Tikšanās vai aktivitāte ir izveidota.],
    [SMSG_25], [ET_02], [Jūs esat pieteicies tikšanās vai aktivitātei {tikšanās/aktivitātes nosaukums}.],
    [SMSG_26], [ET_03], [Ceļojuma grupa ir izveidota.],
    [SMSG_27], [ET_04], [Jūs esat pievienojies grupai {nosaukums}.],
    [SMSG_28], [MD_01], [Ziņojums nosūtīts virslietotājam. Paldies!],
    [SMSG_29], [MD_04], [Lietotāja saturs ir dzēsts vai arhivēts.],
    [SMSG_30], [MD_05], [Brīdinājums ir nosūtīts lietotājam.],
    [SMSG_31], [MD_06], [Lietotājs ir bloķēts.],
    [SMSG_32], [MD_07], [Lietotāja konts uz laiku ir deaktivizēts.],
    [SMSG_33], [AM_01], [Virslietotāja konts ir izveidots.],
    [SMSG_34], [AM_02], [Konta aktivizācijas un deaktivizācijas laiki ir saglabāti.],
    [SMSG_35], [AM_04], [Virslietotāja konts ir deaktivizēts.],
    [SMSG_36], [AM_05], [Vai tiešām vēlaties dzēst virslietotāja kontu?],
    [SMSG_37], [AM_05], [Virslietotāja konts ir dzēsts.],
    [SMSG_38], [MD_09], [Konta piekļuve ir atjaunota.],
    [SMSG_39], [MD_10], [Ziņojuma statuss ir saglabāts.],
    [EMSG_01], [Visas, kad nav interneta savienojuma], [Nav interneta savienojuma. Pārbaudiet savienojumu un restartējiet aplikāciju.],
    [EMSG_02], [Visas, kad nav sasniedzams serveris], [Servera kļūda. Lūdzu, mēģiniet vēlāk.],
    [EMSG_03], [Visas funkcijas, kas prasa autorizāciju], [Sesija ir beigusies. Lūdzu, piesakieties vēlreiz.],
    [EMSG_04], [LM_01, LM_02, LM_03, LM_05, SM_01, SM_04, SP_03, SP_05, CH_01, ET_01, ET_03, MD_01, MD_04, MD_05, MD_06, MD_07, MD_10, AM_01, AM_02], [Lūdzu, aizpildiet visus obligātos laukus.],
    [EMSG_05], [LM_01, LM_02, LM_03, AM_01.], [Konts ar šādu e-pastu jau eksistē!],
    [EMSG_06], [LM_01, LM_03, AM_01], [Parole neatbilst minimālām drošības prasībām.],
    [EMSG_07], [LM_01, LM_02], [Lai turpinātu, ir jāpiekrīt lietošanas noteikumiem un GDPR regulai.],
    [EMSG_08], [LM_02, LM_06], [Autentifikācija, izmantojot Google vai Apple nav izdevusies.],
    [EMSG_09], [LM_03], [Izmaiņas neizdevās saglabāt.],
    [EMSG_10], [LM_05], [Nepareizs e-pasts vai parole.],
    [EMSG_11], [LM_05, LM_06], [Jūsu konts ir bloķēts.],
    [EMSG_12], [LM_05, LM_06], [Jūsu konts ir deaktivizēts],
    [EMSG_13], [LM_05], [Konts šobrīd nav aktīvs. Pieslēgties var tikai kontam norādītajā aktīvajā laikā.],
    [EMSG_14], [LM_08], [Verifikācija neizdevās. Pārbaudiet dokumenta datus un mēģiniet vēlreiz.],
    [EMSG_15], [LM_08], [Verifikācijas pakalpojums šobrīd nav pieejams.],
    [EMSG_16], [SM_01-SM_04, SP_03-SP_05, MP_01, MP_02, ET_01-ET_04, MD_01], [Šī funkcija ir pieejama tikai verificētiem lietotājiem.],
    [EMSG_17], [SP_03], [Failu neizdevās augšupielādēt. Lūdzu, mēģiniet vēlreiz.],
    [EMSG_18], [SP_01, SP_07, CH_02], [Saturu neizdevās ielādēt.],
    [EMSG_19], [CH_01], [Ziņu neizdevās nosūtīt.],
    [EMSG_20], [MP_01, MP_02], [Nav piekļuves atrašanās vietai. Atļaujiet to ierīces iestatījumos.],
    [EMSG_21], [MP_01, MP_02], [Karti neizdevās ielādēt.],
    [EMSG_22], [ET_02, ET_04], [Šī tikšanās vai grupa vairs nav pieejama.],
    [EMSG_23], [LM_01, LM_02, LM_03, AM_01], [Šāds lietotājvārds jau tiek izmantots.],
    [EMSG_24], [LM_06], [Lietotāja konts nav atrasts.],
    [EMSG_25], [ET_01, ET_03, AM_02], [Ievadītie datumi nav korekti.],
    [EMSG_26], [MD_02, MD_03, MD_04, MD_05, MD_06, MD_07, MD_08, MD_09, MD_10, AM_01, AM_02, AM_03, AM_04, AM_05],[Jums nav nepieciešamo piekļuves tiesību.],
    [EMSG_27], [LM_01, LM_02, LM_03, SP_02, SP_03, SP_05, CH_01, ET_01, ET_03, MD_01, MD_04, MD_05, MD_06, MD_07, MD_08, MD_09, MD_10, AM_01, AM_04, AM_05], [Ievadītā teksta garums pārsniedz atļauto.],
    [EMSG_28], [ET_02, ET_04], [Jūs jau esat pieteicies šim notikumam vai grupai.],
    [EMSG_29], [MD_09], [Konts nav bloķēts vai deaktivizēts.],
    [EMSG_30], [MD_10], [Šis ziņojums jau ir izskatīts.],
    [EMSG_31], [MD_07], [Konts ir bloķēts, tāpēc to nevar deaktivizēt uz laiku.],
    [EMSG_32], [LM_01, LM_03, AM_01, ET_01, ET_03, MD_07], [Ievadītā vērtība nav korekta.],
  ),
) <system-messages>

=== Funkciju sadalījums pa moduļiem
2.2. attēlā ir parādīta programmatūras 1. līmeņa datu plūsmas diagramma (DPD), kurā attēlots sistēmas sadalījums galvenajos moduļos un datu apmaiņa starp tiem. Sistēmu veido informācijas, lietotāju, saderības, sociālo plūsmu, ziņojumapmaiņas, interaktīvās kartes, notikumu, moderācijas un administrēšanas moduļi. Katrs modulis apstrādā noteikta veida datus un nodrošina attiecīgās sistēmas funkcijas.

Vieslietotāji var iegūt informāciju par lietotni un reģistrēties, savukārt reģistrētie lietotāji var pārvaldīt savu profilu, apskatīt sociālo plūsmu un sazināties ar citiem lietotājiem. Verificētajiem lietotājiem papildus ir pieejams MBTI tests, saderības aprēķināšana, interaktīvā karte un tikšanos vai ceļojumu grupu veidošana. Lietotāju un moduļu darbības laikā dati tiek nolasīti no attiecīgajām datu krātuvēm vai tajās saglabāti. Moderācijas modulis nodrošina lietotāju ziņojumu un satura pārkāpumu apstrādi, bet administrēšanas modulis paredzēts virslietotāju kontu un to darbību pārvaldībai.

Diagrammā attēlota arī sistēmas saziņa ar ārējiem pakalpojumiem. Google/Apple Sign-In API tiek izmantots lietotāju autentifikācijai, Sumsub API — identitātes pārbaudei, Google Maps API — kartes datu iegūšanai, bet Firebase Cloud Messaging — push paziņojumu nosūtīšanai. Datu plūsmas diagramma parāda, kā sistēmas moduļi savstarpēji sadarbojas un nodrošina informācijas apmaiņu starp lietotājiem, datu krātuvēm un ārējiem pakalpojumiem.
//DPD1 laikam te
#figure( image("assets/DPD1.png", width: 100%), caption: [Programmatūras 1.līmeņa DPD], )

2. līmeņa datu plūsmu diagrammās ovāls bez funkcijas identifikatora apzīmē citu sistēmas moduli.

//FUNKCIJA TABULAS VEIDOŠANAI (MODUĻU FUNKCIJU APRAKSTĪŠANAI)
#let function-table(caption, id, goal, input, process, output) = figure(
  caption: caption,
  {
    set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
    set enum(numbering: "1.", indent: 0pt)
    show table.cell.where(x: 0): strong
    table(
      columns: (1.2fr, 4fr),
      inset: 6pt,
      align: left + top,
      [Identifikators:], [#id],
      [Mērķis:], goal,
      [Ievaddati:], input,
      [Apstrāde:], process,
      [Izvaddati:], output,
    )
  },
)
//FUNKCIJA TABULAS VEIDOŠANAI (MODUĻU FUNKCIJU APRAKSTĪŠANAI)

=== Lietotāju modulis
#figure( image("assets/LietotajaDPD2_stils.png", width: 110%), caption: [2.līmeņa DPD lietotāju modulim], )

//Tabulas ar funkcijām
#function-table(
  "Izveidot profilu",
  "LM_01",
  [Vieslietotājs var izveidot jaunu lietotāja profilu sistēmā.],
  [
    Lietotāja ID - vesels skaitlis - obligāts lauks (automātiski ģenerē sistēma) \
    Reģistrācijas datums - datums un laiks - obligāts lauks (automātiski piešķir sistēma) \
    Lietotājvārds - teksts (līdz 40 rakstzīmēm, unikāls) - obligāts lauks \
    E-pasts - teksts (līdz 140 rakstzīmēm, unikāls) - obligāts lauks \
    Parole - teksts (vismaz 12 rakstzīmes, ar lielo burtu, mazo burtu, ciparu un simbolu) - obligāts lauks \
    Piekrišana lietošanas noteikumiem un GDPR - loģiskā vērtība (izvēles rūtiņa) - obligāts lauks \
    Profila apraksts - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Atrašanās vieta - platums (decimālskaitlis no -90 līdz 90) un garums (decimālskaitlis no -180 līdz 180), izvēle kartē - neobligāts lauks \
    Dzimšanas datums - datums - neobligāts lauks \
    Dzimums - izvēle no saraksta (sieviete, vīrietis) - neobligāts lauks
  ],
  [
    + Tiek validēti lietotāja ievadītie dati. Ja kāds no lietotāja aizpildāmajiem obligātajiem laukiem nav aizpildīts, tiek parādīts kļūdas paziņojums EMSG_04. Ja kāda lauka garums pārsniedz atļauto (lietotājvārds - 40, e-pasts - 140, profila apraksts - 500 rakstzīmes), tiek parādīts EMSG_27. Ja e-pasta adrese neatbilst e-pasta formātam, tiek parādīts EMSG_32.
    + Ja nav atzīmēta piekrišana lietošanas noteikumiem un GDPR, tiek parādīts paziņojums EMSG_07.
    + Tiek pārbaudīta paroles atbilstība minimālajām drošības prasībām. Ja neatbilst, tiek izvadīta kļūda EMSG_06.
    + Sistēma pārbauda e-pasta adreses un lietotājvārda unikālumu datubāzē. Ja konts ar norādīto e-pasta adresi jau eksistē, tiek izvadīts EMSG_05. Ja lietotājvārds jau tiek izmantots, tiek izvadīts EMSG_23.
    + Ja kļūdu nav, sistēma automātiski ģenerē lietotāja ID un piešķir reģistrācijas datumu. Konta statuss tiek iestatīts uz 1 (aktīvs), loma uz 0 (parasts reģistrēts lietotājs), verifikācijas statuss uz 0 (nav verificēts) un autentifikācijas veids uz 0 (e-pasts un parole). Push paziņojumu saņemšana tiek ieslēgta, bet neverificētu lietotāju paziņojumu klusināšana un atrašanās vietas redzamība citiem lietotājiem tiek izslēgta. Neaizpildītie neobligātie lauki tiek saglabāti ar NULL vērtību. Parole tiek saglabāta jaucējvērtības veidā, izmantojot Argon2id algoritmu. Profils tiek saglabāts datubāzē, un lietotājs saņem paziņojumu SMSG_01.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Paziņojumi: SMSG_01; Kļūdas: EMSG_01, EMSG_02, EMSG_04, EMSG_05, EMSG_06, EMSG_07, EMSG_23, EMSG_27, EMSG_32],
) <FT_1> //Tabulas id arī obligāti jāinkrementē. Next būs FT_2, utt.

#function-table(
  "Izveidot profilu OAuth2",
  "LM_02",
  [Vieslietotājs var reģistrēties un izveidot profilu, izmantojot ārējos autorizācijas pakalpojumus.],
  [
    Ārējā autentifikācijas pakalpojuma dati - unikālais konta identifikators (teksts, līdz 255 rakstzīmēm) un e-pasts (teksts, līdz 140 rakstzīmēm) - obligāti lauki (tiek iegūti automātiski no ārējā pakalpojuma) \
    Lietotājvārds - teksts (līdz 40 rakstzīmēm, unikāls) - obligāts lauks \
    Piekrišana lietošanas noteikumiem un GDPR - loģiskā vērtība (izvēles rūtiņa) - obligāts lauks
  ],
  [
    + Lietotājs izvēlas reģistrēties ar ārējo pakalpojumu (piem., Google vai Apple) un apstiprina piekļuvi ārējā pakalpojumā.
    + Ja lietotājs neapstiprina noteikumus vai GDPR regulu, tiek parādīts kļūdas paziņojums EMSG_07.
    + Ja autentifikācija ar ārējo pakalpojumu nav veiksmīga, tiek parādīta kļūda EMSG_08.
    + Pēc veiksmīgas autentifikācijas lietotājs norāda vēlamo lietotājvārdu. Sistēma pārbauda, vai obligātie lauki ir aizpildīti, un pārbauda e-pasta adreses un lietotājvārda unikālumu. Ja obligātie lauki nav aizpildīti, tiek izvadīts EMSG_04. Ja lietotājvārds pārsniedz 40 rakstzīmes, tiek izvadīts EMSG_27. Ja e-pasta adrese jau tiek izmantota, tiek izvadīts EMSG_05, bet, ja lietotājvārds jau tiek izmantots, tiek izvadīts EMSG_23.
    + Ja kļūdu nav, sistēma ģenerē lietotāja ID, piešķir reģistrācijas datumu un saglabā ārējā pakalpojuma konta identifikatoru. Konta statuss tiek iestatīts uz 1 (aktīvs), loma uz 0 (parasts reģistrēts lietotājs), verifikācijas statuss uz 0 (nav verificēts) un autentifikācijas veids uz 1 (Google) vai 2 (Apple). Paroles jaucējvērtībai tiek piešķirta NULL vērtība. Push paziņojumu saņemšana tiek ieslēgta, bet neverificētu lietotāju paziņojumu klusināšana un atrašanās vietas redzamība citiem lietotājiem tiek izslēgta. Profils tiek saglabāts datubāzē, un tiek parādīts paziņojums SMSG_01.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Paziņojumi: SMSG_01; Kļūdas: EMSG_01, EMSG_02, EMSG_04, EMSG_05, EMSG_07, EMSG_08, EMSG_23, EMSG_27],
) <FT_2>

#function-table(
  "Rediģēt profilu",
  "LM_03",
  [Lietotājs var rediģēt esošā profila datus.],
  [
    Lietotāja ID - vesels skaitlis - obligāts lauks (sistēmas noteikts) \
    Lietotājvārds - teksts (līdz 40 rakstzīmēm, unikāls) - obligāts lauks (sākotnēji aizpildīts ar esošo vērtību) \
    E-pasts - teksts (līdz 140 rakstzīmēm, unikāls) - obligāts lauks (sākotnēji aizpildīts ar esošo vērtību) \
    Parole - teksts (vismaz 12 rakstzīmes, ar lielo burtu, mazo burtu, ciparu un simbolu) - neobligāts lauks (aizpilda tikai tad, ja vēlas mainīt paroli) \
    Profila attēls - fails - neobligāts lauks \
    Vārds, uzvārds - teksti (līdz 100 rakstzīmēm katrs) - neobligāti lauki \
    Dzimšanas datums - datums - neobligāts lauks \
    Intereses, hobiji - izvēle no saraksta, var izvēlēties vairākas (sk. @pielikums-intereses) - neobligāti lauki (sākotnēji atzīmētas esošās izvēles) \
    Valodas - izvēle no saraksta, var izvēlēties vairākas - neobligāts lauks (sākotnēji atzīmētas esošās izvēles) \
    Valsts - teksts (līdz 100 rakstzīmēm) - neobligāts lauks \
    Pilsēta - teksts (līdz 100 rakstzīmēm) - neobligāts lauks \
    Profila apraksts - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Dzimums - izvēle no saraksta (sieviete, vīrietis) - neobligāts lauks \
    Atrašanās vieta - platums (decimālskaitlis no -90 līdz 90) un garums (decimālskaitlis no -180 līdz 180), izvēle kartē - neobligāts lauks
  ],
  [
    + Lietotājs veic izmaiņas profila laukos un nospiež saglabāšanas pogu.
    + Sistēma pārbauda, vai obligātie profila lauki ir aizpildīti. Ja kāds no tiem nav aizpildīts, tiek izvadīts EMSG_04. Ja tiek mainīta e-pasta adrese vai lietotājvārds, sistēma pārbauda to unikālumu, neņemot vērā paša lietotāja esošo ierakstu. Ja e-pasta adrese jau tiek izmantota, tiek izvadīts EMSG_05, bet, ja lietotājvārds jau tiek izmantots, tiek izvadīts EMSG_23. Ja tiek mainīta parole, sistēma pārbauda tās atbilstību drošības prasībām. Neatbilstības gadījumā tiek izvadīts EMSG_06. Lietotājiem, kuri reģistrējušies ar ārējo autentifikācijas pakalpojumu, paroles maiņa nav pieejama. Verificētajiem lietotājiem vārda, uzvārda un dzimšanas datuma maiņa bez atkārtotas identitātes verifikācijas nav atļauta.
    + Ja ievadītie dati ir korekti, sistēma atjaunina lietotāja profila datus, izvēlētās intereses un valodas datubāzē. Ja tiek mainīta parole, tās jaunā jaucējvērtība tiek saglabāta, izmantojot Argon2id algoritmu. Ja izmaiņas neizdodas saglabāt, tiek izvadīts EMSG_09.
    + Sistēma pārbauda, vai obligātie profila lauki ir aizpildīti. Ja kāds no tiem nav aizpildīts, tiek izvadīts EMSG_04. Ja kāda lauka garums pārsniedz atļauto (lietotājvārds - 40, e-pasts - 140, vārds, uzvārds, valsts, pilsēta - 100, profila apraksts - 500 rakstzīmes), tiek izvadīts EMSG_27. Ja e-pasta adrese neatbilst e-pasta formātam, tiek izvadīts EMSG_32. Ja tiek mainīta e-pasta adrese vai lietotājvārds, sistēma pārbauda to unikālumu, neņemot vērā paša lietotāja esošo ierakstu. Ja e-pasta adrese jau tiek izmantota, tiek izvadīts EMSG_05, bet, ja lietotājvārds jau tiek izmantots, tiek izvadīts EMSG_23. Ja tiek mainīta parole, sistēma pārbauda tās atbilstību drošības prasībām. Neatbilstības gadījumā tiek izvadīts EMSG_06.
    + Ja ievadītie dati ir korekti, sistēma atjaunina lietotāja profila datus. Izvēlētās intereses un valodas tiek saglabātas tabulās lietotajs_interese un lietotajs_valoda: iepriekš saglabātās, bet vairs neizvēlētās tiek dzēstas, jaunās pievienotas. Ja tiek mainītas intereses, sistēma laukā intereses_atjauninatas saglabā izmaiņu datumu un laiku. Ja tiek mainīta parole, tās jaunā jaucējvērtība tiek saglabāta, izmantojot Argon2id algoritmu. Ja izmaiņas neizdodas saglabāt, tiek izvadīts EMSG_09.
    + Veiksmīgas saglabāšanas gadījumā lietotājs saņem apstiprinājuma paziņojumu SMSG_02.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_02; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_05, EMSG_06, EMSG_09, EMSG_23, EMSG_27, EMSG_32],
) <FT_3>

#function-table(
  "Dzēst profilu",
  "LM_04",
  [Lietotājs var dzēst esošo profilu no sistēmas.],
  [
    Lietotāja ID - vesels skaitlis - obligāts lauks (sistēmas noteikts) \
    Dzēšanas apstiprinājums - loģiskā vērtība - obligāts lauks
  ],
  [
    + Lietotājs izvēlas dzēst profilu.
    + Sistēma parāda brīdinājuma paziņojumu SMSG_03 ar lūgumu apstiprināt dzēšanu.
    + Ja lietotājs apstiprina dzēšanu, profils un ar to saistītie dati tiek dzēsti no datubāzes atbilstoši ārējo atslēgu dzēšanas nosacījumiem, ievērojot personas datu glabāšanas prasības. Moderācijas ieraksti netiek dzēsti, bet anonimizēti. Ja lietotājs neapstiprina dzēšanu, darbība tiek atcelta.
    + Dzēšot profilu, sistēma anonimizē ar kontu saistītos ierakstus tabulās moderacijas_zinojums un auditacijas_zurnals: ja konts ir mērķa lietotājs, tiek dzēsti brīvā teksta lauki (apraksts, lēmums, paskaidrojums) un lietotāja profila ID, bet, ja konts ir ziņojuma iesniedzējs, tiek dzēsts apraksts. Saites ar dzēsto kontu iegūst NULL vērtību, un paši ieraksti tiek saglabāti.
    + Pēc veiksmīgas profila dzēšanas sistēma pārtrauc lietotāja aktīvās autorizācijas sesijas, izvada paziņojumu SMSG_04 un pāradresē lietotāju uz sākumlapu.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_03, SMSG_04; Kļūdas: EMSG_01, EMSG_02, EMSG_03],
) <FT_4>

#function-table(
  "Pieslēgties",
  "LM_05",
  [Lietotājs pieslēdzas sistēmai, lai iegūtu savam kontam atbilstošās piekļuves tiesības.],
  [
    E-pasts - teksts (līdz 140 rakstzīmēm) - obligāts lauks \
    Parole - teksts - obligāts lauks \
    Ierīces push žetons - teksts (līdz 255 rakstzīmēm) - neobligāts lauks (lietotne to automātiski iegūst no Firebase Cloud Messaging)
  ],
  [
    + Lietotājs ievada e-pastu un paroli.
    + Sistēma pārbauda, vai e-pasta un paroles lauki ir aizpildīti. Ja kāds no laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja ievadīti nepareizi pieslēgšanās dati, tiek parādīts EMSG_10.
    + Ja konts ir bloķēts, tiek izvadīts EMSG_11.
    + Ja konts ir deaktivizēts un deaktivizācijas termiņš nav beidzies vai konts ir deaktivizēts bez noteikta beigu termiņa, tiek izvadīts EMSG_12. Ja deaktivizācijas termiņš ir beidzies, sistēma atjauno konta aktīvo statusu un laukam deaktivizets_lidz piešķir NULL vērtību.
    + Ja lietotājs ir virslietotājs un kontam ir norādīts aktīvais periods (aktivs_no, aktivs_lidz), sistēma pārbauda, vai pašreizējais datums un laiks ietilpst šajā periodā. Ja neietilpst, tiek izvadīts EMSG_13. Ja periods nav norādīts, pieslēgšanās netiek ierobežota.
    + Ja visas pārbaudes ir veiksmīgas, sistēma izveido autorizētu sesiju, nosaka lietotāja lomu un atver tai atbilstošo lietotāja saskarni. Sistēma saglabā ierīces push žetonu laukā push_zetons, aizstājot iepriekšējo.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Kļūdas: EMSG_01, EMSG_02, EMSG_04, EMSG_10, EMSG_11, EMSG_12, EMSG_13.],
) <FT_5>

#function-table(
  "Pieslēgties OAuth2",
  "LM_06",
  [Lietotājs pieslēdzas sistēmai, izmantojot savu Google vai Apple kontu.],
  [
    Ārējā pakalpojuma autorizācijas kods - teksts - obligāts lauks (tiek iegūts automātiski no ārējā pakalpojuma) \
    Ierīces push žetons - teksts (līdz 255 rakstzīmēm) - neobligāts lauks (lietotne to automātiski iegūst no Firebase Cloud Messaging)
  ],
  [
    + Lietotājs izvēlas pieslēgties ar ārējo pakalpojumu un tiek pāradresēts uz ārējā pakalpojuma autorizācijas lapu.
    + Pēc veiksmīgas autentifikācijas sistēma saņem autorizācijas žetonu un iegūst ārējā pakalpojuma lietotāja unikālo konta identifikatoru.
    + Ja autentifikācija ar ārējo pakalpojumu nav veiksmīga, tiek izvadīts kļūdas paziņojums EMSG_08 un darbība tiek pārtraukta.
    + Sistēma pēc ārējā pakalpojuma konta identifikatora un autentifikācijas veida atrod atbilstošo Roamie lietotāja kontu. Ja konts netiek atrasts, tiek izvadīts EMSG_24.
    + Ja konts ir bloķēts, tiek parādīts paziņojums EMSG_11.
    + Ja konts ir deaktivizēts un deaktivizācijas termiņš nav beidzies vai konts ir deaktivizēts bez noteikta beigu termiņa, tiek izvadīts EMSG_12. Ja deaktivizācijas termiņš ir beidzies, sistēma atjauno konta aktīvo statusu un laukam deaktivizets_lidz piešķir NULL vērtību.
    + Ja pārbaudes ir veiksmīgas, tiek izveidota autorizēta sesija un lietotājs tiek pāradresēts uz sistēmu. Sistēma saglabā ierīces push žetonu laukā push_zetons, aizstājot iepriekšējo.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Kļūdas: EMSG_01, EMSG_02, EMSG_08, EMSG_11, EMSG_12, EMSG_24.],
) <FT_6>

#function-table(
  "Atslēgties",
  "LM_07",
  [Lietotājs beidz darbu ar sistēmu un atslēdzas no sava konta.],
  [
    Nav
  ],
  [
    + Lietotājs nospiež pogu "Atslēgties".
    + Tiek pārtraukta aktīvā lietotāja sesija un dzēsti autorizācijas žetoni. Laukam push_zetons tiek piešķirta NULL vērtība, lai atslēgtā ierīcē vairs netiktu sūtīti paziņojumi.
    + Lietotājam tiek izvadīts paziņojums SMSG_05.
    + Lietotājs tiek pāradresēts uz autentifikācijas vai sākuma skatu.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
    
  ],
  [Paziņojumi: SMSG_05; Kļūdas: EMSG_01, EMSG_02, EMSG_03]
) <FT_7>

#function-table(
  "Verificēt kontu",
  "LM_08",
  [Reģistrēts lietotājs veic savas identitātes verifikāciju, izmantojot Sumsub pakalpojumu.],
  [
    Sumsub SDK autorizācijas žetons - teksts - obligāts lauks (tiek iegūts automātiski no Sumsub) \
    Personu apliecinoša dokumenta dati un sejas biometrija - fails - obligāti dati (tiek nodoti tieši Sumsub saskarnē)
  ],
  [
    + Lietotājs nospiež pogu "Verificēt kontu", un sistēma iniciē Sumsub verifikācijas saskarni.
    + Lietotājs Sumsub logā iesniedz nepieciešamos dokumentus un sejas skenējumu.
    + Pēc dokumentu veiksmīgas nosūtīšanas pārbaudei sistēma datubāzē iestata lietotāja verifikācijas statusu uz 1 (gaida pārbaudi) un attēlo paziņojumu SMSG_06.
    + Ja Sumsub pakalpojums nav pieejams vai nevar izveidot savienojumu, tiek parādīta kļūda EMSG_15.
    + Ja Sumsub automātiski vai manuāli noraida verifikāciju, sistēma iestata lietotāja verifikācijas statusu uz 0 (nav verificēts) un izvada EMSG_14.
    + Veiksmīgas pārbaudes gadījumā sistēma iestata lietotāja verifikācijas statusu uz 2 (verificēts), maina lietotāja lomu uz 1 (verificēts reģistrēts lietotājs) un saglabā verifikācijas datumu. Lietotājam tiek piešķirtas verificēta lietotāja piekļuves tiesības un parādīts paziņojums SMSG_07.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_06, SMSG_07; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_14, EMSG_15]
) <FT_8>

#function-table(
  "Mainīt privātuma iestatījumus",
  "LM_09",
  [Lietotājs var mainīt konta privātuma un drošības iestatījumus.],
  [
    Lietotāja ID - vesels skaitlis - obligāts lauks (sistēmas noteikts) \
    Push paziņojumu saņemšana - loģiskā vērtība - obligāts lauks (sākotnēji aizpildīts ar esošo vērtību) \
    Neverificētu lietotāju ziņu paziņojumu klusināšana - loģiskā vērtība - obligāts lauks (sākotnēji aizpildīts ar esošo vērtību) \
    Atrašanās vietas redzamība citiem lietotājiem interaktīvajā kartē - loģiskā vērtība - obligāts lauks (sākotnēji aizpildīts ar esošo vērtību)
  ],
  [
    + Lietotājs atver privātuma iestatījumu sadaļu un veic izmaiņas savās preferencēs.
    + Lietotājs nospiež saglabāšanas pogu, un sistēma atjaunina lietotāja privātuma iestatījumus datubāzē. Saglabātie iestatījumi tiek izmantoti ziņu saņemšanas, push paziņojumu nosūtīšanas un atrašanās vietas attēlošanas funkcijās.
    + Veiksmīgas saglabāšanas gadījumā lietotājs saņem apstiprinājuma paziņojumu SMSG_08.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_08; Kļūdas: EMSG_01, EMSG_02, EMSG_03]
) <FT_9>

=== Informāciju modulis
//DPD2 šim modulim
#figure( image("assets/InformacijaDPD2.png", width: 110%), caption: [2.līmeņa DPD informāciju modulim], )

#function-table(
  "Apskatīt vispārīgo informāciju par lietotni",
  "IN_01",
  [Vieslietotājs var iepazīties ar lietotnes sākumlapu un vispārīgo informāciju par platformu.],
  [
    Nav
  ],
  [
    + Lietotājs atver aplikācijas sākumlapu.
    + Sistēma ielādē un attēlo iepriekš sagatavotu informatīvo saturu par platformas priekšrocībām, sabiedrībā populāru cilvēku viedokļus un lietotāju atsauksmes.
    + Skatā lietotājam tiek piedāvātas arī saites uz reģistrāciju (jauniem klientiem) vai autorizāciju (esošajiem lietotājiem).
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Lietotnes vispārīgā informācija, reklāmas materiāli un atsauksmes. Kļūdas: EMSG_01, EMSG_02]
) <FT_10>

#function-table(
  "Apskatīt lietotnes statistiku",
  "IN_02",
  [Vieslietotājs var aplūkot platformas kopējo statistiku.],
  [
    Nav
  ],
  [
    + Lietotājs atver sākumlapas statistikas sadaļu.
    + Sistēma nolasa reģistrēto lietotāju datus no tabulas lietotajs, aprēķina kopējo reģistrēto lietotāju skaitu un lietotāju sadalījumu pa valstīm un pilsētām. Iegūtie rezultāti tiek attēloti skaitliskā veidā un vizuālā krāsu kartē.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Reģistrēto lietotāju kopējais skaits un lietotāju ģeogrāfiskā sadalījuma krāsu karte. Kļūdas: EMSG_01, EMSG_02]
) <FT_11>

#function-table(
  "Izlasīt noteikumus un GDPR",
  "IN_03",
  [Lietotājs var iepazīties ar lietotnes lietošanas noteikumiem, privātuma politiku un Vispārīgās datu aizsardzības regulas (GDPR) prasībām.],
  [
    Nav
  ],
  [
    + Lietotājs izvēlas saiti vai sadaļu "Lietošanas noteikumi".
    + Sistēma ielādē un attēlo lietotnes lietošanas noteikumus, privātuma politiku un informāciju par GDPR prasībām.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Lietošanas noteikumi, privātuma politika un informācija par GDPR. Kļūdas: EMSG_01, EMSG_02]
) <FT_12>

=== Saderības modulis
//DPD2 šim modulim
#figure( image("assets/SaderibaDPD2.png", width: 110%), caption: [2.līmeņa DPD saderību modulim], )

#function-table(
  "Izpildīt MBTI testu",
  "SM_01",
  [Verificēts lietotājs var aizpildīt MBTI personības tipa testu, kura rezultāts tiek saglabāts un pievienots viņa profilam.],
  [
    MBTI jautājumu atbildes - 20 atbildes, katra ir vesels skaitlis no 1 līdz 5 Likerta skalā (jautājuma numurs no 1 līdz 20, sk. @pielikums-mbti) - obligāti lauki
  ],
  [
    + Lietotājs atver MBTI testa sadaļu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs secīgi atbild uz visiem jautājumiem.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
    + Sistēma pārbauda, vai lietotājs ir sniedzis atbildes uz visiem testa jautājumiem. Ja kāda atbilde nav norādīta, tiek izvadīts EMSG_04. Pēc visu atbilžu saņemšanas sistēma aprēķina lietotāja MBTI personības tipu pēc noteikumiem (sk. @pielikums-mbti), saglabā rezultātu un testa izpildes datumu tabulā mbti_rezultats un piesaista rezultātu lietotāja profilam. Ja lietotājam rezultāts jau ir (tests izpildīts atkārtoti), sistēma to atjaunina.
    + Lietotājs saņem paziņojumu SMSG_09.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Lietotāja MBTI personības tips. Paziņojumi: SMSG_09; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16]
) <FT_13>

#function-table(
  "Meklēt lietotājus pēc interesēm",
  "SM_02",
  [Verificēts lietotājs var meklēt citus platformas lietotājus, balstoties uz kopīgām interesēm un MBTI testa rezultātiem.],
  [
    Meklējamās intereses - izvēle no saraksta, viena vai vairākas intereses no datubāzē glabātā interešu klasifikatora (sk. @pielikums-intereses) - neobligāts lauks \
    Vecuma diapazons (min./maks.) - veseli skaitļi (gadi) - neobligāti lauki \
    Meklēšanas rādiuss (km) - vesels skaitlis - neobligāts lauks \
    Dzimums - izvēle no saraksta (sieviete, vīrietis) - neobligāts lauks \
    Lietotāja MBTI personības tips (teksts, 4 burti) un profilā norādītās intereses - neobligāti lauki (tiek iegūti automātiski no datubāzes)
  ],
  [
    + Lietotājs atver meklēšanas sadaļu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs izvēlas vienu vai vairākas meklējamās intereses no tabulā interese glabātā interešu klasifikatora un pēc nepieciešamības norāda papildu meklēšanas filtrus.
    + Sistēma atlasa aktīvus verificētus lietotājus, kuri atbilst norādītajiem vecuma, dzimuma un meklēšanas rādiusa kritērijiem. Ja ir izvēlētas intereses, atlasītajam lietotājam jābūt vismaz vienai no izvēlētajām interesēm. Nenorādītie filtri netiek izmantoti atlasē. No rezultātiem tiek izslēgts pats meklēšanas veicējs un savstarpēji bloķētie lietotāji.
    + Katram atlasītajam lietotājam sistēma vispirms nolasa saglabāto rezultātu no tabulas saderiba. Ja rezultāta nav vai pēc pēdējā aprēķina (aprekina_laiks) kādam no abiem lietotājiem ir mainītas intereses vai MBTI testa rezultāts, sistēma aprēķina kopējo saderības procentu, salīdzinot abu lietotāju MBTI personības tipus un profilā norādītās intereses. Par katru sakrītošo MBTI tipa pozīciju tiek piešķirti 15 procentpunkti. Ja lietotājiem ir vismaz divas kopīgas intereses, par katru kopīgo interesi tiek piešķirti 10 procentpunkti, nepārsniedzot 40 procentpunktus par interesēm. Maksimālais kopējais saderības rezultāts ir 100%. Ja kādam no lietotājiem nav MBTI testa rezultāta, punkti par MBTI netiek piešķirti, un rezultātu veido tikai punkti par interesēm; ja nav arī kopīgu interešu, rezultāts ir 0%.
    + Visi aprēķinātie saderības rezultāti un aprēķina laiks tiek saglabāti tabulā saderiba neatkarīgi no to lieluma; ja attiecīgajam lietotāju pārim rezultāts jau eksistē, tas tiek atjaunināts. Par saderīgiem tiek atlasīti tikai tie lietotāji, kuru kopējais saderības rādītājs sasniedz vismaz 50%.
    + Ja pēc norādītajām interesēm un MBTI kritērijiem nevienu lietotāju neatrod, sistēma parāda paziņojumu SMSG_10.
    + Ja rezultāti tiek atrasti, lietotāji tiek sakārtoti dilstošā secībā pēc saderības procenta un attēloti lietotāja saskarnē. //todo: tiebreaker
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Atlasīto lietotāju saraksts un saderības procenti. Paziņojumi: SMSG_10; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16]
) <FT_14>

#function-table(
  "Apskatīt saderības rezultātu",
  "SM_03",
  [Verificēts lietotājs var apskatīt savu saderības pakāpi un rezultātus ar citiem lietotājiem.],
  [
    Mērķa lietotāja ID - vesels skaitlis - obligāts lauks (sistēmas noteikts)
  ],
  [
    + Lietotājs izvēlas apskatīt saderību ar konkrētu lietotāju vai saderības pārskatu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma nolasa attiecīgā lietotāju pāra saderības rezultātu no tabulas saderiba. Ja rezultāts neeksistē vai pēc pēdējā aprēķina (aprekina_laiks) kādam no abiem lietotājiem ir mainītas intereses (tabulas lietotajs lauks intereses_atjauninatas) vai MBTI testa rezultāts (tabulas mbti_rezultats lauks izpildes_datums) ir saglabāts vai atjaunināts, sistēma veic saderības aprēķinu atbilstoši funkcijā SM_02 definētajam algoritmam un saglabā vai atjaunina rezultātu datubāzē, arī tad, ja kādam lietotājam nav MBTI testa rezultāta (tad rezultātu veido tikai punkti par interesēm).
    + Sistēma attēlo rezultātu vizuālā pārskatā (saderības %, kopīgās intereses un MBTI tipu aprakstu).
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Lietotāju savstarpējās saderības procents, kopīgās intereses un MBTI personības tipu apraksti. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16]
) <FT_15>

#function-table(
  "Atrast vietējos cilvēkus pirms ceļojuma",
  "SM_04",
  [Verificēts lietotājs var atrast un sazināties ar vietējiem iedzīvotājiem un domubiedriem izvēlētajā pilsētā vai teritorijā pasākumu, aktivitāšu vai braucienu plānošanai.],
  [
    Valsts un pilsēta - teksti - obligāti lauki \
    Intereses - izvēle no saraksta, viena vai vairākas (sk. @pielikums-intereses) - neobligāts lauks
  ],
  [
    + Lietotājs atver vietējo cilvēku meklēšanas sadaļu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs norāda valsti un pilsētu, kurā vēlas atrast vietējos iedzīvotājus, un pēc nepieciešamības izvēlas intereses no interešu klasifikatora. Ja obligātie lauki nav aizpildīti, tiek izvadīts EMSG_04.
    + Sistēma atlasa aktīvus verificētus lietotājus pēc viņu profilā norādītās valsts un pilsētas, kā arī pēc interesēm, ja tās ir izvēlētas. Katram atlasītajam lietotājam saderības procents tiek iegūts tāpat kā funkcijā SM_02: tiek nolasīts saglabātais rezultāts vai, ja tā nav vai tas ir novecojis, aprēķināts atbilstoši SM_02 algoritmam un saglabāts tabulā saderiba. Ja kādam lietotājam nav MBTI testa rezultāta, rezultātu veido tikai punkti par interesēm.
    + Ja pēc norādītajiem kritērijiem lietotāji netiek atrasti, tiek parādīts paziņojums SMSG_10.
    + Veiksmīgas meklēšanas gadījumā tiek attēlots atbilstošo lietotāju saraksts turpmākai saziņai.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Atbilstošo vietējo lietotāju saraksts un pieejamie saderības rezultāti. Paziņojumi: SMSG_10; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16]
) <FT_16>

=== Sociālo plūsmu modulis
//DPD2 šim modulim
#figure( image("assets/SocialaDPD2.png", width: 110%), caption: [2.līmeņa DPD sociālo plūsmu modulim], )

#function-table(
  "Apskatīt sociālo plūsmu",
  "SP_01",
  [Lietotājs var aplūkot sociālo plūsmu ar citu lietotāju publicētajiem ierakstiem.],
  [
    Nav
  ],
  [
    + Lietotājs atver sociālās plūsmas sadaļu.
    + Sistēma nolasa jaunākos ierakstus no datubāzes, ņemot vērā ierakstu redzamības iestatījumus. Tiek atlasīti publiskie ieraksti un to lietotāju sekotājiem paredzētie ieraksti, kuriem lietotājs seko, kā arī paša lietotāja ieraksti. Tiek atlasīti arī ieraksti, ar kuriem dalījušies lietotāji, kuriem lietotājs seko (tabula kopigosana), ja lietotājam ir piekļuve oriģinālajam ierakstam; šādam ierakstam tiek parādīts arī kopīgotāja pievienotais papildu teksts. Pie katra ieraksta sistēma nolasa pievienotos mediju failus (tabula medija_fails), atzīmju „patīk” skaitu (tabula ieraksta_patik) un komentāru skaitu (tabula komentars). Ja nav pieejams neviens ieraksts, tiek attēlots SMSG_11.
    + Ja radusies kļūda datu ielādē, tiek izvadīta kļūda EMSG_18.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Sociālajā plūsmā attēlojamo ierakstu saraksts. Paziņojumi: SMSG_11; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_18]
) <FT_17>

#function-table(
  "Dalīties ar ierakstu",
  "SP_02",
  [Lietotājs var dalīties (kopīgot) ar plūsmā esošu ierakstu.],
  [
    Ieraksta ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks \
    Papildu teksts - teksts (līdz 500 rakstzīmēm) - neobligāts lauks, pieejams tikai verificētiem lietotājiem.
  ],
  [
    + Lietotājs pie izvēlētā ieraksta nospiež pogu "Dalīties".
    + Sistēma pārbauda, vai lietotājam ir piekļuve izvēlētajam ierakstam un vai lietotājs to jau nav kopīgojis. Ja ieraksts jau ir kopīgots, atkārtots ieraksts netiek izveidots. Neverificētam lietotājam papildu teksta lauks netiek rādīts, un ieraksts tiek kopīgots bez teksta. Ja papildu teksts pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27. Pretējā gadījumā sistēma izveido kopīgošanas ierakstu tabulā kopigosana.
    + Veiksmīgas kopīgošanas gadījumā tiek parādīts paziņojums SMSG_12.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_12; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_27]
) <FT_18>

#function-table(
  "Izveidot ierakstu",
  "SP_03",
  [Verificēts lietotājs var izveidot un publicēt jaunu ierakstu (tekstu, attēlus vai video) sociālajā plūsmā.],
  [
    Ieraksta teksts - teksts (līdz 2000 rakstzīmēm) - neobligāts lauks \
    Pievienotie attēli vai video - fails - neobligāts lauks \
    Vismaz vienam no abiem iepriekš minētajiem laukiem jābūt aizpildītam. \
    Ieraksta redzamība - izvēle no saraksta (publisks vai tikai sekotājiem) - obligāts lauks.
  ],
  [
    + Lietotājs atver ieraksta izveides logu un pievieno tekstveida saturu, attēlu vai video, vai abus kopā.
    + Sistēma pārbauda lietotāja verifikācijas statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pārbauda, vai lietotājs ir ievadījis ieraksta tekstu vai pievienojis vismaz vienu failu un norādījis ieraksta redzamību. Ja nepieciešamie dati nav norādīti, tiek izvadīts EMSG_04. Ja ieraksta teksts pārsniedz 2000 rakstzīmes, tiek izvadīts EMSG_27.
    + Ja ir pievienoti faili, sistēma tos augšupielādē. Ja augšupielāde neizdodas, ieraksts netiek publicēts un tiek izvadīts EMSG_17.
    + Pēc veiksmīgas datu pārbaudes sistēma saglabā ierakstu, tā autoru, redzamības iestatījumu un publicēšanas datumu un laiku tabulā ieraksts. Katra pievienotā faila veids (attēls vai video), saite, izmērs un augšupielādes datums tiek saglabāti tabulā medija_fails. Ieraksts tiek publicēts, un lietotājam tiek parādīts SMSG_13.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_13; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16, EMSG_17, EMSG_27]
) <FT_19>

#function-table(
  "Atzīmēt ierakstu 'patīk'",
  "SP_04",
  [Verificēts lietotājs var atzīmēt cita lietotāja ierakstu ar "patīk" (like).],
  [
    Ieraksta ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks
  ],
  [
    + Lietotājs nospiež pogu "Patīk" zem izvēlētā ieraksta.
    + Sistēma pārbauda lietotāja verifikācijas statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pārbauda, vai lietotājs iepriekš ir atzīmējis izvēlēto ierakstu ar „Patīk”. Ja atzīme neeksistē, sistēma izveido ierakstu tabulā ieraksta_patik un izsauc funkciju CH_04 ar paziņojumu SMSG_18. Ja atzīme jau eksistē, sistēma to dzēš. Pēc darbības sistēma no tabulas ieraksta_patik nolasa ieraksta atzīmju skaitu un atjaunina saskarnē attēloto skaitu.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Atjaunināts ieraksta atzīmju „Patīk” skaits. Paziņojumi: SMSG_18 (ieraksta autoram, izmantojot CH_04); Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16]
) <FT_20>

#function-table(
  "Komentēt ierakstu",
  "SP_05",
  [Verificēts lietotājs var pievienot komentāru zem publicēta ieraksta.],
  [
    Ieraksta ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks \
    Komentāra teksts - teksts (līdz 500 rakstzīmēm) - obligāts lauks.
  ],
  [
    + Lietotājs atver ieraksta komentārus, kurus sistēma nolasa no tabulas komentars un attēlo, ievada komentāra tekstu un nospiež pogu "Komentēt".
    + Sistēma pārbauda lietotāja verifikācijas statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pārbauda komentāra tekstu. Ja komentārs nav aizpildīts, tiek izvadīts EMSG_04. Ja komentāra teksts pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27. Ja dati ir korekti, komentārs tiek saglabāts tabulā komentars kopā ar autoru un izveides datumu un laiku un attēlots zem attiecīgā ieraksta. Sistēma izsauc CH_04, lai ieraksta autors saņemtu paziņojumu SMSG_18.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Publicētais komentārs. Paziņojumi: SMSG_18 (ieraksta autoram, izmantojot CH_04); Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16, EMSG_27.]
) <FT_21>

#function-table(
  "Sekot lietotājam",
  "SP_06",
  [Lietotājs var piesekot citam platformas lietotājam, lai redzētu viņa aktivitātes.],
  [
    Mērķa lietotāja ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks
  ],
  [
    + Lietotājs cita lietotāja profilā vai plūsmā nospiež pogu "Sekot".
    + Sistēma pārbauda, vai starp abiem lietotājiem jau pastāv attiecīgā sekošanas saite. Ja saite neeksistē, sistēma izveido ierakstu tabulā seko un izsauc CH_04 ar paziņojumu SMSG_17. Atkārtota sekošanas saite netiek izveidota.
    + Sistēma izvada paziņojumu SMSG_14 (ietverot mērķa lietotāja lietotājvārdu).
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_14, SMSG_17 (lietotājam, kuram sāk sekot, izmantojot CH_04), SMSG_17; Kļūdas: EMSG_01, EMSG_02, EMSG_03]
) <FT_22>

#function-table(
  "Apskatīt cita lietotāja profilu",
  "SP_07",
  [Lietotājs var apskatīt cita platformas lietotāja publisko profilu un viņa publicēto saturu.],
  [
    Mērķa lietotāja ID vai profila saite - vesels skaitlis vai teksts (sistēmas noteikts) - obligāts lauks
  ],
  [
    + Lietotājs izvēlas un atver cita lietotāja profilu.
    + Sistēma nolasa mērķa lietotāja publiski pieejamos profila datus, tostarp lietotājvārdu, vārdu, uzvārdu, profila attēlu, profila aprakstu, intereses, valodas un MBTI personības tipu, ja šie dati ir pieejami. Sistēma atlasa lietotāja publicētos ierakstus kopā ar to mediju failiem atbilstoši to redzamības iestatījumiem un profila apskatītāja piekļuves tiesībām.
    + Ja saturu neizdodas ielādēt, tiek attēlots paziņojums EMSG_18.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Publiski pieejamie profila dati un pieejamie lietotāja ieraksti. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_18.]
) <FT_23>

=== Ziņojumapmaiņu modulis
//DPD2 šim modulim
#figure( image("assets/ZinojumuDPD2.png", width: 110%), caption: [2.līmeņa DPD ziņojumapmaiņu modulim], )

#function-table(
  "Sūtīt ziņu",
  "CH_01",
  [Lietotājs var nosūtīt privātu ziņu citam platformas lietotājam.],
  [
    Saņēmēja lietotāja ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks \
    Ziņas teksts - teksts (līdz 1000 rakstzīmēm) - neobligāts lauks \
    Ziņas pielikums - fails - neobligāts lauks \
    Vismaz vienam no ziņas satura laukiem jābūt aizpildītam.
  ],
  [
    + Lietotājs atver saraksti ar izvēlēto lietotāju, ievada tekstu un/vai pievieno failu un nospiež pogu "Sūtīt".
    + Sistēma pārbauda, vai ziņas teksts vai pielikums ir pievienots. Ja ziņai nav satura, tiek izvadīts EMSG_04. Ja ziņas teksts pārsniedz 1000 rakstzīmes, tiek izvadīts EMSG_27. Sistēma pārbauda, vai sūtītājs nav bloķēts saņēmēja čatā. Ja sūtītājs ir bloķēts, ziņas nosūtīšana tiek pārtraukta un tiek izvadīts EMSG_19.
    + Sistēma pārbauda, vai starp sūtītāju un saņēmēju jau eksistē saruna. Ja saruna neeksistē, sistēma izveido ierakstu tabulā saruna ar uzsācēju (sūtītāju), saņēmēju un izveides datumu un laiku. Ziņa tiek saglabāta tabulā zina kopā ar sūtītāju, nosūtīšanas datumu un laiku un piegādes statusu 0 (nosūtīta) un piesaistīta attiecīgajai sarunai.
    + Sistēma pārbauda saņēmēja privātuma iestatījumus: ja saņēmējs ir iestatījis saņemt ziņas no neverificētiem lietotājiem bez notifikācijas un sūtītājs ir neverificēts (PRL), ziņa tiek nogādāta saņēmēja atsevišķajā ziņu sadaļā un push paziņojums netiek nosūtīts. Ja saruna tiek izveidota šīs ziņas dēļ, tās laukam sadala tiek piešķirta vērtība 1 (ziņas no neverificētiem lietotājiem), citādi 0 (galvenā sadaļa). Pretējā gadījumā sistēma izsauc CH_04, nododot saņēmēja ID un sūtītāja lietotājvārdu, un saņēmējam tiek nosūtīts paziņojums SMSG_16.
    + Ja radusies kļūda ziņas apstrādē vai nosūtīšanā, tiek izvadīts paziņojums EMSG_19.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_16; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_19, EMSG_27]
) <FT_24>

#function-table(
  "Lasīt ziņas",
  "CH_02",
  [Lietotājs var aplūkot saņemtās un nosūtītās ziņas, kā arī sarakstu vēsturi.],
  [
    Sarunas ID - vesels skaitlis (tiek iegūts automātiski, izvēloties konkrētu sarunu) - obligāts lauks.
  ],
  [
    + Lietotājs atver ziņu / čata sadaļu, kurā sarunas ir sadalītas pēc lauka sadala, un izvēlas konkrētu saraksti.
    + Sistēma pārbauda, vai lietotājs ir izvēlētās sarunas dalībnieks. Ja lietotājam ir piekļuve sarunai, sistēma nolasa sarakstes datus no datubāzes un attēlo tos lietotāja saskarnē. Pretējā gadījumā piekļuve sarunai tiek liegta.
    + Lietotāja saņemtajām un atvērtajām ziņām datubāzē tiek atjaunināts piegādes statuss uz „Izlasīta”.
    + Ja ziņas neizdodas ielādēt, tiek attēlots paziņojums EMSG_18.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Izvēlētās sarunas ziņu saraksts. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_18.]
) <FT_25>

#function-table(
  "Bloķēt lietotāju čatā",
  "CH_03",
  [Lietotājs var nobloķēt citu lietotāju čatā, lai pārtrauktu jebkādu turpmāko ziņu saņemšanu no viņa.],
  [
    Bloķējamā lietotāja ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks
  ],
  [
    + Lietotājs sarakstes logā vai profila opcijās izvēlas "Bloķēt lietotāju čatā".
    + Sistēma pārbauda, vai starp attiecīgajiem lietotājiem jau eksistē bloķēšanas ieraksts. Ja ieraksts neeksistē, sistēma izveido bloķēšanas ierakstu tabulā blokesana. Atkārtots bloķēšanas ieraksts netiek izveidots.
    + Sistēma attēlo paziņojumu SMSG_15 (ietverot bloķētā lietotāja lietotājvārdu).
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_15; Kļūdas: EMSG_01, EMSG_02, EMSG_03]
) <FT_26>

#function-table(
  "Saņemt push paziņojumus",
  "CH_04",
  [Lietotājs saņem sistēmas un citu moduļu ģenerētos reāllaika (push) paziņojumus ierīces ekrānā vai aplikācijā.],
  [
    Paziņojuma saņēmēja ID - vesels skaitlis (sistēmas noteikts) - obligāts lauks \
    Paziņojuma tips - izvēle no saraksta (SMSG_16, SMSG_17, SMSG_18, SMSG_21, SMSG_22; sistēmas nodots) - obligāts lauks \
    Saistītie dati - lietotājvārds (teksts līdz 40 rakstzīmēm) vai pārkāptā noteikuma numurs (vesels skaitlis no 1 līdz 6) (sistēmas nodoti) - obligāti lauki
  ],
  [
    + Cita funkcija izsauc CH_04, nododot saņēmēja ID, notikuma veidu un saistītos datus.
    + Sistēma pēc notikuma veida sagatavo paziņojuma tekstu:
      - par jaunu čata ziņu (CH_01) - SMSG_16 ar sūtītāja lietotājvārdu;
      - par jaunu sekotāju (SP_06) - SMSG_17 ar sekotāja lietotājvārdu;
      - par atzīmi „patīk” vai komentāru (SP_04, SP_05) - SMSG_18 ar attiecīgā lietotāja lietotājvārdu;
      - par izdotu brīdinājumu (MD_05) - SMSG_21 ar pārkāptā noteikuma numuru;
      - par dzēstu saturu (MD_04) - SMSG_22 ar pārkāptā noteikuma numuru.
    + Sistēma nolasa saņēmēja iestatījumu push_pazinojumi. Ja tā vērtība ir FALSE, paziņojums netiek nosūtīts un funkcija beidz darbu.
    + Sistēma nolasa saņēmēja ierīces žetonu no lauka push_zetons. Ja tā vērtība ir NULL, paziņojums netiek nosūtīts.
    + Sistēma nosūta sagatavoto paziņojumu uz ierīci ar šo žetonu, izmantojot Firebase Cloud Messaging pakalpojumu, un saņēmējs to redz ierīces ekrānā vai lietotnē. Ja pakalpojums nav pieejams, paziņojums netiek piegādāts, bet izsaucošās funkcijas darbība netiek pārtraukta.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
  ],
  [Paziņojumi: SMSG_16, SMSG_17, SMSG_18, SMSG_21, SMSG_22; Kļūdas: EMSG_01, EMSG_02]
) <FT_27>

=== Interaktīvās kartes modulis
//DPD2 šim modulim
#figure( image("assets/KarteDPD2.png", width: 110%), caption: [2.līmeņa DPD interaktīvās kartes modulim], ) <dpd2-karte>

#function-table(
  "Apskatīt interaktīvo karti",
  "MP_01",
  [Verificēts lietotājs var atvērt un apskatīt interaktīvo karti ar savu pašreizējo atrašanās vietu.],
  [
    Lietotāja ģeolokācijas koordinātas - platums (decimālskaitlis no −90 līdz 90) un garums (decimālskaitlis no −180 līdz 180) (tiek iegūtas automātiski no ierīces GPS tūlīt pēc piekļuves atļaušanas) - obligāti lauki \
    Kartes slāņu pieprasījums (tiek pieprasīts automātiski no Google Maps API)
  ],
  [
    + Lietotājs atver kartes sadaļu saskarnē.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pieprasa ierīces atrašanās vietas atļaujas. Ja piekļuve nav dota vai ir bloķēta, tiek izvadīta kļūda EMSG_20.
    + Sistēma, izmantojot Google Maps API, ielādē kartes grafisko saskarni un centrē karti uz lietotāja pašreizējo atrašanās vietu. Sistēma nolasa no tabulas tiksanas kartes apgabalā paredzētās tikšanās un aktivitātes, nosaka to atrašanās vietu pēc koordinātām tabulā lokacija un attēlo tās kartē. Ja lietotāja privātuma iestatījumi atļauj atrašanās vietas kopīgošanu, sistēma saglabā lietotāja aptuvenās atrašanās vietas koordinātas.
    + Ja kartes datus neizdevās ielādēt servera vai karšu servisa kļūdas dēļ, tiek parādīts paziņojums EMSG_21.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Interaktīvā karte ar pieejamajām tikšanās vietām un aktivitātēm. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16, EMSG_20, EMSG_21.]
) <FT_28>

#function-table(
  "Apskatīt lietotājus kartē",
  "MP_02",
  [Verificēts lietotājs var redzēt citus lietotājus uz interaktīvās kartes savā tuvumā.],
  [
    Lietotāja konta statuss - izvēle no saraksta (0 - bloķēts, 1 - aktīvs, 2 - deaktivizēts) (tiek iegūts automātiski no lietotāja profila) - obligāts lauks \
    Meklēšanas rādiuss kartē - decimālskaitlis (kilometros) - neobligāts lauks (ja nav norādīts, tiek izmantots noklusējuma rādiuss 5 km, ar iespēju saskarnē to mainīt) \
    Profilu filtrēšanas kritēriji - vecums (vesels skaitlis) un intereses (izvēle no interešu saraksta) - neobligāti lauki \
    Citu lietotāju koordinātas - platums un garums (decimālskaitļi) - un atrašanās vietas redzamības iestatījums (loģiskā vērtība) (tiek nolasīti automātiski no datubāzes)
  ],
  [
    + Lietotājs kartes saskarnē aktivizē citu lietotāju attēlošanas slāni.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pieprasa ierīces atrašanās vietas atļaujas. Ja piekļuve nav dota vai ir bloķēta, tiek izvadīta kļūda EMSG_20.
    + Sistēma nolasa no datubāzes aktīvu verificētu lietotāju aptuvenās atrašanās vietas koordinātas un profila datus. Tiek atlasīti lietotāji, kuri atrodas izvēlētajā meklēšanas rādiusā, atbilst norādītajiem filtrēšanas kritērijiem un kuru privātuma iestatījumi atļauj atrašanās vietas attēlošanu citiem lietotājiem.
    + Sistēma no atlases izslēdz pašu lietotāju un savstarpēji bloķētos lietotājus. Atbilstošo lietotāju aptuvenās atrašanās vietas tiek attēlotas kartes saskarnē.
    + Ja kartes vai citu lietotāju datu ielāde neizdodas, tiek parādīts paziņojums EMSG_21.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Interaktīvā karte ar atlasīto lietotāju atrašanās vietu marķieriem. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16, EMSG_20, EMSG_21.]
) <FT_29>

=== Notikumu modulis
//DPD2 šim modulim
#figure( image("assets/NotikumuDPD2.png", width: 110%), caption: [2.līmeņa DPD notikumu modulim], ) <dpd2-notikumi>

#function-table(
  "Izveidot tikšanos vai aktivitāti",
  "ET_01",
  [Verificēts lietotājs var izveidot jaunu tikšanos vai aktivitāti.],
  [
    Nosaukums - teksts (līdz 100 rakstzīmēm) - obligāts lauks \
    Apraksts - teksts (līdz 1000 rakstzīmēm) - obligāts lauks \
    Kategorija - izvēle no saraksta (interešu kategorijas, sk. @pielikums-intereses) - obligāts lauks \
    Datums un laiks - datums un laiks (nākotnē) - obligāts lauks \
    Maksimālais dalībnieku skaits - vesels skaitlis (vismaz 1) - neobligāts lauks \
    Lietotāja konta statuss - vesels skaitlis (tiek iegūts automātiski no lietotāja profila datubāzē) \
    Tikšanās norises vieta - adrese (teksts līdz 200 rakstzīmēm) vai vieta kartē (platums −90…90 un garums −180…180, decimālskaitļi) - obligāts lauks.
  ],
  [
    + Lietotājs atver jaunas tikšanās/aktivitātes izveides formu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs aizpilda vajadzīgos laukus un apstiprina izveidi.
    + Sistēma pārbauda ievadītos datus. Ja kāds no obligātajiem laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja norādītais tikšanās datums un laiks nav nākotnē, tiek izvadīts EMSG_25. Ja nosaukums pārsniedz 100, apraksts 1000 vai adrese 200 rakstzīmes, tiek izvadīts EMSG_27. Ja norādītais maksimālais dalībnieku skaits ir mazāks par 1, tiek izvadīts EMSG_32.
    + Ja ievadītie dati ir korekti, sistēma pēc ievadītās adreses vai kartē izvēlētā punkta, izmantojot Google Maps API, nosaka vietas koordinātas, valsti un pilsētu un atrod tabulā lokacija ierakstu ar šīm koordinātām vai, ja tāda nav, izveido jaunu. Sistēma saglabā jauno tikšanos vai aktivitāti tabulā tiksanas, piešķir izveides datumu un sasaista tikšanos ar norises vietu un tās izveidotāja profilu.
    + Pēc veiksmīgas saglabāšanas sistēma attēlo paziņojumu SMSG_24.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_24; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16, EMSG_25, EMSG_27, EMSG_32.]
) <FT_30>

#function-table(
  "Pieteikties tikšanās vai aktivitātei",
  "ET_02",
  [Verificēts lietotājs var pieteikties citu lietotāju izveidotai tikšanās reizei vai aktivitātei.],
  [
    Izvēlētās tikšanās/aktivitātes ID - vesels skaitlis (tiek nodots automātiski, nospiežot pogu "Pieteikties") \
    Lietotāja konta statuss - vesels skaitlis (tiek iegūts automātiski no lietotāja profila datubāzē)
  ],
  [
    + Lietotājs izvēlas konkrētu tikšanos/aktivitāti un pieprasa pieteikšanos.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pārbauda, vai izvēlētā tikšanās eksistē tabulā tiksanas un vai tās sākuma laiks (sakuma_laiks) vēl nav pienācis. Sistēma pārbauda, vai lietotājs jau nav pieteicies attiecīgajai tikšanās reizei. Ja lietotājs jau ir pieteicies, tiek izvadīts EMSG_28. Ja tikšanās vairs nav pieejama vai pieteikušos lietotāju skaits tabulā tiksanas_dalibnieks ir sasniedzis tikšanās dalībnieku limitu (dalibnieku_limits), tiek izvadīts EMSG_22.
    + Ja visas pārbaudes ir veiksmīgas, sistēma reģistrē lietotāja pieteikumu tabulā tiksanas_dalibnieks un atjaunina saskarnē attēloto dalībnieku sarakstu.
    + Sistēma attēlo apstiprinājuma paziņojumu SMSG_25.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_25; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16, EMSG_22, EMSG_28.]
) <FT_31>

#function-table(
  "Izveidot ceļojuma grupu",
  "ET_03",
  [Verificēts lietotājs var izveidot jaunu ceļojuma grupu.],
  [
    Grupas nosaukums - teksts (līdz 100 rakstzīmēm) - obligāts lauks \
    Galamērķis - adrese (teksts līdz 200 rakstzīmēm) vai vieta kartē (platums −90…90 un garums −180…180, decimālskaitļi) - obligāts lauks \
    Ceļojuma laika periods / datumi - sākuma un beigu datums (datums; sākuma datums nākotnē, beigu datums ne agrāk par sākuma datumu) - obligāts lauks \
    Grupas apraksts un mērķi - teksts (līdz 1000 rakstzīmēm) - neobligāts lauks \
    Maksimālais dalībnieku skaits - vesels skaitlis (vismaz 1) - neobligāts lauks \
    Lietotāja konta statuss - vesels skaitlis (tiek iegūts automātiski no lietotāja profila datubāzē)
  ],
  [
    + Lietotājs atver ceļojuma grupas izveides logu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs aizpilda grupas datus un apstiprina izveidi.
    + Sistēma pārbauda, vai visi obligātie lauki ir aizpildīti. Ja kāds no laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja nosaukums pārsniedz 100, apraksts 1000 vai adrese 200 rakstzīmes, tiek izvadīts EMSG_27. Ja norādītais maksimālais dalībnieku skaits ir mazāks par 1, tiek izvadīts EMSG_32. Sistēma pārbauda, vai ceļojuma sākuma datums ir nākotnē un beigu datums nav agrāks par sākuma datumu. Ja datumi nav korekti, tiek izvadīts EMSG_25.
    + Ja ievadītie dati ir korekti, sistēma pēc ievadītā galamērķa vai kartē izvēlētā punkta, izmantojot Google Maps API, nosaka vietas koordinātas, valsti un pilsētu un atrod tabulā lokacija ierakstu ar šīm koordinātām vai, ja tāda nav, izveido jaunu. Sistēma saglabā jauno ceļojuma grupu tabulā celojuma_grupa. Sistēma piešķir grupai izveides datumu, saglabā norādīto dalībnieku limitu un iestata arhivēšanas pazīmi uz FALSE. Sistēma sasaista grupu ar izveidotāju (veidotaja_id), un izveidotājs tiek automātiski pievienots grupas dalībnieku sarakstam (tabula grupas_dalibnieks).
    + Sistēma parāda paziņojumu SMSG_26.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_26; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16, EMSG_25, EMSG_27, EMSG_32]
) <FT_32>

#function-table(
  "Pievienoties grupai",
  "ET_04",
  [Verificēts lietotājs var pievienoties esošai ceļojuma grupai.],
  [
    Izvēlētās ceļojuma grupas ID - vesels skaitlis (tiek nodots automātiski, izvēloties grupu) \
    Lietotāja konta statuss - vesels skaitlis (tiek iegūts automātiski no lietotāja profila datubāzē)
  ],
  [
    + Lietotājs izvēlas ceļojuma grupu un nospiež pogu "Pievienoties".
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Sistēma pārbauda, vai izvēlētā ceļojuma grupa eksistē un vai lietotājs jau nav tās dalībnieks. Ja lietotājs jau ir grupas dalībnieks, tiek izvadīts EMSG_28. Sistēma nosaka grupas stāvokli pēc ceļojuma datumiem, dalībnieku skaita, dalībnieku limita un arhivēšanas pazīmes. Ja grupa nav atvērta jauniem dalībniekiem, tiek izvadīts EMSG_22.
    + Ja visas pārbaudes ir veiksmīgas, sistēma pievieno lietotāju grupas dalībnieku sarakstam, izveidojot ierakstu tabulā grupas_dalibnieks.
    + Sistēma attēlo paziņojumu SMSG_27.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_27; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_16, EMSG_22, EMSG_28]
) <FT_33>

=== Moderācijas modulis
//DPD2 šim modulim
#figure( image("assets/ModeracijasDPD2.png", width: 110%), caption: [2.līmeņa DPD moderācijas modulim], ) <dpd2-moderacija>

Veicot moderācijas vai administrēšanas darbību, tabulā auditacijas_zurnals tiek saglabāts izpildītājs, darbības veids, mērķa lietotājs, datums un laiks, kā arī, ja attiecināms, satura veids un ID, pārkāptā noteikuma numurs un paskaidrojums. Darbību var veikt gan pēc ziņojuma, gan bez tā (piemēram, virslietotājam pašam pamanot pārkāpumu publicētajā saturā). Ja darbība uzsākta no ziņojuma par to pašu lietotāju, žurnāla ierakstā tiek saglabāts arī ziņojuma ID, citādi šis lauks paliek tukšs (NULL). Brīdinājumi atsevišķā tabulā netiek glabāti, tie ir žurnāla ieraksti. Noteikumu numuri sakrīt ar ziņojumu kategorijām: 1 - surogātpasts vai krāpniecība, 2 - uzmākšanās vai naida runa, 3 - nepiedienīgs saturs, 4 - viltus profils vai uzdošanās par citu, 5 - drošības apdraudējums, 6 - cits.

#function-table(
  "Ziņot par profilu vai saturu",
  "MD_01",
  [Verificēts lietotājs var nosūtīt ziņojumu (sūdzību) par cita lietotāja profilu vai publicēto saturu.],
  [
    Ziņojuma objekta ID - vesels skaitlis (lietotāja ID vai satura ID, tiek iegūts automātiski) \
    Ziņojuma kategorija - izvēle no saraksta (surogātpasts vai krāpniecība; uzmākšanās vai naida runa; nepiedienīgs saturs; viltus profils vai uzdošanās par citu; drošības apdraudējums; cits) - obligāts lauks \
    Papildu apraksts - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Lietotāja konta statuss - vesels skaitlis (tiek iegūts automātiski no lietotāja profila datubāzē) \
    Ziņojuma objekta veids - izvēle no saraksta (lietotāja profils, ieraksts, komentārs, tikšanās vai ceļojuma grupa) - sistēmas noteikts lauks.
  ],
  [
    + Lietotājs izvēlas opciju ziņot par profilu vai konkrētu saturu.
    + Sistēma pārbauda lietotāja konta statusu. Ja lietotājs nav verificēts, tiek izvadīta kļūda EMSG_16.
    + Lietotājs norāda ziņošanas iemeslu, pēc nepieciešamības pievieno aprakstu un nosūta ziņojumu. Ja obligātais ziņošanas iemesls nav norādīts, tiek izvadīts EMSG_04. Ja apraksts pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma saglabā ziņojumu tabulā moderacijas_zinojums: iesniedzēju, mērķa lietotāju, objekta veidu un ID, kategoriju un aprakstu. Ziņojumam tiek piešķirts iesniegšanas datums un statuss 0 (jauns). Ziņojums kļūst pieejams virslietotājiem un administratoriem.
    + Sistēma parāda apstiprinājuma paziņojumu SMSG_28.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_28; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_16, EMSG_27]
) <FT_34>

#function-table(
  "Apskatīt ziņojumus",
  "MD_02",
  [Virslietotājs un administrators var apskatīt iesniegto ziņojumu (sūdzību) sarakstu un to detaļas.],
  [
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski) un autorizācijas sesija \
    Ziņojuma statuss - izvēle no saraksta (jauns, izskatīšanā, izskatīts) - neobligāts lauks \
    Ziņojuma kategorija / iemesls - izvēle no saraksta (kā funkcijā MD_01) - neobligāts lauks \
    Sākuma un beigu datums laika filtram - datums - neobligāti lauki
  ],
  [
    + Virslietotājs vai administrators atver moderācijas sadaļu.
    + Sistēma pārbauda lietotāja piekļuves tiesības (MOD vai ADM lomu). Ja tiesības nav pietiekamas, piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Sistēma nolasa saņemto ziņojumu sarakstu no tabulas moderacijas_zinojums, ņemot vērā norādītos statusa, kategorijas un datuma filtrus.
    + Sistēma attēlo ziņojumu sarakstu ar iespēju atlasīt konkrētus gadījumus izskatīšanai.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Saņemto ziņojumu saraksts un ziņojumu detalizētā informācija. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26]
) <FT_35>

#function-table(
  "Apskatīt visu publicēto saturu",
  "MD_03",
  [Virslietotājs un administrators var pārraudzīt un apskatīt visu platformā publicēto saturu.],
  [
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski) un autorizācijas sesija \
    Satura veids - izvēle no saraksta (ieraksts, tikšanās, ceļojuma grupa) - neobligāts lauks \
    Lietotāja identifikators vai vārds - teksts (lietotājvārds līdz 40 rakstzīmēm vai lietotāja ID kā vesels skaitlis) - neobligāts lauks \
    Publicēšanas sākuma un beigu datums - datums - neobligāti lauki
  ],
  [
    + Virslietotājs vai administrators pieprasa publicētā satura pārraudzības skatu.
    + Sistēma pārbauda lietotāja piekļuves tiesības (MOD vai ADM lomu). Ja tiesības nav pietiekamas, piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Sistēma nolasa no datubāzes publicētos ierakstus, pasākumus un grupas (arī arhivētās), ņemot vērā izvēlētos satura veida, lietotāja un datuma filtrus.
    + Sistēma attēlo satura sarakstu (ierakstus kopā ar to mediju failiem) ar pieejamiem moderācijas rīkiem un darbībām pie katra ieraksta.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Publicētā satura saraksts atbilstoši izvēlētajiem filtrēšanas kritērijiem. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26]
) <FT_36>

#function-table(
  "Dzēst lietotāja saturu",
  "MD_04",
  [Virslietotājs un administrators var dzēst noteikumus pārkāpjošu lietotāja saturu.],
  [
    Dzēšamā satura ID - vesels skaitlis (tiek iegūts automātiski izvēloties saturu) \
    Pārkāptā noteikuma numurs - izvēle no saraksta (kodi 1-6, tie paši kā ziņojumu kategorijām) - obligāts lauks \
    Dzēšanas iemesls / paskaidrojums - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Saistītā ziņojuma ID - vesels skaitlis - neobligāts lauks (aizpildās automātiski, ja darbība uzsākta no ziņojuma; tukšs, ja darbība veikta bez ziņojuma) \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators izvēlas konkrētu saturu un atver satura dzēšanas formu.
    + Sistēma pārbauda lietotāja piekļuves tiesības (MOD vai ADM lomu). Ja tiesības nav pietiekamas, piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Izpildītājs norāda pārkāptā noteikuma numuru, pēc nepieciešamības pievieno paskaidrojumu un apstiprina dzēšanu. Ja pārkāptā noteikuma numurs nav norādīts, tiek izvadīts EMSG_04. Ja paskaidrojums pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma dzēš izvēlēto saturu no datubāzes. Ja izvēlētais saturs ir ceļojuma grupa, sistēma to arhivē, iestatot arhivēšanas pazīmi uz TRUE. Sistēma reģistrē veikto darbību tabulā auditacijas_zurnals, saglabājot izpildītāja identifikatoru, darbības veidu, satura veidu un identifikatoru, satura autoru kā mērķa lietotāju, pārkāptā noteikuma numuru, paskaidrojumu un darbības veikšanas datumu un laiku.
    + Sistēma izsauc CH_04 ar paziņojumu SMSG_22, lai informētu satura autoru par veikto moderācijas darbību.
    + Sistēma parāda izpildītājam apstiprinājuma paziņojumu SMSG_29.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_22, SMSG_29; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_26, EMSG_27]
) <FT_37>

#function-table(
  "Izdot brīdinājumu",
  "MD_05",
  [Virslietotājs un administrators var izdot oficiālu brīdinājumu lietotājam par noteikumu pārkāpumu.],
  [
    Mērķa lietotāja ID - vesels skaitlis (tiek iegūts automātiski) \
    Pārkāptā noteikuma numurs - izvēle no saraksta (kodi 1-6, tie paši kā ziņojumu kategorijām) - obligāts lauks \
    Brīdinājuma paskaidrojums - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Saistītā ziņojuma ID - vesels skaitlis - neobligāts lauks (aizpildās automātiski, ja darbība uzsākta no ziņojuma; tukšs, ja darbība veikta bez ziņojuma) \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators izvēlas lietotāja profilu un pieprasa brīdinājuma izdošanu.
    + Sistēma pārbauda izpildītāja piekļuves tiesības un mērķa lietotāja lomu. Brīdinājumu var izdot MOD vai ADM lietotājs parastajam vai verificētajam reģistrētajam lietotājam. Ja tiesības nav pietiekamas, tiek izvadīts EMSG_26.
    + Izpildītājs izvēlas pārkāptā noteikuma numuru, pēc nepieciešamības norāda iemeslu un apstiprina brīdinājuma sūtīšanu. Ja pārkāptā noteikuma numurs nav norādīts, tiek izvadīts EMSG_04. Ja paskaidrojums pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma reģistrē brīdinājumu tabulā auditacijas_zurnals, saglabājot izpildītāja identifikatoru, mērķa lietotāja identifikatoru, pārkāptā noteikuma numuru, paskaidrojumu un brīdinājuma izdošanas datumu un laiku.
    + Sistēma izsauc CH_04 ar brīdinājuma paziņojumu SMSG_21.
    + Sistēma parāda izpildītājam apstiprinājumu SMSG_30.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_21, SMSG_30; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_26, EMSG_27]
) <FT_38>

#function-table(
  "Bloķēt lietotāju",
  "MD_06",
  [Virslietotājs un administrators var pilnībā bloķēt pārkāpēja piekļuvi platformai.],
  [
    Bloķējamā lietotāja ID - vesels skaitlis (tiek iegūts automātiski) \
    Pārkāptā noteikuma numurs - izvēle no saraksta (kodi 1-6, tie paši kā ziņojumu kategorijām) - obligāts lauks \
    Bloķēšanas iemesls - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Saistītā ziņojuma ID - vesels skaitlis - neobligāts lauks (aizpildās automātiski, ja darbība uzsākta no ziņojuma; tukšs, ja darbība veikta bez ziņojuma) \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators izvēlas lietotāja profilu un pieprasa tā bloķēšanu.
    + Sistēma pārbauda izpildītāja piekļuves tiesības un mērķa lietotāja lomu. MOD vai ADM lietotājs var bloķēt parastā vai verificētā reģistrētā lietotāja kontu. Ja tiesības nav pietiekamas, tiek izvadīts EMSG_26.
    + Izpildītājs izvēlas pārkāptā noteikuma numuru, pēc nepieciešamības norāda bloķēšanas iemeslu un apstiprina darbību. Ja pārkāptā noteikuma numurs nav norādīts, tiek izvadīts EMSG_04. Ja iemesls pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma atjaunina lietotāja konta statusu datubāzē uz 0 (bloķēts), pārtrauc visas lietotāja aktīvās autorizācijas sesijas un laukam push_zetons piešķir NULL vērtību. Bloķējums ir spēkā, līdz virslietotājs vai administrators atjauno piekļuvi (MD_09). Sistēma reģistrē bloķēšanas darbību tabulā auditacijas_zurnals.
    + Sistēma parāda izpildītājam paziņojumu SMSG_31.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_31; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_26, EMSG_27]
) <FT_39>

#function-table(
  "Uz laiku deaktivizēt kontu",
  "MD_07",
  [Virslietotājs un administrators var uz noteiktu laika periodu apturēt lietotāja konta darbību.],
  [
    Mērķa lietotāja ID - vesels skaitlis (tiek iegūts automātiski) \
    Deaktivizācijas ilgums dienās - vesels skaitlis (pozitīvs) - obligāts lauks \
    Pārkāptā noteikuma numurs - izvēle no saraksta (kodi 1-6, tie paši kā ziņojumu kategorijām) - obligāts lauks \
    Deaktivizācijas iemesls - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Saistītā ziņojuma ID - vesels skaitlis - neobligāts lauks (aizpildās automātiski, ja darbība uzsākta no ziņojuma; tukšs, ja darbība veikta bez ziņojuma) \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators norāda lietotāju un izvēlas konta temporāru deaktivizēšanu.
    + Sistēma pārbauda izpildītāja piekļuves tiesības un mērķa lietotāja lomu. MOD vai ADM lietotājs var uz laiku deaktivizēt parastā vai verificētā reģistrētā lietotāja kontu. Ja tiesības nav pietiekamas, tiek izvadīts EMSG_26.
    + Sistēma pārbauda konta statusu. Ja konts ir bloķēts, deaktivizēšana netiek veikta un tiek izvadīts EMSG_31, lai bloķējumu nevarētu aizstāt ar ierobežojumu uz laiku.
    + Izpildītājs izvēlas pārkāptā noteikuma numuru, norāda deaktivizācijas ilgumu dienās, pēc nepieciešamības pievieno paskaidrojumu un apstiprina darbību. Ja kāds no obligātajiem laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja iemesls pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27. Ja deaktivizācijas ilgums nav pozitīvs vesels skaitlis, tiek izvadīts EMSG_32.
    + Sistēma iestata lietotāja konta statusu uz 2 (deaktivizēts) un aprēķina deaktivizācijas beigu datumu, pieskaitot pašreizējam datumam un laikam norādīto dienu skaitu. Iegūtais datums tiek saglabāts laukā deaktivizets_lidz. Sistēma reģistrē darbību tabulā auditacijas_zurnals.
    + Sistēma pārtrauc lietotāja aktīvās sesijas, laukam push_zetons piešķir NULL vērtību un parāda izpildītājam paziņojumu SMSG_32.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_32; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_26, EMSG_27, EMSG_31, EMSG_32]
) <FT_40>

#function-table(
  "Rediģēt lietotāja profilu",
  "MD_08",
  [Virslietotājs un administrators var labot vai dzēst neatbilstošu profila informāciju (piemēram, nepienācīgu vārdu, aprakstu vai attēlu).],
  [
    Mērķa lietotāja ID - vesels skaitlis (tiek iegūts automātiski) \
    Labojamie profila lauki (piem., vārds un uzvārds - teksts līdz 100 rakstzīmēm katrs, apraksts - teksts līdz 500 rakstzīmēm, attēls - fails) - neobligāti lauki \
    Pārkāptā noteikuma numurs - izvēle no saraksta (kodi 1-6, tie paši kā ziņojumu kategorijām) - neobligāts lauks \
    Rediģēšanas iemesls / paskaidrojums - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Saistītā ziņojuma ID - vesels skaitlis - neobligāts lauks (aizpildās automātiski, ja darbība uzsākta no ziņojuma; tukšs, ja darbība veikta bez ziņojuma) \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators atver lietotāja profila rediģēšanas formu moderācijas rīkos.
    + Sistēma pārbauda izpildītāja piekļuves tiesības un mērķa lietotāja lomu. MOD vai ADM lietotājs var rediģēt parastā vai verificētā reģistrētā lietotāja profila publisko informāciju. Ja tiesības nav pietiekamas, tiek izvadīts EMSG_26.
    + Izpildītājs veic nepieciešamās izmaiņas profila laukos, norāda iemeslu (un pēc nepieciešamības pārkāptā noteikuma numuru) un apstiprina saglabāšanu.
    + Sistēma pārbauda ievadītos datus. Ja kāds teksta lauks pārsniedz norādīto garumu, tiek izvadīts EMSG_27. Pēc tam sistēma atjaunina atbilstošos profila laukus datubāzē un reģistrē veikto darbību tabulā auditacijas_zurnals. Pēc veiksmīgas saglabāšanas izpildītājam tiek parādīts SMSG_02.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_02; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26, EMSG_27]
) <FT_41>

#function-table(
  "Atjaunot konta piekļuvi",
  "MD_09",
  [Virslietotājs un administrators var atjaunot piekļuvi bloķētam vai deaktivizētam kontam.],
  [
    Mērķa konta ID - vesels skaitlis (tiek iegūts automātiski, izvēloties kontu) \
    Atjaunošanas iemesls - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators izvēlas lietotāja profilu vai kontu virslietotāju sarakstā un pieprasa piekļuves atjaunošanu.
    + Sistēma pārbauda izpildītāja piekļuves tiesības un mērķa konta lomu. Virslietotājs (MOD) var atjaunot tikai parastā vai verificētā reģistrētā lietotāja kontu. Administrators (ADM) var atjaunot parastā vai verificētā reģistrētā lietotāja, kā arī virslietotāja kontu. Savu kontu atjaunot nevar. Ja tiesības nav pietiekamas, darbība netiek veikta un tiek izvadīts EMSG_26.
    + Sistēma pārbauda, vai konts ir bloķēts vai deaktivizēts. Ja konts jau ir aktīvs, tiek izvadīts EMSG_29.
    + Izpildītājs pēc nepieciešamības norāda atjaunošanas iemeslu un apstiprina darbību. Ja iemesls pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma iestata konta statusu uz 1 (aktīvs) un laukam deaktivizets_lidz piešķir NULL vērtību. Konta loma un virslietotāja aktīvais periods netiek mainīti. Sistēma reģistrē darbību tabulā auditacijas_zurnals.
    + Sistēma parāda izpildītājam paziņojumu SMSG_38.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_38; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26, EMSG_27, EMSG_29]
) <FT_47>

#function-table(
  "Izskatīt ziņojumu",
  "MD_10",
  [Virslietotājs un administrators var izskatīt iesniegto ziņojumu, mainīt tā statusu un pierakstīt lēmumu.],
  [
    Ziņojuma ID - vesels skaitlis (tiek iegūts automātiski, izvēloties ziņojumu) \
    Jaunais statuss - izvēle no saraksta (izskatīšanā, izskatīts) - obligāts lauks \
    Lēmums - teksts (līdz 500 rakstzīmēm) - obligāts lauks, ja statuss ir "izskatīts" \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Virslietotājs vai administrators ziņojumu sarakstā (MD_02) izvēlas ziņojumu.
    + Sistēma pārbauda izpildītāja piekļuves tiesības (MOD vai ADM lomu). Izpildītājs nevar izskatīt ziņojumu, kurā tas pats ir iesniedzējs vai mērķa lietotājs. Ja tiesības nav pietiekamas, tiek izvadīts EMSG_26.
    + Ja ziņojuma statuss jau ir 2 (izskatīts), tiek izvadīts EMSG_30.
    + Izpildītājs norāda jauno statusu un, ja ziņojums ir izskatīts, lēmumu. Ja obligātie lauki nav aizpildīti, tiek izvadīts EMSG_04. Ja lēmums pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27. Ja ziņojumā konstatēts noteikumu pārkāpums, izpildītājs no ziņojuma uzsāk satura dzēšanu (MD_04), brīdinājumu (MD_05), bloķēšanu (MD_06), deaktivizēšanu (MD_07) vai profila rediģēšanu (MD_08), un ziņojuma ID darbības formā tiek aizpildīts automātiski. Ja pārkāpuma nav, izpildītājs ziņojumu atzīmē kā izskatītu un lēmumā norāda, ka pārkāpums nav konstatēts.
    + Sistēma tabulā moderacijas_zinojums saglabā statusu un izskatītāju, bet izskatītam ziņojumam arī izskatīšanas datumu un lēmumu.
    + Sistēma parāda paziņojumu SMSG_39.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_39; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_26, EMSG_27, EMSG_30]
) <FT_48>

=== Administrēšanas modulis
//DPD2 šim modulim
#figure( image("assets/AdministresanasDPD2.png", width: 110%), caption: [2.līmeņa DPD administrēšanas modulim], ) <dpd2-administresana>

#function-table(
  "Izveidot virslietotāja kontu",
  "AM_01",
  [Administrators var izveidot jaunu virslietotāja (MOD) kontu sistēmā.],
  [
    Lietotājvārds - teksts (līdz 40 rakstzīmēm) - obligāts lauks \
    E-pasta adrese - teksts (līdz 140 rakstzīmēm, unikāls) - obligāts lauks \
    Sākotnējā parole - teksts (vismaz 12 rakstzīmes, ar lielo burtu, mazo burtu, ciparu un simbolu) - obligāts lauks \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Administrators atver virslietotāja konta izveides logu.
    + Sistēma pārbauda izpildītāja lomu. Ja lietotājs nav administrators (ADM), piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Administrators aizpilda nepieciešamos laukus un apstiprina izveidi.
    + Sistēma pārbauda, vai visi obligātie lauki ir aizpildīti. Ja kāds no obligātajiem laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja e-pasta adrese neatbilst e-pasta formātam, tiek izvadīts EMSG_32. Sistēma pārbauda e-pasta adreses un lietotājvārda unikālumu. Ja e-pasta adrese jau tiek izmantota, tiek izvadīts EMSG_05, bet, ja lietotājvārds jau tiek izmantots, tiek izvadīts EMSG_23. Ja sākotnējā parole neatbilst drošības prasībām, tiek izvadīts EMSG_06. Ja lietotājvārds pārsniedz 40 vai e-pasta adrese 140 rakstzīmes, tiek izvadīts EMSG_27.
    + Ja ievadītie dati ir korekti, sistēma izveido jaunu virslietotāja kontu datubāzē. Sistēma automātiski ģenerē lietotāja ID, piešķir reģistrācijas datumu, iestata lomu uz 2 (virslietotājs), konta statusu uz 1 (aktīvs), autentifikācijas veidu uz 0 (e-pasts un parole) un verifikācijas statusu uz 0 (nav verificēts). Lauks piekrisana_gdpr tiek iestatīts uz FALSE, jo virslietotājs kontu nereģistrē pats un piekrišana tam netiek prasīta; privātuma iestatījumiem tiek piešķirtas noklusējuma vērtības. Parole tiek saglabāta jaucējvērtības veidā, izmantojot Argon2id algoritmu. Sistēma reģistrē konta izveidi tabulā auditacijas_zurnals.
    + Sistēma attēlo paziņojumu SMSG_33.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_33; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_05, EMSG_06, EMSG_23, EMSG_26, EMSG_27, EMSG_32]
) <FT_42>

#function-table(
  "Norādīt virslietotāja konta aktivizācijas un deaktivizācijas laikus",
  "AM_02",
  [Administrators var iestatīt konkrētu laika periodu, kurā virslietotāja konts ir aktīvs.],
  [
    Virslietotāja konta ID - vesels skaitlis (tiek iegūts automātiski, izvēloties kontu) \
    Aktivizācijas datums un laiks - datums un laiks - obligāts lauks \
    Deaktivizācijas datums un laiks - datums un laiks (vēlāks par aktivizācijas laiku) - obligāts lauks \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Administrators izvēlas virslietotāja kontu un atver laika iestatījumu formu.
    + Sistēma pārbauda izpildītāja lomu. Ja lietotājs nav administrators (ADM), piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Administrators norāda aktivizācijas un deaktivizācijas datumus un laikus.
    + Sistēma pārbauda, vai aktivizācijas un deaktivizācijas datumi un laiki ir norādīti. Ja kāds no obligātajiem laukiem nav aizpildīts, tiek izvadīts EMSG_04. Ja deaktivizācijas datums un laiks nav vēlāks par aktivizācijas datumu un laiku, tiek izvadīts EMSG_25.
    + Ja ievadītie dati ir korekti, sistēma saglabā virslietotāja konta aktivizācijas un deaktivizācijas datumus un laikus datubāzes laukos aktivs_no un aktivs_lidz. Sistēma reģistrē veikto darbību tabulā auditacijas_zurnals.
    + Sistēma attēlo paziņojumu SMSG_34.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_34; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_04, EMSG_25, EMSG_26]
) <FT_43>

#function-table(
  "Apskatīt virslietotāju jaunākās darbības",
  "AM_03",
  [Administrators var pārskatīt virslietotāju veikto darbību auditācijas žurnālu.],
  [
    Virslietotāja konta ID - vesels skaitlis - neobligāts lauks \
    Darbības veids - izvēle no saraksta (satura dzēšana, brīdinājums, bloķēšana, deaktivizēšana, piekļuves atjaunošana, profila rediģēšana, virslietotāja izveide, aktīvā perioda iestatīšana, virslietotāja deaktivizēšana, virslietotāja dzēšana) - neobligāts lauks \
    Sākuma un beigu datums - datums - neobligāti lauki \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Administrators pieprasa virslietotāju darbību žurnāla skatu.
    + Sistēma pārbauda izpildītāja lomu. Ja lietotājs nav administrators (ADM), piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Sistēma nolasa virslietotāju veikto darbību ierakstus no tabulas auditacijas_zurnals, ņemot vērā norādītos filtrēšanas kritērijus.
    + Sistēma attēlo virslietotāju veikto darbību sarakstu ar laika zīmogiem un detaļām, tostarp saistītā ziņojuma ID, ja darbība veikta pēc ziņojuma.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Virslietotāju veikto darbību saraksts, kas satur darbības veidu, izpildītāju, darbības objektu, datumu un laiku. Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26]
) <FT_44>

#function-table(
  "Ātri deaktivizēt virslietotāja kontu",
  "AM_04",
  [Administrators var nekavējoties apturēt virslietotāja konta darbību un piekļuves tiesības.],
  [
    Virslietotāja konta ID - vesels skaitlis (tiek iegūts automātiski, izvēloties kontu) \
    Deaktivizācijas iemesls - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Administrators atver virslietotāju sarakstu un pieprasa konkrēta konta tūlītēju deaktivizēšanu.
    + Sistēma pārbauda izpildītāja lomu. Ja lietotājs nav administrators (ADM), piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Sistēma pārbauda iemesla garumu. Ja tas pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma maina izvēlētā virslietotāja konta statusu uz 2 (deaktivizēts), laukam deaktivizets_lidz piešķir NULL vērtību (bez beigu termiņa), pārtrauc visas virslietotāja aktīvās autorizācijas sesijas un laukam push_zetons piešķir NULL vērtību. Konts paliek deaktivizēts, līdz administrators atjauno piekļuvi (MD_09). Sistēma reģistrē darbību tabulā auditacijas_zurnals.
    + Sistēma attēlo paziņojumu SMSG_35.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_35; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26, EMSG_27]
) <FT_45>

#function-table(
  "Dzēst virslietotāja kontu",
  "AM_05",
  [Administrators var pilnībā dzēst virslietotāja kontu no sistēmas.],
  [
    Virslietotāja konta ID - vesels skaitlis (tiek iegūts automātiski, izvēloties kontu) \
    Dzēšanas iemesls / paskaidrojums - teksts (līdz 500 rakstzīmēm) - neobligāts lauks \
    Dzēšanas apstiprinājuma izvēle - loģiskā vērtība (Jā/Nē) - obligāts lauks \
    Izpildītāja loma - vesels skaitlis (tiek iegūta automātiski)
  ],
  [
    + Administrators pieprasa virslietotāja konta dzēšanu.
    + Sistēma pārbauda izpildītāja lomu. Ja lietotājs nav administrators (ADM), piekļuve tiek liegta un tiek izvadīts EMSG_26.
    + Administrators pēc nepieciešamības norāda virslietotāja konta dzēšanas iemeslu. Ja iemesls pārsniedz 500 rakstzīmes, tiek izvadīts EMSG_27.
    + Sistēma izvada apstiprinājuma paziņojumu SMSG_36 un pieprasa administratoram apstiprināt konta dzēšanu. Ja administrators dzēšanu neapstiprina, darbība tiek atcelta.
    + Ja administrators apstiprina dzēšanu, sistēma reģistrē dzēšanas darbību un tās iemeslu tabulā auditacijas_zurnals, pārtrauc virslietotāja aktīvās autorizācijas sesijas un dzēš virslietotāja konta ierakstu no datubāzes. Auditācijas žurnāla ieraksti tiek saglabāti arī pēc virslietotāja konta dzēšanas, bet anonimizēti tāpat kā funkcijā LM_04.
    + Sistēma attēlo paziņojumu SMSG_37.
    + Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.
    + Ja autorizācijas sesija ir beigusies, tiek izvadīts paziņojums EMSG_03.
  ],
  [Paziņojumi: SMSG_36, SMSG_37; Kļūdas: EMSG_01, EMSG_02, EMSG_03, EMSG_26, EMSG_27]
) <FT_46>

== Nefunkcionālās prasības

=== Veiktspējas prasības

- Sistēmai jānodrošina vismaz 200 vienlaicīgi aktīvu lietotāju darbība, saglabājot turpmāk norādītos pieprasījumu izpildes laika ierobežojumus.
- Vismaz 95% no lietotāju autentificēšanas, profilu atvēršanas un sociālās plūsmas ielādes pieprasījumiem jāizpildās ne ilgāk kā 3 sekundēs.
- Vismaz 95% no lietotāju meklēšanas un MBTI saderības aprēķināšanas pieprasījumiem jāizpildās ne ilgāk kā 5 sekundēs.
- Vismaz 95% no nosūtītajām čata ziņām jāparādās saņēmēja atvērtajā sarakstē 3 sekunžu laikā, ja abiem lietotājiem ir aktīvs interneta savienojums un lietotne ir atvērta.
- Vismaz 95% no interaktīvajā kartē attēlojamo lietotāju datu pieprasījumiem jāizpildās ne ilgāk kā 5 sekundēs, izmantojot lietotāja izvēlēto meklēšanas rādiusu un filtrus.
- Vismaz 95% no sistēmas ģenerētajiem push paziņojumiem jānodod Firebase Cloud Messaging pakalpojumam 10 sekunžu laikā pēc notikuma reģistrēšanas, ja paziņojuma nosūtīšanu atļauj lietotāja paziņojumu un privātuma iestatījumi.

=== Izmantojamība

- Lietotnei jānodrošina darbība Android 12 un iOS 15 vai jaunākās operētājsistēmu versijās.
- Lietotāja saskarnei jānodrošina korekta elementu attēlošana Android un iOS viedtālruņos ar ekrāna loģisko platumu no 320 līdz 480 dp (Android) vai pt (iOS), nepieļaujot teksta, pogu un citu saskarnes elementu pārklāšanos vai pazušanu ārpus ekrāna.
- Visām lietotnes funkcijām jābūt pieejamām portreta orientācijā (vertikālā ekrāna novietojumā), bez nepieciešamības pagriezt ierīci horizontāli.
- Lietotnei jābūt pieejamai latviešu, angļu, krievu un spāņu valodā. Visās četrās valodās jābūt pieejamām sistēmas izvēlnēm, pogām, kļūdu paziņojumiem un sistēmas ģenerētajiem paziņojumiem.
- Lietotāja saskarnei jābūt veidotai tā, lai lietojamības testēšanā vismaz 8 no 10 jauniem lietotājiem, izmantojot verificētus testa kontus, bez papildu palīdzības 3 minūšu laikā izdotos atrast cita lietotāja profilu un nosūtīt viņam privātu ziņu.
- Lietotājam jāspēj piekļūt savam profilam, privātajām ziņām un lietotāju meklēšanai ne vairāk kā 3 darbībās no lietotnes galvenā ekrāna.
- Pirms lietotāja konta vai publicētā satura neatgriezeniskas dzēšanas sistēmai jāattēlo apstiprinājuma logs ar iespējām „Dzēst” un „Atcelt”. Dzēšana drīkst notikt tikai pēc lietotāja apstiprinājuma.
- Interneta savienojuma trūkuma, servera kļūdas, beigušās lietotāja sesijas vai nepietiekamu piekļuves tiesību gadījumā sistēmai jāattēlo attiecīgais kļūdas paziņojums no sistēmas paziņojumu saraksta (EMSG_01, EMSG_02, EMSG_03, EMSG_16 vai EMSG_26). Paziņojumā jānorāda kļūdas veids un lietotājam nepieciešamā turpmākā darbība.
- Teksta un fona krāsu kontrastam jābūt vismaz 4,5:1. Lietotnei jāatbalsta arī operētājsistēmas teksta izmēra palielināšana līdz 200%, saglabājot piekļuvi visām saskarnes funkcijām.

=== Drošības prasības

- Sistēmai jāpārbauda lietotāja autentifikācija un piekļuves tiesības katrā pieprasījumā aizsargātajām funkcijām. Neautentificētiem lietotājiem jāatgriež HTTP 401 statusa kods, bet autentificētiem lietotājiem bez nepieciešamajām tiesībām — HTTP 403 statusa kods.
- Lietotāju paroles jāglabā drošu jaucējvērtību veidā, izmantojot Argon2id algoritmu. Paroles nedrīkst glabāt atklātā tekstā.
- Visai datu pārsūtīšanai starp lietotni un serveri jāizmanto šifrēts HTTPS savienojums ar TLS 1.2 vai jaunāku versiju.
- SQL datubāzes pieprasījumos, kuros tiek izmantoti lietotāja ievadītie dati, jāizmanto parametrizēti vaicājumi. Lietotāja ievadītos datus nedrīkst tieši pievienot SQL vaicājuma tekstam.
- Lietotāju identitātes pārbaude jāveic, izmantojot Sumsub pakalpojumu. Sistēmas datubāzē nedrīkst pastāvīgi glabāt personu apliecinošu dokumentu attēlus.
- Lietotāja precīzu atrašanās vietu drīkst iegūt tikai pēc ierīces atrašanās vietas piekļuves atļaujas saņemšanas. Interaktīvajā kartē drīkst attēlot tikai tos lietotājus, kuru privātuma iestatījumi atļauj atrašanās vietas rādīšanu citiem lietotājiem.
- Privāto sarunu saturam jābūt pieejamam tikai attiecīgās sarunas dalībniekiem. Nepubliskajiem profila datiem jābūt pieejamiem tikai lietotājiem, kuriem ir atbilstošas piekļuves tiesības.
- Personas datu apstrādei jāatbilst GDPR prasībām @GDPR. Lietotājam jānodrošina iespēja pieprasīt savu personas datu dzēšanu, un atbilde uz pieprasījumu jāsniedz ne vēlāk kā viena mēneša laikā, ievērojot normatīvajos aktos paredzētos izņēmumus.
- Sistēmai jāreģistrē visas virslietotāju un administratoru veiktās lietotāju bloķēšanas, satura dzēšanas, kontu deaktivizēšanas un piekļuves atjaunošanas darbības. Katrā ierakstā jāsaglabā darbības veids, datums, laiks, darbības veicēja identifikators un attiecīgā lietotāja vai satura identifikators. Ja darbība veikta pēc ziņojuma, jāsaglabā arī ziņojuma identifikators.
- Dzēšot kontu, moderācijas ziņojumi un auditācijas žurnāla ieraksti jāsaglabā anonimizēti. Pārbaude: pēc testa konta dzēšanas neviens no šiem ierakstiem nesatur saiti uz kontu, tā profila ID vai brīvā teksta laukus, kas attiecas uz šo kontu.

=== Pieejamības prasības

- Sistēmas pieejamībai jābūt vismaz 99,5% no kalendārā mēneša laika, ieskaitot plānotās apkopes. Pieejamība jāmēra pēc sistēmas pamatfunkciju darbības, piemēram, lietotāju autentificēšanas, profilu atvēršanas un čata ziņu apstrādes. Ārējo pakalpojumu darbības traucējumi šajā rādītājā netiek iekļauti.
- Interneta savienojuma neesamības gadījumā lietotnei ne vēlāk kā 10 sekunžu laikā pēc neveiksmīga savienojuma mēģinājuma jāattēlo kļūdas paziņojums EMSG_01.
- Ja lietotnes serveris nav sasniedzams, sistēmai jāattēlo kļūdas paziņojums EMSG_02 un pēc savienojuma atjaunošanas jānodrošina iespēja atkārtot neizdevušos pieprasījumu.
- Ja Google Maps pakalpojums nav pieejams, lietotājiem joprojām jāspēj atvērt profilus, izmantot lietotāju meklēšanu un nosūtīt čata ziņas. Ja Firebase Cloud Messaging pakalpojums nav pieejams, čata ziņu nosūtīšanai un saglabāšanai jāturpina darboties bez push paziņojumu piegādes.
- Interneta savienojuma pārtraukuma gadījumā serverī jau saglabātās čata ziņas un lietotāju dati nedrīkst pazust. Pēc savienojuma atjaunošanas lietotnei atkārtoti jāielādē aktuālie dati no servera.

=== Uzturēšanas prasības

- Sistēmai jābūt sadalītai atsevišķos moduļos atbilstoši tās funkcionālajam sadalījumam: informācijas, lietotāju, saderības, sociālās plūsmas, ziņojumapmaiņas, interaktīvās kartes, notikumu, moderācijas un administrēšanas modulī. Katram modulim jābūt dokumentētiem ievaddatiem, izvaddatiem un saskarnēm saziņai ar pārējiem moduļiem.
- Sistēmai automātiski jāveido datubāzes un lietotāju augšupielādēto failu rezerves kopijas vismaz reizi 24 stundās. Rezerves kopijas jāglabā šifrētā veidā atsevišķā krātuvē vismaz 30 dienas.
- Sistēmas bojājuma gadījumā jānodrošina datu atjaunošana ar ne vairāk kā 24 stundu datu zudumu un pamatfunkciju — autentifikācijas, profilu atvēršanas, sociālās plūsmas un ziņojumapmaiņas — darbības atjaunošana ne ilgāk kā 8 stundās pēc bojājuma konstatēšanas, ja pieejama rezerves infrastruktūra.
- Pirms katra sistēmas atjauninājuma ieviešanas tas jāpārbauda atsevišķā testēšanas vidē. Atjauninājumu drīkst ieviest tikai tad, ja sekmīgi izpildīti autentifikācijas, profilu atvēršanas, lietotāju meklēšanas un čata ziņu nosūtīšanas funkciju testi.
- Visas sistēmas pirmkoda izmaiņas jāglabā Git versiju kontroles sistēmā. Katrai pirmkoda izmaiņai jābūt atsevišķam versiju kontroles ierakstam ar izmaiņu aprakstu.
- Sistēmai automātiski jāreģistrē servera kļūdas un ārējo pakalpojumu darbības traucējumi. Katrā kļūdas ierakstā jāsaglabā notikuma datums, laiks, skartais sistēmas modulis un kļūdas identifikators.
- Google Maps, Firebase Cloud Messaging, Google/Apple Sign-In un Sumsub integrācijām jābūt realizētām atsevišķos integrāciju moduļos. Viena ārējā pakalpojuma API atjaunināšanas gadījumā nedrīkst būt nepieciešams mainīt pārējo integrāciju moduļu pirmkodu.


= Programmatūras projektējuma apraksts

== Datubāzes projektējums
Datubāzes projektējums ir veidots pēc 2.1. nodaļā aprakstītā konceptuālā datu modeļa un paredzēts relāciju datubāzei (piemēram, PostgreSQL). Visas konceptuālā modeļa entitātes un attiecības ir saglabātas; datubāzē ir 23 tabulas: 15 tabulas atbilst entitātēm un 8 starptabulas atbilst m:n attiecībām.

=== Datubāzes loģiskais modelis
Loģiskajā modelī katra entitāte ir kļuvusi par tabulu ar primāro atslēgu (PK), bet attiecības 1:n ir realizētas ar ārējām atslēgām (FK) bērna tabulā. Visas m:n attiecības ir aizstātas ar starptabulām: lietotajs_interese („norāda”), lietotajs_valoda („runā”), ieraksta_patik („atzīmē patīk”), kopigosana („kopīgo”), seko („seko”), blokesana („bloķē čatā”), tiksanas_dalibnieks („piedalās”) un grupas_dalibnieks („pievienojas”). Visiem nosaukumiem lietoti latīņu burti bez diakritiskajām zīmēm.

#figure(
  image("assets/db_logical.png", width: 100%),
  caption: [Datubāzes loģiskais modelis],
) <fig-db-logical>

@fig-db-logical parāda tabulas ar kolonnām un atslēgu apzīmējumiem (PK - primārā atslēga, FK - ārējā atslēga; primārās atslēgas kolonnas ir pasvītrotas). Katra līnija savieno ārējās atslēgas kolonnu (FK) ar tās tabulas primārās atslēgas kolonnu (PK), uz kuru tā atsaucas; simbols „vārna” pie FK apzīmē „daudzi”, dubultā svītra pie PK - „viens”. Divas līnijas starp vienām un tām pašām tabulām nozīmē divas ārējās atslēgas (piemēram, saderības vērtētājs un vērtētais lietotājs).

=== Datubāzes fiziskais modelis
Fiziskajā modelī katrai kolonnai ir piešķirts datu tips. Primārās atslēgas ir veseli skaitļi (INTEGER), kuru vērtības datubāze ģenerē automātiski. Datumi un laiki glabājas kā TIMESTAMP vai DATE, atzīmes (loma, statuss, redzamība u.c.) - kā SMALLINT ar kodu atšifrējumu tabulu aprakstos (3.1.3).

#figure(
  image("assets/db_physical.png", width: 100%),
  caption: [Datubāzes fiziskais modelis],
) <fig-db-physical>

@fig-db-physical parāda tās pašas tabulas, papildinot kolonnas ar datu tipiem. Atzīme NULL pie tipa norāda, ka kolonna pieļauj tukšu vērtību; kolonnām bez šīs atzīmes ir ierobežojums NOT NULL.

=== Datubāzes tabulu apraksti
Katras tabulas aprakstā (@dbt-lietotajs un turpmākajās tabulās) ir norādīts kolonnas nosaukums, datu tips (kopā ar uzskaitāmo vērtību atšifrējumu), apraksts, vai kolonna pieļauj NULL, un atslēgas veids (PK, FK vai PK, FK). Pirms katras tabulas norādīts, kuras funkcijas no 2.2.1 tabulas veic datu izveidi (C), nolasīšanu (R), labošanu (U) un dzēšanu (D); „nav paredzēts” nozīmē, ka šajā dokumentā nav funkcijas, kas veic attiecīgo darbību. Sarakstos nav iekļauta izpildītāja sesijas un piekļuves tiesību pārbaude, ko veic visas aizsargātās funkcijas. Dzēšanas (D) sarakstos norādītas funkcijas, kas dzēš tabulas ierakstus; kaskādes dzēšanu, dzēšot atsauces ierakstu, apraksta kolonnu ON DELETE nosacījumi. Ja tabulas ārējā atslēga atsaucas uz citu tabulu, aprakstā norādīts, kas notiek, dzēšot atsauces ierakstu (ON DELETE CASCADE, RESTRICT vai SET NULL).

#for t in db1 { db-table(t) }



// = Programmas projektējuma apraksts
// == Datu bāzes projektējums
// Teksts abcabc
== Daļējs funkciju projektējums
Šajā nodaļā detalizētāk aprakstītas sistēmas svarīgākās funkcijas un objektu uzvedība: funkcija LM_08 "Verificēt kontu", kas darbojas sadarbībā ar ārējo pakalpojumu Sumsub @Sumsub, ceļojuma grupas stāvokļu maiņa, kā arī funkcija CH_01 "Sūtīt ziņu".

=== "Verificēt kontu" diagramma

#figure(
  image("assets/SecibasDiagramma.png", width: 100%),
  caption: [Konta verifikācijas secības diagramma],
) <sequence-diagram>

Secības diagrammā ir attēlota funkcijas LM_08 "Verificēt kontu" darbība sistēmā. Procesu uzsāk parasts reģistrēts lietotājs, kurš lietotnē nospiež pogu "Verificēt kontu". Lietotne nosūta verifikācijas pieprasījumu lietotāju modulim kopā ar lietotāja sesijas žetonu. Modulis pārbauda sesijas derīgumu. Ja sesija ir beigusies, lietotājam tiek parādīts kļūdas paziņojums un process tiek pārtraukts.

Ja sesija ir derīga, lietotāju modulis pieprasa Sumsub pakalpojumam verifikācijas SDK autorizācijas žetonu. Ja Sumsub pakalpojums nav pieejams, lietotājam tiek parādīts kļūdas paziņojums. Veiksmīgas atbildes gadījumā modulis atjauno lietotāja verifikācijas statusu datubāzē uz "gaida pārbaudi" un nodod žetonu lietotnei, kas atver Sumsub verifikācijas saskarni.

Personu apliecinošā dokumenta dati un sejas skenējums tiek nodoti tieši Sumsub saskarnē, apejot sistēmas serveri, tāpēc sistēmas datubāzē netiek glabāti dokumentu attēli. Pēc datu nosūtīšanas lietotājam tiek parādīts paziņojums, ka dati nosūtīti pārbaudei. Kad pārbaude ir pabeigta, Sumsub nosūta rezultātu lietotāju modulim. Ja verifikācija ir sekmīga, modulis iestata verifikācijas statusu "verificēts" un saglabā verifikācijas datumu, bet lietotājs saņem paziņojumu par sekmīgu verifikāciju. Ja verifikācija tiek noraidīta, statuss tiek atgriezts uz "nav verificēts" un lietotājs saņem paziņojumu, ka verifikācija neizdevās.

=== Ceļojuma grupas stāvokļu maiņas diagramma

#figure(
  image("assets/StavokluPareja.png", height: 15cm, fit: "contain"),
  caption: [Ceļojuma grupas stāvokļu pārejas diagramma],
) <state-transition-diagram>

Ceļojuma grupas objekta stāvokļu pārejas diagramma ir redzama 3.4. attēlā. Objektu izveido verificēts lietotājs, izveidojot ceļojuma grupu (ET_03); izveidotājs tiek automātiski pievienots grupas dalībniekiem. Jaunizveidotā grupa nonāk stāvoklī "Atvērta grupa", kurā citi verificēti lietotāji var tai pievienoties.

Ja organizators ir norādījis maksimālo dalībnieku skaitu un tas tiek sasniegts, grupa nonāk stāvoklī "Pilna grupa" un jauni pievienošanās mēģinājumi tiek noraidīti. Kad pienāk ceļojuma sākuma datums, grupa gan no stāvokļa "Atvērta grupa", gan no stāvokļa "Pilna grupa" nonāk stāvoklī "Ceļojums norisē". Pēc ceļojuma beigu datuma grupa nonāk stāvoklī "Pabeigts ceļojums". Pabeigta ceļojuma grupa netiek arhivēta, un ar to grupas dzīves cikls beidzas.

Virslietotājs vai administrators grupu var dzēst kā noteikumus pārkāpošu saturu, un tad tā no jebkura iepriekšējā stāvokļa nonāk stāvoklī "Arhivēta grupa". Arhivētai grupai vairs nav iespējamu turpmāku stāvokļu izmaiņu, tāpēc objekts uzreiz nonāk beigu stāvoklī, bet ieraksts datubāzē tiek saglabāts kā arhīvs.

Grupas stāvoklis datubāzē netiek glabāts atsevišķā laukā. Sistēma to nosaka pēc tabulas celojuma_grupa laukiem arhivets, sakuma_datums, beigu_datums un dalibnieku_limits, kā arī pēc dalībnieku skaita tabulā grupas_dalibnieks. Vispirms tiek pārbaudīts lauks arhivets: ja tā vērtība ir TRUE, grupa ir arhivēta. Arhivēta grupa netiek rādīta parastajiem un verificētajiem reģistrētajiem lietotājiem, tostarp tās dalībniekiem un izveidotājam, un tai nevar pievienoties. Virslietotāji un administratori to joprojām redz publicētā satura pārraudzības skatā (MD_03).

=== "Sūtīt ziņu" diagramma

#figure(
  image("assets/AktivitasuDiagramma.png", height: 15cm, fit: "contain"),
  caption: [Ziņas nosūtīšanas aktivitāšu diagramma],
) <activity-diagram>

Ziņas nosūtīšanas aktivitāšu diagramma ir redzama 3.5. attēlā. Šī diagramma apraksta funkciju CH_01 "Sūtīt ziņu". Funkciju uzsāk lietotājs, atverot sarakstes logu ar citu lietotāju, ievadot tekstu un/vai pievienojot failu un nospiežot pogu "Sūtīt".

Vispirms sistēma pārbauda, vai sūtītājs nav bloķēts saņēmēja čatā. Ja sūtītājs ir bloķēts, ziņa netiek nogādāta un sūtītājam tiek parādīts kļūdas paziņojums "Ziņu neizdevās nosūtīt." Pēc tam tiek pārbaudīts, vai sūtītājs ir neverificēts lietotājs un vai saņēmējs savos privātuma iestatījumos ir izvēlējies saņemt šādas ziņas bez paziņojuma. Ja abi nosacījumi ir izpildīti, ziņa tiek saglabāta saņēmēja atsevišķajā sadaļā "Ziņas no neverificētiem lietotājiem" un push paziņojums netiek nosūtīts.

Citos gadījumos ziņa tiek saglabāta saņēmēja galvenajā sadaļā. Ja saņēmējs ir atļāvis paziņojumus par jaunām ziņām, viņam tiek nosūtīts push paziņojums, citādi process beidzas bez paziņojuma.



#let skats_w = 40%

== Daļējs lietotāja saskarņu projektējums
Lietotne ir paredzēta viedtālruņiem, tāpēc lietotāja saskarni veido mobilās lietotnes skati. Šajā nodaļā aprakstīti galvenie skati, kuros tiek realizētas 2.2. nodaļā definētās funkcijas. Skati, kas atšķiras tikai ar stāvokli vai apstiprinājumu (piemēram, verifikācijas gaita vai iestatījumu saglabāšana), ir apvienoti ar to galveno skatu. Skatu piemēros attēlots saskarnes angļu valodas variants.

#figure( image("assets/navkarte.png", width: 80%), caption: [Navigācijas karte], ) <nav_karte>

Navigācijas kartē @nav_karte. ir parādītas pārejas starp skatiem. Ar krāsām norādīts, kam skats ir pieejams: baltā krāsā ir skati vieslietotājam, dzeltenā krāsā skati reģistrētam lietotājam, bet zaļā krāsā skati verificētam lietotājam. Skati, kas atveras kā apakšējā izvēlne (komentāri, kopīgošana, paziņojumi un sarunas opcijas), kartē nav iekļauti.

=== Sākumlapas skats
Sākumlapas skats ir pirmais skats, ko redz vieslietotājs. Tajā tiek realizētas funkcijas IN_01 "Apskatīt vispārīgo informāciju par lietotni" un IN_02 "Apskatīt lietotnes statistiku". Skatā redzams lietotnes nosaukums "roamie", sauklis, platformas ieguvumi un reģistrēto lietotāju, valstu un pilsētu skaits. Pogas "Sign up" un "Log in" ved uz reģistrācijas un pieslēgšanās skatu. Ja nav interneta savienojuma vai serveris nav sasniedzams, tiek parādīts paziņojums EMSG_01 vai EMSG_02.

#figure( image("assets/skati/extr/image17.png", width: skats_w), caption: [Sākumlapas skats], )

=== Reģistrācijas skats
Reģistrācijas skatā tiek realizētas funkcijas LM_01 "Izveidot profilu" un LM_02 "Izveidot profilu OAuth2". Lietotājs aizpilda laukus "Username", "Email" un "Password", piekrīt lietošanas noteikumiem un GDPR un nospiež pogu "Create account" vai izvēlas reģistrāciju ar Google vai Apple kontu. Kļūdu gadījumos tiek parādīti paziņojumi EMSG_04-EMSG_08. Pēc sekmīgas reģistrācijas tiek parādīts paziņojums SMSG_01 "Profils veiksmīgi izveidots", un lietotājs var turpināt uz verifikāciju vai apskatīt sākuma skatu bez tās.

#figure( image("assets/skati/extr/image13.png", width: skats_w), caption: [Reģistrācijas skats], )

=== Pieslēgšanās skats
Pieslēgšanās skatā tiek realizētas funkcijas LM_05 "Pieslēgties" un LM_06 "Pieslēgties OAuth2". Lietotājs ievada e-pastu un paroli vai izvēlas pieslēgšanos ar Google vai Apple kontu. Ja dati ir nepareizi, konts ir bloķēts vai deaktivizēts, tiek parādīts attiecīgi EMSG_10, EMSG_11 vai EMSG_12, bet ārējās autentifikācijas kļūdas gadījumā EMSG_08. Pēc sekmīgas pārbaudes tiek izveidota sesija un lietotājs tiek pārvirzīts uz sākuma skatu.

#figure( image("assets/skati/extr/skats_3_3_3_1.png", width: skats_w), caption: [Pieslēgšanās skats], )

=== Verifikācijas skats
Verifikācijas skatā tiek realizēta funkcija LM_08 "Verificēt kontu". Identitāte tiek apstiprināta ar personu apliecinošu dokumentu un sejas skenējumu, izmantojot pakalpojumu Sumsub. Poga "Verify account" atver Sumsub saskarni, bet poga "Explore home for now" ļauj verifikāciju atlikt. Pēc datu nosūtīšanas tiek parādīts paziņojums SMSG_06, bet pēc sekmīgas pārbaudes lietotājs saņem verificēta lietotāja statusu un paziņojumu SMSG_07. Ja Sumsub noraida verifikāciju, tiek parādīts EMSG_14, bet, ja pakalpojums nav pieejams, EMSG_15. Neverificēts lietotājs, mēģinot izmantot kartes, saderības, ceļojumu, tikšanās vai ierakstu funkcijas, saņem paziņojumu EMSG_16.

#figure( image("assets/skati/extr/skats_3_3_5_1.png", width: skats_w), caption: [Verifikācijas skats], )

=== MBTI testa skats
MBTI testa skatā tiek realizēta funkcija SM_01 "Izpildīt MBTI testu". Katrā skatā tiek attēlots viens apgalvojums, progresa josla un atbilžu skala no 1 (pilnīga nepiekrišana) līdz 5 (pilnīga piekrišana). Pēdējā apgalvojumā poga "Next" tiek aizstāta ar pogu "See my result", kas atver rezultāta skatu ar MBTI tipu un īsu skaidrojumu. Rezultāts tiek saglabāts datu bāzē un lietotājs saņem paziņojumu SMSG_09. Poga "Add to profile" atver profilu, kuram rezultāts jau ir pievienots, bet "Retake the test" ļauj testu izpildīt vēlreiz. Rezultāts tiek izmantots saderības procenta aprēķinam.

#figure( image("assets/skati/extr/skats_3_3_8_1.png", width: skats_w), caption: [MBTI testa skats], )

=== Sākuma skats
Sākuma skats ir lietotnes galvenais skats pēc pieslēgšanās, un tajā tiek realizēta funkcija SP_01 "Apskatīt sociālo plūsmu". Plūsmā citu lietotāju ieraksti tiek attēloti kartītēs ar fotogrāfiju, tekstu, atzīmju "patīk" un komentāru skaitu. Pogas zem ieraksta realizē funkcijas SP_02 "Dalīties ar ierakstu", SP_04 "Atzīmēt ierakstu patīk" un SP_05 "Komentēt ierakstu", un komentāri un kopīgošana tiek atvērti kā apakšējās izvēlnes. Paziņojumu poga atver paziņojumu sarakstu (CH_04). Apakšējā navigācijas josla ved uz skatiem "Explore", "Trips", "Chats" un "Profile". Ja plūsmā nav ierakstu, tiek parādīts SMSG_11, bet ielādes kļūdas gadījumā EMSG_18.

#figure( image("assets/skati/extr/skats_3_3_10_1.png", width: skats_w), caption: [Sākuma skats], )

=== Interaktīvās kartes skats
Interaktīvās kartes skatā tiek realizētas funkcijas MP_01 "Apskatīt interaktīvo karti" un MP_02 "Apskatīt lietotājus kartē". Karte tiek centrēta uz lietotāja atrašanās vietu, un uz tās ar marķieriem tiek attēloti tuvumā notiekošie pasākumi, kurus var filtrēt ar pogām "All events", "Today" un "My interests". Poga "Create meetup" atver tikšanās izveides skatu, bet izvēlētā pasākuma kartītē poga "View meetup" atver tikšanās detaļas. Tur poga "Join meetup" realizē funkciju ET_02 "Pieteikties tikšanās vai aktivitātei" un tiek parādīts SMSG_25, bet, ja tikšanās jau ir sākusies vai pilna, tiek parādīts EMSG_22. Ja nav piekļuves atrašanās vietai, tiek parādīts EMSG_20, bet, ja kartes datus neizdodas ielādēt, EMSG_21.

#figure( image("assets/skati/extr/skats_3_3_14_1.png", width: skats_w), caption: [Interaktīvās kartes skats], )

=== Tikšanās izveides skats
Tikšanās izveides skatā tiek realizēta funkcija ET_01 "Izveidot tikšanos vai aktivitāti". Lietotājs aizpilda laukus "Title", "Description", "Category", "Date", "Time" un "Location", kā arī neobligāto lauku "Maximum participants". Skatā norādīts, ka tikšanās notiek publiskā vietā un tajā var piedalīties tikai verificēti lietotāji. Poga "Create" saglabā tikšanos datu bāzē un parāda paziņojumu SMSG_24.

#figure( image("assets/skati/extr/skats_3_3_15_1.png", width: skats_w), caption: [Tikšanās izveides skats], )

=== Saderības skats
Saderības skats attēlo ieteikto lietotāju un viņa saderību ar pašreizējo lietotāju, realizējot funkcijas SM_02 "Meklēt lietotājus pēc interesēm" un SM_03 "Apskatīt saderības rezultātu". Skatā redzama lietotāja fotogrāfija ar atzīmi "Verified local", saderības procents, abu lietotāju MBTI tipi, intereses un valodas. Poga "Say hello" atver sarunu ar šo lietotāju. Ja pēc kritērijiem lietotāji netiek atrasti, tiek parādīts SMSG_10.

#figure( image("assets/skati/extr/skats_3_3_17_1.png", width: skats_w), caption: [Saderības skats], )

=== Cita lietotāja profila skats
Cita lietotāja profila skatā tiek realizēta funkcija SP_07 "Apskatīt cita lietotāja profilu". Skatā redzama lietotāja fotogrāfija, vārds, verifikācijas atzīme, apraksts, MBTI tips, intereses un valodas, kā arī viņa publicētie ieraksti. Poga "Follow" realizē funkciju SP_06 "Sekot lietotājam", pēc kuras tā maina uzrakstu uz "Following" un tiek parādīts SMSG_14, bet otrs lietotājs saņem paziņojumu SMSG_17. Poga "Message" atver sarunu, bet izvēlne ar trim punktiem ļauj ziņot par lietotāju vai viņu bloķēt. Ja saturu neizdodas ielādēt, tiek parādīts EMSG_18.

#figure( image("assets/skati/extr/skats_3_3_18_1.png", width: skats_w), caption: [Cita lietotāja profila skats], )

=== Ceļojumu skats
Ceļojumu skatā ir apvienota ceļojumu plānošana un vietējo cilvēku atrašana. Augšdaļā tiek attēlots plānotā ceļojuma bloks ar galamērķi un datumiem, bet poga "Add a trip" ved uz ceļojuma grupas izveides skatu. Sadaļā "Feel at home, before you land" tiek rādīti vietējie lietotāji, kuri atbilst lietotāja interesēm, ar saderības procentu, bet poga "Discover locals" realizē funkciju SM_04 "Atrast vietējos cilvēkus pirms ceļojuma". Ja lietotāji netiek atrasti, tiek parādīts SMSG_10.

#figure( image("assets/skati/extr/skats_3_3_19_1.png", width: skats_w), caption: [Ceļojumu skats], )

=== Ceļojuma grupas izveides skats
Ceļojuma grupas izveides skatā tiek realizēta funkcija ET_03 "Izveidot ceļojuma grupu". Lietotājs aizpilda laukus "Group name", "Destination" un "Travel dates", kā arī neobligātos laukus "Description", "Goals" un "Maximum participants". Poga "Create travel group" saglabā grupu un parāda paziņojumu SMSG_26. Citam verificētam lietotājam grupas detaļu skatā ir poga "Join group", kas realizē funkciju ET_04 "Pievienoties grupai" un parāda SMSG_27, bet, ja grupa ir arhivēta, pilna vai tās ceļojums jau ir sācies, tiek parādīts EMSG_22.

#figure( image("assets/skati/extr/skats_3_3_20_1.png", width: skats_w), caption: [Ceļojuma grupas izveides skats], )

=== Sarunas skats
Sarunas skatā tiek realizētas funkcijas CH_01 "Sūtīt ziņu" un CH_02 "Lasīt ziņas". Skatā redzams sarunu biedra vārds, ziņu burbuļi ar laiku un izlasīšanas statusu, kā arī ziņas ievades lauks. Sarunu sarakstu var atvērt ar navigācijas joslas pogu "Chats", un tajā katrai sarunai redzama pēdējā ziņa un nelasīto ziņu skaits. Izvēlne sarunas skatā piedāvā apskatīt profilu, ziņot par lietotāju vai realizēt funkciju CH_03 "Bloķēt lietotāju čatā" ar paziņojumu SMSG_15. Ja ziņas neizdodas ielādēt vai nosūtīt, tiek parādīts EMSG_18 vai EMSG_19.

#figure( image("assets/skati/extr/skats_3_3_24_1.png", width: skats_w), caption: [Sarunas skats], )

=== Ziņošanas skats
Ziņošanas skatā tiek realizēta funkcija MD_01, ar kuru lietotājs var ziņot virslietotājiem par citu lietotāju vai viņa publicēto saturu. Lietotājs izvēlas ziņošanas iemeslu un neobligātā laukā var pievienot aprakstu. Skatā norādīts, ka ziņojums ir konfidenciāls. Poga "Send report" nosūta ziņojumu moderācijas rindai un parāda paziņojumu SMSG_28.

#figure( image("assets/skati/extr/skats_3_3_26_1.png", width: skats_w), caption: [Ziņošanas skats], )

=== Mans profils skats
Mans profils skats ir lietotāja personīgā profila galvenais skats. Tajā tiek attēlots profila attēls, vārds, verifikācijas atzīme, apraksts, MBTI rezultāts, intereses un lietotāja saturs. Poga "Edit profile" atver profila rediģēšanu, kurā tiek realizēta funkcija LM_03 "Rediģēt profilu", un pēc saglabāšanas tiek parādīts SMSG_02 (kļūdas EMSG_04 un EMSG_09). Poga "New post" realizē funkciju SP_03 "Izveidot ierakstu" ar paziņojumu SMSG_13, bet ja failu neizdodas augšupielādēt, tiek parādīts EMSG_17. Ierakstu izveide ir pieejama tikai verificētiem lietotājiem (EMSG_16). Iestatījumu poga atver iestatījumu skatu.

#figure( image("assets/skati/extr/skats_3_3_27_1.png", width: skats_w), caption: [Mans profils skats], )

=== Iestatījumu skats
Sadaļā "Privacy and security" ir slēdži "Messages from other travelers", "Push notifications" un "Show my location on map", ar kuriem lietotājs nosaka ziņu un paziņojumu saņemšanas preferences un to, vai citi redz viņa atrašanās vietu kartē. Poga "Save privacy settings" realizē funkciju LM_09 "Mainīt privātuma iestatījumus" un parāda SMSG_08. Pogas "Verify account" un "Travel personality test" atver verifikācijas un MBTI testa skatu, poga "Log out" realizē funkciju LM_07 "Atslēgties", bet poga "Delete account" realizē funkciju LM_04 "Dzēst profilu". Pēc tās tiek parādīts apstiprinājuma dialogs (SMSG_03), un pēc apstiprināšanas profils un ar to saistītie dati tiek dzēsti vai anonimizēti un tiek parādīts SMSG_04.

#figure( image("assets/skati/extr/skats_3_3_30_1.png", width: skats_w), caption: [Iestatījumu skats], )

#set heading(numbering: none)
// #heading(level: 1, outlined: false)[Dokumentārā lapa]

#bibliography-here()

= Pielikumi

@pielikums-mbti satur 20 apgalvojumus, ar kuriem lietotājs izpilda MBTI personības tipa testu (funkcija SM_01). Katram apgalvojumam lietotājs izvēlas skaitli no 1 (pilnīgi nepiekrītu) līdz 5 (pilnīgi piekrītu). Apgalvojumi ir sadalīti četrās grupās, katra grupa nosaka vienu MBTI dimensiju: E vai I (enerģijas avots), S vai N (informācijas uztvere), T vai F (lēmumu pieņemšana), J vai P (dzīves organizēšana).

Rezultātu nosaka šādi. Katram apgalvojumam tabulā norādīts burts, par kuru tas liecina, ja lietotājs tam piekrīt. Apgalvojumiem ar punktu aprēķinu "atbilde" punkti ir izvēlētais skaitlis, bet apgalvojumiem ar aprēķinu "6 - atbilde" punkti ir 6 mīnus izvēlētais skaitlis, lai augstāks punktu skaits visās grupās nozīmētu to pašu pirmo burtu (E, S, T, J). Katras grupas piecu apgalvojumu punktus saskaita; summa ir no 5 līdz 25. Ja summa ir 16 vai vairāk, dimensijai piešķir pirmo burtu (E, S, T vai J), bet, ja 15 vai mazāk, otro burtu (I, N, F vai P); summa 15 ir vidusvērtība, un to piešķir otrajam burtam. Četru dimensiju burti kopā veido MBTI tipu, piemēram, INFP. Šis ir vienkāršots paštests, kas tikai tuvina oficiālo MBTI novērtējumu.

#appendix(
  caption: "MBTI testa apgalvojumi un punktu aprēķins",
  label: <pielikums-mbti>,
)[
  #table(
    columns: (auto, 1fr, auto, auto),
    inset: 5pt,
    table.header([*Nr.*], [*Apgalvojums*], [*Burts*], [*Punkti*]),
    table.cell(colspan: 4, fill: luma(235))[*1. grupa: Kur tu gūsti enerģiju?*],
    [1.], [Ballītēs es viegli uzsāku sarunu ar svešiniekiem.], [E], [atbilde],
    [2.], [Pēc dienas starp cilvēkiem es jūtos enerģijas pilns.], [E], [atbilde],
    [3.], [Ceļojumā man patīk iepazīties ar jauniem cilvēkiem.], [E], [atbilde],
    [4.], [Brīvu vakaru es labprātāk pavadu vienatnē.], [I], [6 - atbilde],
    [5.], [Lielā kompānijā es vairāk klausos nekā runāju.], [I], [6 - atbilde],
    table.cell(colspan: 4, fill: luma(235))[*2. grupa: Kā tu uztver informāciju?*],
    [6.], [Es pievēršu uzmanību detaļām un konkrētiem faktiem.], [S], [atbilde],
    [7.], [Es uzticos pārbaudītiem risinājumiem.], [S], [atbilde],
    [8.], [Pirms ceļojuma man svarīga ir praktiska informācija: cenas, transports, laiki.], [S], [atbilde],
    [9.], [Es bieži domāju par nākotnes iespējām un jaunām idejām.], [N], [6 - atbilde],
    [10.], [Mani vairāk interesē vietas atmosfēra un stāsts nekā fakti par to.], [N], [6 - atbilde],
    table.cell(colspan: 4, fill: luma(235))[*3. grupa: Kā tu pieņem lēmumus?*],
    [11.], [Pieņemot lēmumu, es galvenokārt paļaujos uz loģiku.], [T], [atbilde],
    [12.], [Es dodu priekšroku godīgai kritikai, pat ja tā ir nepatīkama.], [T], [atbilde],
    [13.], [Strīdā man svarīgāk ir noskaidrot, kam ir taisnība.], [T], [atbilde],
    [14.], [Es vispirms domāju, kā mans lēmums ietekmēs citu jūtas.], [F], [6 - atbilde],
    [15.], [Es viegli sajūtu, kā jūtas cilvēki man apkārt.], [F], [6 - atbilde],
    table.cell(colspan: 4, fill: luma(235))[*4. grupa: Kā tu organizē dzīvi?*],
    [16.], [Es ceļojumu saplānoju jau iepriekš.], [J], [atbilde],
    [17.], [Man patīk veidot uzdevumu sarakstus un tos izpildīt.], [J], [atbilde],
    [18.], [Es darbus pabeidzu laikus, negaidot pēdējo brīdi.], [J], [atbilde],
    [19.], [Man patīk mainīt plānus atkarībā no noskaņojuma.], [P], [6 - atbilde],
    [20.], [Es labprāt atstāju vietu spontāniem piedzīvojumiem.], [P], [6 - atbilde],
  )
]

@pielikums-intereses satur interešu klasifikatoru, kas sākotnēji tiek ierakstīts tabulā interese. Katra rinda ir viena interešu kategorija (tabulas lauks kategorija) ar tajā ietilpstošajām interesēm (lauks nosaukums). No šī saraksta lietotājs izvēlas intereses profilā (funkcija LM_03) un meklēšanas filtros (funkcijas SM_02, SM_04).

#appendix(
  caption: "Interešu klasifikators",
  label: <pielikums-intereses>,
)[
  #table(
    columns: (auto, 1fr),
    inset: 5pt,
    table.header([*Kategorija*], [*Intereses*]),
    [Sports], [Futbols, basketbols, volejbols, teniss, peldēšana, skriešana, riteņbraukšana, fitness, joga, slēpošana],
    [Aktīvā atpūta], [Pārgājieni, kempings, kāpšana, sērfošana, niršana, laivošana, makšķerēšana],
    [Māksla un kultūra], [Lasīšana, rakstīšana, zīmēšana, fotografēšana, muzeji, teātris, vēsture, arhitektūra],
    [Mūzika un dejas], [Koncerti, festivāli, dziedāšana, instrumentu spēle, dejošana],
    [Izklaide], [Filmas, seriāli, galda spēles, videospēles, karaoke, stand-up],
    [Ēdiens un dzērieni], [Ēst gatavošana, cepšana, vietējā virtuve, kafejnīcas, vīna degustācijas],
    [Ceļošana], [Pilsētu apskate, daba, pludmales, kalni, ceļojumi ar auto, ceļošana ar mugursomu],
    [Mācīšanās], [Svešvalodas, zinātne, tehnoloģijas, programmēšana, uzņēmējdarbība],
    [Dzīvesstils], [Mode, skaistumkopšana, meditācija, brīvprātīgais darbs, dārzkopība, mājdzīvnieki],
  )
]
