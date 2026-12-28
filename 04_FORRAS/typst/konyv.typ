#import "/04_FORRAS/typst/sablon.typ": *
#show: konyv.with(cim: "Az OSINT könyve", szerzo: "Lizicska Péter Pál")
#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[Az OSINT könyve])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt, weight: 500)[Lizicska Péter Pál]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 50pt, weight: 800, fill: petrol)[Az OSINT\ könyve]))
#v(7mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 17pt, hyphenate: false, style: "italic")[Hogyan lesz nyilvános adatból igazolható tudás]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, petrol, [biztos]), (1, arany, [valószínű]), (2, cinober, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) 33 fejezet #h(4mm) 169 számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*Az OSINT könyve* \ Hogyan lesz nyilvános adatból igazolható tudás

Írta: Lizicska Péter Pál

Első kiadás, 2026. december

A szöveg, a rajzok, a térképek és a számítógépes jelenetek: © Lizicska Péter Pál, 2026

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. A térképek alapja a Natural Earth közkincs adatállománya, a domborzaté a NASA SRTM-mérése. A többi felhasznált adat forrása a képjegyzék végén áll.

A könyv tájékoztat, jogi tanácsot nem ad. A jogszabályok 2026. decemberi állapotukban szerepelnek; konkrét ügyben a hatályos szöveg és szakember dönt.

Betűtípus: Literata (TypeTogether), Overpass és Overpass Mono (Delve Fonts). Mind SIL Open Font License.

A belső címképen: munkaasztal kinyomtatott légi képpel, számítógépes jelenet.]
#pagebreak()

#csendes
#metadata("Tartalom")<fejcim>
#v(12mm)
#text(font: sans, size: 25pt, weight: 800)[Tartalom]
#v(6mm)
#[#set par(first-line-indent: 0mm, justify: false)
#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: cinober, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))
#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[#link(label(l))[#a: #b]])
#s("elo-0", [], [Hogyan olvasd ezt a könyvet])
#s("elo-1", [], [A könyv szabályai])
#r("resz-1", [Első rész], [Alapok])
#s("fej-1", [1], [Mi az OSINT?])
#s("fej-2", [2], [Újságok és rádiók])
#s("fej-3", [3], [Nyitott könyv])
#s("fej-4", [4], [A fordulat])
#s("fej-5", [5], [A törvény])
#s("fej-6", [6], [Az ember a kép mögött])
#r("resz-2", [Második rész], [Módszer])
#s("fej-7", [7], [A kérdés])
#s("fej-8", [8], [Gyűjtés és saját biztonság])
#s("fej-9", [9], [Megőrzés])
#s("fej-10", [10], [Forrás és állítás])
#s("fej-11", [11], [Keresés])
#s("fej-12", [12], [Elemzés])
#s("fej-13", [13], [Jelentés])
#r("resz-3", [Harmadik rész], [Eszközök])
#s("fej-14", [14], [A kép])
#s("fej-15", [15], [Hol készült?])
#s("fej-16", [16], [Mikor készült?])
#s("fej-17", [17], [Fentről])
#s("fej-18", [18], [Hajók és repülők])
#s("fej-19", [19], [Cégek és pénz])
#s("fej-20", [20], [A háló rétegei])
#s("fej-21", [21], [Emberek a hálón])
#s("fej-22", [22], [Gépi kép, gépi szöveg])
#r("resz-4", [Negyedik rész], [Esetek])
#s("fej-23", [23], [MH17])
#s("fej-24", [24], [Zelevet])
#s("fej-25", [25], [Bejrút])
#s("fej-26", [26], [Üres csempék])
#s("fej-27", [27], [Háború nyílt képpel])
#s("fej-28", [28], [Járvány és földrengés])
#s("fej-29", [29], [Magyar nyílt források])
#r("resz-5", [Ötödik rész], [Gyakorlat])
#s("fej-30", [30], [Tizenkét feladat])
#s("fej-31", [31], [Megoldások])
#s("fej-32", [32], [Húsz tévhit])
#s("fej-33", [33], [Ami nyitva maradt])
#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[Függelék])
#s("fug-A", [A], [Időrend])
#s("fug-B", [B], [Fogalomtár])
#s("fug-C", [C], [Rövidítések])
#s("fug-D", [D], [Forráskatalógus])
#s("fug-E", [E], [Ellenőrző lapok])
#s("fug-F", [F], [Becslő szavak és forráskód])
#s("fug-G", [G], [Jogszabályhelyek])
#s("fug-H", [H], [Lenyomatok])
#s("fug-I", [I], [Tételek jegyzéke])
#s("fug-J", [J], [Források])
#s("fug-K", [K], [Képjegyzék])
#s("fug-L", [L], [Név- és tárgymutató])
]
#nagycim([Hogyan olvasd ezt a könyvet], none, ide: "elo-0")
A borítón egy kitalált város tere látszik felülről. A torony árnyéka hetvenhárom méter hosszú, és majdnem pontosan kelet felé mutat. Ennyiből ki lehet számolni, hány óra van. Aki a könyv végére ér, meg is tudja csinálni, és közben megtanulja azt is, miért kell az eredmény mellé odaírni, hogy #emph[ha a kép nem hazudik].

Az OSINT angol betűszó: #emph[open source intelligence], magyarul nyílt forrású hírszerzés vagy információgyűjtés. Azt a munkát jelenti, amikor valaki kizárólag olyan adatból dolgozik, amelyhez bárki hozzáférhet, és abból olyan választ állít össze, amely ellenőrizhető. Újságíró, orvos, történész, rendőr, biztosító, hadsereg és lakást kereső család egyaránt csinálja, legföljebb nem mind így hívja.

A könyv öt részből áll. Az első elmondja, honnan jön a mesterség, mi a határa a törvényben és a lelkiismeretben. A második a módszer: kérdés, gyűjtés, megőrzés, ellenőrzés, elemzés, jelentés. A harmadik az eszközöké: kép, hely, idő, műhold, hajó, cég, hálózat. A negyedik valódi eseteket jár végig lépésről lépésre, az ötödik pedig gyakorlás: tizenkét feladat, megoldásokkal, aztán a tévhitek és a nyitott kérdések. A függelékben időrend, fogalomtár, forráskatalógus és kitölthető ellenőrző lap van.

== Három fokozat

Minden fejezet végén áll egy keret, amely szétválasztja, mit mennyire tudunk.

#strong[Biztos], amit több egymástól független forrás vagy megismételhető számítás igazol.

#strong[Valószínű], amit a jó források többsége elfogad, de új adat még módosíthat.

#strong[Nyitott], amiről vita van, vagy amiről nincs elég adat.

A szögletes zárójelbe tett számok a könyv végén álló forrásjegyzékre mutatnak. A tételek számot kapnak, és a függelékben egy helyen is megtalálhatók.

== A képekről

A fényképek valódi helyeket, tárgyakat és eseményeket mutatnak, a szerzőjüket és a felhasználás feltételeit a képjegyzék sorolja fel. Az ábrák ehhez a könyvhöz készültek, és ahol lehetett, valódi adatból: a hegyek magassága műholdas radarmérésből, a repülők helye egy téli hajnal nyilvános jeleiből, a londoni kolerajárvány pontjai az 1854-⁠es térképről származnak. A borító tere és a szemmagasságból mutatott képe számítógépes rajz. Áldozatok holttestéről nem közlünk képet.

== Rejtett dolgok

Három feladvány nincs kiírva sehol. A fejezetek élén álló kis tornyok árnyéka fejezetről fejezetre változik. Az első előzék térképéről hiányzik a felirat. A hátsó előzék négyzetrácsai mintha véletlenek lennének. Egyik sem dísz. A megoldásuk a harmincegyedik fejezetben van, de érdemes előbb rájuk nézni.

== Egy határ

A könyv olyan esetekből tanít, amelyeket mások már nyilvánosságra hoztak és ellenőriztek. Magánember kereséséhez nem ad receptet, és ahol egy fogás könnyen fordítható valaki ellen, ott ezt odaírja. A jogi részek tájékoztatnak, tanácsot nem adnak: éles helyzetben ügyvédet kell kérdezni.

#nagycim([A könyv szabályai], none, ide: "elo-1")
A címoldalon ez áll: #emph[minősítés: doktrína]. A szó itt a legegyszerűbb értelmében szerepel. Doktrína az a tanítás, amely kimondja, mire támaszkodik, tételekre bontja, amit állít, és megmondja, mikor kell feladni egy tételt. Titkosságot nem jelent, hivatalos szerv jóváhagyását sem. Nyolc szabály köti a szöveget, és ugyanez a nyolc ajánlható annak, aki dolgozni kezd.

#strong[1\. szabály. Előbb a kérdés, aztán a kereső.] Amíg nincs leírva, mit akarunk tudni, addig minden találat érdekesnek látszik.

#strong[2\. szabály. Mi látszik ebből annak is, akinek nincs különleges hozzáférése?] Ha a válaszhoz jelszó, csalás vagy belső ember kell, az már másik mesterség, és többnyire másik paragrafus.

#strong[3\. szabály. A nyilvános nem azonos a szabadon felhasználhatóval.] Amit meg szabad nézni, azt nem biztos, hogy el szabad menteni, közölni vagy összekapcsolni.

#strong[4\. szabály. Előbb mentsd el, aztán gondolkodj rajta.] A nyílt adat eltűnik, és aki csak emlékszik rá, annak nincs bizonyítéka.

#strong[5\. szabály. A forrást és az állítást külön kell mérni.] Megbízható ember is tévedhet, megbízhatatlan is mondhat igazat.

#strong[6\. szabály. Tíz visszhang egy hang.] Ha tíz lap ugyanazt a közleményt vette át, akkor egyetlen forrásunk van.

#strong[7\. szabály. A nyílt forrás olcsó, ezért meghamisítani is olcsó.] Minél jobban illik egy adat ahhoz, amit hallani szeretnénk, annál alaposabban kell megnézni.

#strong[8\. szabály. A jelentés vége a hiány.] Minden választ négy adat zár le: hatókör, eredet, bizonytalanság, felülvizsgálat. Mire vonatkozik, honnan van, mennyire biztos, és mitől változna meg.

#place.flush()
#pagebreak(weak: true)
#resz([Első rész], [Alapok], 1, petrol, ((1, [Mi az OSINT?]), (2, [Újságok és rádiók]), (3, [Nyitott könyv]), (4, [A fordulat]), (5, [A törvény]), (6, [Az ember a kép mögött]),))

#fejezet(1, "Mi az OSINT?", [Egy lakáshirdetés hét fényképe, egy térkép és a Nap járása elég ahhoz, hogy kiderüljön: a napfényes nappali északkeletre néz.], c: petrol)
A hirdetés szerint a lakás a harmadik emeleten van, #emph[napfényes, déli fekvésű, csendes]. A harmadik képen az ablakon túl egy hagymakupolás torony látszik, mellette kémény. A negyediken egy szék árnyéka a parkettán. A térképen a környéken egyetlen ilyen torony van, és ahhoz, hogy a kémény ebből a szögből mellé kerüljön, az ablaknak északkeletre kell néznie. Az árnyék ugyanezt mondja: reggeli fény. Az útvonaltervező hozzáteszi, hogy a ház előtt két buszjárat fordul. A csendes, déli nappali tehát északkeleti, és a sarkon van a végállomás.

Nem kellett senkit felhívni, zárat nyitni vagy jelszót kitalálni. Volt egy állítás, volt néhány bárkinek elérhető adat, és valaki összetette őket. Ez a nyílt forrású információgyűjtés a legkisebb méretében. A nagyobb méretekben ugyanígy működik, csak a kép műholdról jön, és nem egy lakás a tét.

== Négy lépcső

A NATO 2001-⁠es kézikönyve négy fokozatot különböztet meg, és a megkülönböztetés azóta is a legjobb kapaszkodó~#hiv(89).

#kep("/02_ILLUSZTRACIOK/lepcsok.svg", 126.0mm, "1.1", [A négy lépcső a NATO kézikönyve nyomán. Fölfelé egyre kevesebb az anyag, és egyre több benne a munka.])

Az első a #emph[nyers adat]: fénykép, hangfelvétel, menetrend, mérési sor. A második az #emph[információ], amelyet valaki már megszerkesztett: újságcikk, könyv, hírműsor. A harmadik maga az OSINT, vagyis az az anyag, amelyet egy kérdés miatt kerestek meg, megrostáltak, tömörítettek és átadtak annak, aki kérdezte. A negyedik az #emph[igazolt] OSINT, amely mellett már más, nem nyílt forrás is szól, vagy olyan erős, hogy nem férhet hozzá kétség.

A kézikönyv angolul négy d betűvel foglalja össze, mi történik a második és a harmadik lépcső között: felfedezés, megkülönböztetés, lepárlás, átadás. Aki tehát reggel átfut húsz hírt, az tájékozódik. Aki kérdéssel indul, eldobja a húszból a tizenhatot, a maradékot egymásnak feszíti, és leírja, mire jutott, az OSINT-et csinál.

#kep("/03_KEPEK_RENDEREK/fotok/kioszk.jpg", 126mm, "1.2", [Újságárus Athénban. Évszázadokig ez volt a nyílt forrás: néhány pénzérme, és bárkié.], vag: 67.5mm)

Az amerikai törvény 2006 óta nagyjából ugyanezt mondja, csak hivatalosabban: nyilvánosan elérhető információból készül, időben jut el a megfelelő emberekhez, és meghatározott kérdésre felel~#hiv(87). A 2024-⁠es amerikai stratégia hozzátette a #emph[kereskedelmileg elérhető] adatot is, vagyis azt, amit pénzért bárki megvehet~#hiv(96).

== Mi számít nyíltnak?

A legtisztább mércét nem katonák, hanem jogászok adták. Az ENSZ emberi jogi hivatala és a Berkeley Egyetem közös jegyzőkönyve szerint nyílt az, amit a közönség bármely tagja #emph[megfigyelhet, megvásárolhat vagy kikérhet], különleges jogállás és jogosulatlan hozzáférés nélkül~#hiv(98).

Három ige, három ajtó. Megfigyelni lehet az utcát, a honlapot, a hajók jeleit, a holdfogyatkozást. Megvásárolni a napilapot, a cégkivonatot, a műholdfelvételt. Kikérni a közérdekű adatot egy hivataltól, a kötetet egy könyvtártól. Mindhárom ajtó nyitva áll, csak a harmadiknál várni kell.

Nem nyílt forrás a feltört postafiók, a kicsalt jelszó, az álnéven kapott meghívó egy zárt csoportba, a lehallgatott beszélgetés. A határon vannak a kiszivárgott iratok. Ha egy adattömeg már kint van a hálón, meg lehet nézni, de aki használja, az valaki más törvénysértésének az eredményével dolgozik, és ezt nem hallgathatja el sem magának, sem az olvasójának. Az ötödik és a hatodik fejezet erről szól.

#kep("/03_KEPEK_RENDEREK/fotok/kartoteka.jpg", 88.5mm, "1.3", [Kártyaosztály a washingtoni Kongresszusi Könyvtárban. A nyílt tudásnak előbb katalógus kell, aztán lehet keresni benne.])

== Kik csinálják?

A közegészségügy betegségek hírét figyeli a világ helyi újságjaiban. A biztosító megnézi, volt-⁠e jégeső aznap abban a faluban. Halászati felügyelők hajójeleket vetnek össze műholdképpel. Újságírók cégjegyzékekből rajzolják föl, kié egy raktár. Emberi jogi szervezetek videókról döntik el, hol és mikor készültek. Nyomozók egy kép hátterében álló sörösdoboz alapján szűkítik az országot. Hadseregek és hírszerzők mindezt együtt.

A katonai és a polgári használat között nagyobb a különbség a célban, mint a módszerben. Ez a könyv a közös részt tanítja: azt, amitől egy válasz megáll a lábán, akárki kérdezte.

== Mire jó, és mire nem

A nyílt forrás ott erős, ahol az eseménynek nyoma marad: épület, hajó, szerződés, robbanás, tömeg. Gyenge ott, ahol csak a fejekben történik valami. Azt, hogy egy csapat elindult, sokszor látni; azt, hogy miért, ritkán. A szándékra mindig csak következtetünk.

Van egy másik korlátja is. Amihez olcsón hozzá lehet férni, abba olcsón bele is lehet nyúlni. Hamis fényképet föltenni annyiba kerül, mint igazit. Egy tapasztalt elemző, Arthur Hulnick már 2002-⁠ben arra figyelmeztetett, hogy a nyílt forrás nem ingyen ebéd: a mennyisége elboríthat, a szerkesztője félrevezethet, és aki belőle él, elszokhat attól, hogy maga nézzen utána~#hiv(58).

Ezért a mesterség nagyobbik fele ellenőrzés. A gyűjtést egy délután meg lehet tanulni. Azt, hogy mikor ne higgyünk a saját találatunknak, jóval hosszabb idő.

#place.flush()
#biz((("1.1", [OSINT az, amit egy kérdés miatt, nyilvánosan elérhető forrásból gyűjtöttek, megrostáltak és átadtak.]), ("1.2", [Nyílt az a forrás, amelyet bárki megfigyelhet, megvásárolhat vagy kikérhet jogosulatlan hozzáférés nélkül.]), ("1.3", [A hírolvasás önmagában még nem OSINT.]),), (("1.4", [A munka nagyobbik része nem a gyűjtés, hanem az ellenőrzés.]),), (("1.5", [Hová tartozik a kiszivárgott adat, ha már mindenki látja?]), ("1.6", [Nyílt marad-⁠e a nyílt forrás, ha csak nagyon sok pénzért vehető meg?]),))

#place.flush()
#fejezet(2, "Újságok és rádiók", [1870 augusztusában egy párizsi napilap megírta, merre indult a francia hadsereg. A porosz vezérkar előfizető volt.], c: petrol)
Augusztus 24-⁠én este a porosz főhadiszálláson egy párizsi újságot olvastak. Az állt benne, hogy Mac-Mahon marsall Reimsben van, százötvenezer emberrel. Másnap távirat jött Londonból: a #emph[Le Temps] huszonharmadikai száma szerint a marsall elindult, hogy kiszabadítsa a Metznél bekerített Bazaine-t~#hiv(57).

Helmuth von Moltke vezérkari főnök hadserege ekkor Párizs felé menetelt. Ha a hír igaz, jobbra kell kanyarodni, úttalan erdőkön át, több mint százezer emberrel. Ha nem igaz, a kanyar elveszi a hadjárat lendületét. Moltke kiadta az előkészítő parancsot, és közben lovasságot küldött előre, hogy a saját szemével lássa. Huszonhatodikán a lovasok megtalálták a francia oszlopokat. Egy hét múlva Sedannál a francia császár letette a kardját.

#kep("/02_ILLUSZTRACIOK/sedan.svg", 126.0mm, "2.1", [Az 1870-⁠es sedani hadjárat. A két hír két nap különbséggel érkezett, a lovasság megerősítése a harmadikon.])

#kepalvo("/03_KEPEK_RENDEREK/fotok/moltke.jpg", 68.6mm, "2.2", [Helmuth von Moltke, a porosz vezérkar főnöke, korabeli metszeten.])

A történetet úgy szokás mesélni, hogy egy újságcikk eldöntött egy háborút. A forrás árnyaltabb. Moltke maga írta, hogy #emph[biztos jelzést adó] hír nem volt nála. Volt két nyílt forrás, amely összeillett a térképpel és azzal, ami egy szorult helyzetben lévő kormánytól várható. Ez elég volt a készülődéshez, a cselekvéshez már kellett a lovasság is. Az első nagy OSINT-siker tanulsága tehát mindjárt az ellenőrzésről szól.

== Gyászjelentések és ranglisták

A két világháború között egy német újságíró, Berthold Jacob a hadsereg titkait helyi lapokból rakta össze: kinevezésekből, esküvői hírekből, gyászjelentésekből. 1936-⁠ban Párizsban könyvben adta ki a német hadsereg teljes tiszti ranglistáját, a parancsnokok nevével~#hiv(63).

Sok könyvben olvasható, hogy ezért rabolta el a Gestapo, és amikor megkérdezték, ki árulta el neki mindezt, azt felelte: önök, az újságjaikban. A dátumok ezt nem engedik. Jacobot 1935 márciusában csalták Bázelbe és hurcolták át a határon, szeptemberben a svájci tiltakozás miatt visszaadták, a ranglista pedig csak a következő évben jelent meg. A módszer valódi, a jelenetet utólag tették hozzá. Az ilyen történeteket minden szakma kedveli, és éppen ezért kell őket ugyanúgy ellenőrizni, mint az ellenség híreit.

Hasonló munkát végeztek az amerikaiak is. William Donovan, a háborús hírszerző hivatal, az OSS egykori vezetője 1946-⁠ban rádióbeszédben mondta el, hogy a közgazdászaik a német lapokban közölt tiszti gyászjelentésekből becsülték meg a német hadsereg és ipar erejét~#hiv(29).

#kep("/03_KEPEK_RENDEREK/fotok/donovan.jpg", 126mm, "2.3", [William Donovan (balra) 1945 körül. A gyászjelentések olvasását ő mondta el a nyilvánosságnak.], vag: 71.3mm)

== A hallgatózó kastély

A rádió új helyzetet teremtett. Az ellenség naponta, több nyelven, ingyen beszélt. 1939-⁠ben a BBC figyelőszolgálatot szervezett, először egy worcestershire-i kastélyban, 1943-⁠tól Cavershamben. A háború végére ezer ember ült ott fejhallgatóval, fordítóval és írógéppel, sokan menekültek, akik az anyanyelvükön hallgatták a volt hazájukat~#hiv(12).

#kep("/03_KEPEK_RENDEREK/fotok/caversham.jpg", 126mm, "2.4", [Caversham Park Reading mellett. 1943-⁠tól 2018-⁠ig innen figyelte a BBC a világ adásait.], vag: 71.3mm)

Az amerikaiak 1941 elején indították a saját szolgálatukat. December 6-⁠án a japán adásokról szóló elemzésük megállapította, hogy a tokiói rádió hangja #emph[még dacosabb és ellenségesebb] lett, és a korábbi feszült időszakokkal ellentétben nem beszél békéről~#hiv(81). Másnap reggel támadták meg Pearl Harbort. Az elemzés pontos volt, csak éppen semmit nem lehetett kiolvasni belőle arról, hol és mikor.

#kep("/03_KEPEK_RENDEREK/fotok/rovidhullam.jpg", 126mm, "2.5", [Rövidhullámú adóállomás Finnországban, 1954. Amit egy ilyen torony kisugároz, azt a fél világ hallja.], vag: 71.3mm)

Magyarországon a Távirati Irodának volt saját rádiófigyelő osztálya. A lehallgatott külföldi adások gépelt szövegéből 1942 márciusától maradt fenn anyag a levéltárban~#hiv(50).

#kepalvo("/03_KEPEK_RENDEREK/fotok/iranymero.jpg", 68.6mm, "2.6", [Rádió-iránymérő a Belfast cirkálón. Az adó helyét akkor is elárulja, ha a szöveget nem értjük.])

== Amikor a hallgatás beszél

A hiány is adat. Georgij Fljorov szovjet fizikus 1942-⁠ben azt vette észre, hogy a nyugati folyóiratokból eltűnt a maghasadás. Akik korábban havonta közöltek róla, egyszerre mind elhallgattak. Áprilisban levelet írt Sztálinnak: a csend azt jelenti, hogy titkos munka folyik, és sietni kell~#hiv(54).

Ugyanez fordítva is megtörtént. 1944 márciusában egy amerikai tudományos-fantasztikus magazin elbeszélést közölt egy uránbombáról, meglepő részletekkel~#hiv(19). Az elhárítás nyomozni kezdett az író, a szerkesztő és a barátaik után. Kiderült, hogy a szerkesztő nem titkos szakfolyóiratokból adott anyagot az írónak. A nyomozók egy nyitott könyvtár eredményét nézték szivárgásnak.

== Fedőnevek a rejtvényben

1944 májusában a #emph[Daily Telegraph] keresztrejtvényeiben egymás után bukkantak föl a normandiai partraszállás fedőnevei: #emph[Utah], #emph[Omaha], #emph[Overlord], #emph[Mulberry], végül június 1-⁠jén #emph[Neptune]. A rejtvényeket egy iskolaigazgató, Leonard Dawe készítette. Letartóztatták, kihallgatták, és nem találtak semmit. A hivatalos magyarázat a véletlen lett.

#kep("/03_KEPEK_RENDEREK/fotok/omaha.jpg", 126mm, "2.7", [Az Arkansas csatahajó az Omaha-partot lövi 1944. június 6-⁠án. A part fedőneve két héttel korábban rejtvényben állt.], vag: 72.4mm)

Negyven évvel később egy egykori diák, Ronald French elmondta, hogy az igazgató a tanulókkal töltette ki az üres rácsot, ők pedig az iskola melletti katonai táborban hallották ezeket a szavakat. Kém tehát nem volt, szivárgás viszont igen. Azóta ezt is vitatják, mert egyetlen bizonyítéka az emlékezés. A mintát mindenki jól látta, a magyarázat háromszor változott. Ez a különbség, minta és magyarázat között, végigkíséri a könyvet.

#place.flush()
#biz((("2.1", [Moltkéhoz 1870. augusztus 24–25-⁠én sajtóhírek jutottak el Mac-Mahon seregéről, és a kanyart előkészítette, mielőtt a lovassága megerősítette volna.]), ("2.2", [A BBC 1939-⁠től, az Egyesült Államok 1941-⁠től rendszeresen figyelte az idegen rádiókat.]), ("2.3", [Berthold Jacob elrablása megelőzte a híres ranglista megjelenését.]),), (("2.4", [A gyászjelentések olvasása a második világháborúban több hadseregnél is bevett módszer volt.]),), (("2.5", [Mennyit ért volna Moltke a sajtóhírekkel lovasság nélkül?]), ("2.6", [Hogyan kerültek a fedőnevek a rejtvénybe?]),))

#place.flush()
#fejezet(3, "Nyitott könyv", [1951 nyarán tizenöt egyetemi kutató, köztük vegyész, matematikus és klasszika-filológus, beült egy könyvtárba, és megírta a saját hadsereg titkait.], c: petrol)
A megbízás egyszerű volt: mennyit tudhat meg a Szovjetunió az amerikai haderőről, ha csak azt olvassa, amit bárki elolvashat? Sherman Kent, a CIA becslésekért felelős vezetője a Yale-re vitte a kérdést. A csoport június végén kezdett, szeptember elsejére végzett. Újságokat, kongresszusi jegyzőkönyveket, szakfolyóiratokat és sajtóközleményeket használtak, semmi mást. Az eredmény 627 oldal lett~#hiv(121).

Benne volt a hadosztályok, hajók és repülőezredek jegyzéke, a tartózkodási helyükkel. Benne volt egy becslés az atombombák számáról is. Kent gyorsan átfutotta, és két dolgot mondott a főnökének: nyilvános adatból csaknem hiánytalanul összerakható a haderő rendje, és a munka #emph[valószínűleg nagyjából kilencven százalékban] helyes. A 627 oldalt ezután titokként kezelték.

#kep("/02_ILLUSZTRACIOK/yale.svg", 126.0mm, "3.1", [Ugyanaz az eredmény három mondatban. A szám minden továbbadásnál nagyobb lett, és mindig többre vonatkozott.])

== Hogyan nő meg egy szám?

Néhány héttel később Truman elnök a titkosítás szigorításáról beszélt újságíróknak. A Yale tanulmányára hivatkozott, és azt mondta, hogy #emph[az összes információnk 95 százaléka köztulajdon volt]. Később, ugyanazon a sajtótájékoztatón már azt, hogy #emph[titkos információink 95 százalékát lapok és képes magazinok hozták nyilvánosságra].

A kilencvenből kilencvenöt lett, egy tanulmány pontosságából minden információ, aztán minden titok. A Fehér Háznak tisztázó közleményt kellett kiadnia. Kent később hozzátette azt is, ami az elnök figyelmét elkerülte: az adatok szinte mindegyikét maguk a miniszterek és a hivatalaik hozták nyilvánosságra, hol szándékosan, hol csak úgy. A szám közben elszakadt a mondattól, amelyikben először állt, és azóta magában közlekedik.

#kepalvo("/03_KEPEK_RENDEREK/fotok/truman.jpg", 85.0mm, "3.2", [Harry S. Truman hivatalos arcképe. A sajtótájékoztatóján elhangzott 95 százalék azóta is kering.])

== A nyolcvan százalék

Rokon a története a szakma leghíresebb számának. Sok előadás kezdődik azzal, hogy a hírszerzés nyolcvan, kilencven vagy kilencvenöt százaléka nyílt forrásból származik. A mondat legkorábbi biztos helye 1947. május 1., amikor Hoyt Vandenberg tábornok a szenátus bizottságának azt mondta: a nyílt források azok, amelyekre a hírszerzésnek #emph[nagyjából nyolcvan százalékban támaszkodnia kellene]~#hiv(125).

Kellene. Ez óhaj volt, nem mérés. Azóta sem mérte meg senki úgy, hogy előbb meghatározta volna, mit számol: iratot, bekezdést, költséget vagy eldöntött kérdést. Az 1996-⁠os amerikai kormánybizottság is leírta a 95 százalékot, de csak #emph[egyes területekre, például a gazdasági elemzésre], és ott is becslésként~#hiv(21). Aki tehát százalékot idéz, az többnyire egy tábornok kívánságát vagy egy közgazdász becslését idézi.

== Kik állnak az emelvényen?

A zárt országokról nem jöttek ki számok, de jöttek képek. A Szovjetuniót figyelő elemzők megtanulták olvasni a díszszemlék emelvényét: ki áll a főtitkár mellett, ki csúszott két hellyel kijjebb, ki hiányzik. Számított, hogy a #emph[Pravda] milyen sorrendben írja a neveket, és hogy egy arckép eltűnt-⁠e a hivatal faláról.

#kep("/03_KEPEK_RENDEREK/fotok/mauzoleum.jpg", 126mm, "3.3", [A moszkvai mauzóleum 1957-⁠ben, amikor még két név állt rajta. Sztálin testét 1961-⁠ben vitték ki, a név is eltűnt.], vag: 80.6mm)

Myron Rush, a RAND elemzője a kezdőbetűket figyelte. A szovjet lapok az #emph[első titkár] tisztséget hol kisbetűvel, hol naggyal írták, és Rush ebből következtetett Hruscsov emelkedésére. Igaza lett.

Az ilyen olvasat könnyen átcsap jóslásba. A betű jelenthet hatalomváltást, de jelenthet új olvasószerkesztőt is. Akkor ér valamit, ha több lapban egyszerre változik, és ha a rend, amelyből kilóg, elég szigorú ahhoz, hogy ne lehessen véletlen.

== A csecsemők száma

1976-⁠ban egy huszonöt éves francia, Emmanuel Todd könyvet írt arról, hogy a szovjet birodalom össze fog omlani~#hiv(122). Nem tankokat számolt. Azt vette észre, hogy a szovjet csecsemőhalandóság az 1970-⁠es évek elején #emph[emelkedni] kezdett. Egy ipari országban ez a szám évtizedekig csak csökkenni szokott. A következő szovjet évkönyvekből aztán el is tűnt.

Azt, hogy mikor jön az összeomlás, Todd nem tudhatta, és egyetlen mutatóból senki sem vezethet le egy birodalmat. Az ötlet mégis tankönyvbe való: sokszor az az adat a legbeszédesebb, amelyet senki sem gondolt titoknak, amíg valaki el nem olvasta.

== Két falon át

Közben a rádiók hallgatták egymást. A Szabad Európa Rádió müncheni központjában 1951-⁠től 1993-⁠ig működött magyar figyelőosztály. Naponta gépelték le a budapesti adó műsorát, hogy pontosan idézhessék. 1956 őszén a vidéki szabad adókat is rögzítették. Az anyag ma Budapesten kutatható, a Blinken OSA Archívumban, és több olyan adás szövegét őrzi, amelyből itthon semmi nem maradt~#hiv(126).

#kep("/03_KEPEK_RENDEREK/fotok/biblis.jpg", 126mm, "3.4", [Rövidhullámú antennák Biblisnél. Innen sugározták kelet felé a Szabad Európa Rádió műsorát.], vag: 71.8mm)

#kep("/03_KEPEK_RENDEREK/fotok/kuba.jpg", 126mm, "3.5", [Adlai Stevenson 1962. október 25-⁠én a Biztonsági Tanácsban. A titkos légi felvételek ezen a délutánon nyilvánossá váltak.], vag: 86.7mm)

1962 októberében fordított irányú mozgás történt. Az Egyesült Államok ENSZ-nagykövete a Biztonsági Tanácsban kitette a kubai rakétaállások légi felvételeit. A képeket kémrepülőgép készítette, a módszer titok volt, de a vita eldöntéséhez meg kellett mutatni őket. Attól a naptól egy kormánynak, ha azt akarta, hogy higgyenek neki, egyre gyakrabban kellett képet is mutatnia. Hatvan évvel később a képet már a nézők is meg tudták rendelni.

#place.flush()
#biz((("3.1", [A Yale-en 1951-⁠ben 15 ember nyilvános nyomtatványokból készített 627 oldalas felmérést az amerikai haderőről.]), ("3.2", [A 95 százalék Truman mondata; Kent becslése 90 volt, és a tanulmány pontosságára vonatkozott, nem a nyilvános adatok arányára.]), ("3.3", [A „nyolcvan százalék” Vandenberg 1947-⁠es mondatában kívánság, nem mérés.]),), (("3.4", [Rush és Todd nyílt jelekből helyesen következtetett a szovjet rendszer változásaira.]),), (("3.5", [A hírszerzés hány százaléka származik valóban nyílt forrásból?]), ("3.6", [Meg lehet-⁠e ezt egyáltalán mérni?]),))

#place.flush()
#fejezet(4, "A fordulat", [Húsz év alatt négy dolog lett olcsó: a kép, a tárolás, a keresés és az együttműködés. Együtt új mesterséget csináltak a régiből.], c: petrol)
A kilencvenes évek közepén egy amerikai kormánybizottság rögtönzött próbát tett. Ugyanazt a kérdést megnézték nyílt forrásból is, titkosszolgálati anyagból is. A nyílt anyag jelentős volt, és néhány ponton #emph[részletesebb], mint a titkos. Viszont tovább tartott összeszedni, ellenőrizni kellett, és több olyan részlet hiányzott belőle, amely a döntéshozónak fontos. A bizottság 1996-⁠os jelentése a szolgálatok nyílt adatbázisainak építését #emph[megmagyarázhatatlanul lassúnak] nevezte~#hiv(21).

A próba eredménye ma is érvényes, mindkét fele. A körülmények változtak meg körülötte. 1995 februárjában az elnök rendelettel nyilvánossá tette az 1960-⁠as évek kémműholdjainak felvételeit~#hiv(37). Több mint nyolcszázhatvanezer kép került levéltárba, és bárki megrendelhette. Régészek használták fel elsőként: elszántott utakat, eltűnt falvakat kerestek rajtuk.

A következő tizenöt évben egymás után nyíltak a kapuk. Nem egyetlen találmány volt a fordulat, hanem az, hogy a darabok összeértek.

#kep("/02_ILLUSZTRACIOK/fordulat.svg", 126.0mm, "4.1", [Az összeérő darabok, 1995–2024. Balra a hozzáférés, középen a szabályok, jobbra az esetek.])

== Kép

2005-⁠ben megjelent a Google Earth. Addig egy légi felvételt térképészeti hivataltól kellett kérni, most a konyhaasztalnál lehetett forgatni a földgömböt. 2008-⁠ban az amerikai földtani szolgálat ingyenessé tette a Landsat műholdak 1972 óta gyűlő archívumát~#hiv(131). A magáncég kezelte években egyetlen felvétel ára 4400 dollárig is fölment, és a legjobb esztendőben huszonötezret szállítottak ki. A nyitás után tizenhat hónappal már a milliomodik letöltésnél jártak, 2020 márciusában a százmilliomodiknál~#hiv(123). Olyan kutatások indultak, amelyekre korábban senki nem kapott volna pénzt~#hiv(132). 2014-⁠től az Európai Unió Copernicus programja is ingyen adja a képeit, köztük a felhőn átlátó radarét.

#kep("/03_KEPEK_RENDEREK/fotok/webszerver.jpg", 126mm, "4.2", [Az első webkiszolgáló a genfi CERN kiállításán. 1990 végén még ez volt az egész világháló.], vag: 70.9mm)

== Kamera és közlés

A másik irányból a telefonok jöttek. 2010 körül egy átlagos ember zsebében fényképezőgép, helymeghatározó, óra és adótorony volt egyszerre, és amit fölvett, azt percek alatt ezrek láthatták. A háborúk, árvizek és tüntetések attól kezdve maguktól dokumentálódtak. Nem jól, nem teljesen, és nem elfogulatlanul, de tömegesen.

A RAND kutatói 2018-⁠ban ezért #emph[második nemzedékről] beszéltek~#hiv(128). Az első nemzedék rádiót hallgatott és újságot fordított. A második a közösségi oldalak, térképek és adatbázisok világában dolgozik, ahol nem az a kérdés, hogyan jutunk az anyaghoz, hanem hogy mit kezdünk a sokaságával.

#tabla([Mi változott a két nemzedék között?], ([kérdés], [első nemzedék], [második nemzedék],), (([miből él], [rádió, újság, szakfolyóirat], [közösségi oldal, műhold, adatbázis],), ([mi a szűk hely], [hozzájutni], [kiválogatni és ellenőrizni],), ([ki végzi], [hivatal, egyetem], [bárki, sokszor önkéntes csoport],), ([mennyi idő], [hetek], [órák],), ([fő veszély], [a cenzor, aki szerkeszti], [az álhír, amely annak látszik, aminek nem],),), (26.40, 42.37, 57.23,), egyben: true)

== Akik nem kértek engedélyt

2012-⁠ben Eliot Higgins, egy állását vesztett angol irodai dolgozó a szíriai háború videóit kezdte nézni otthon, miközben a gyerekére vigyázott. Fegyvereket azonosított, rakétadarabok számait vetette össze kézikönyvekkel, és közben megtanulta, hol lehet egy domb gerince alapján megtalálni egy falut. 2014. július 14-⁠én elindította a Bellingcat nevű oldalt~#hiv(52). Három nappal később lelőtték a maláj utasszállítót Kelet-Ukrajna fölött, és a kis csoport hetek alatt végigkövette a rakétakilövő útját nyilvános fényképeken. A huszonharmadik fejezet erről szól.

#kep("/03_KEPEK_RENDEREK/fotok/higgins.jpg", 126mm, "4.3", [Eliot Higgins, a Bellingcat alapítója egy berlini beszélgetésen.], vag: 81.0mm)

A példa ragadós volt. Nagy lapok, a BBC, a #emph[New York Times], emberi jogi szervezetek és egyetemek alakítottak ilyen műhelyt. Az eszközök ugyanazok, a munkarend is: nyilvános anyag, közös jegyzet, és minden lépés leírva, hogy más is végigcsinálhassa.

Ez az utolsó elem az igazi újítás. A titkosszolgálat annyit mondhat: #emph[higgyék el, nekünk van bizonyítékunk]. A nyílt forrású vizsgálat azt mondja: #emph[itt a link, nézzék meg önök is]. Aki ezt a mondatot kimondja, vállalja, hogy hibán is rajtakaphatják.

== Amikor a hivatal utánaindult

A szolgálatok lassabban mozdultak. A rádiófigyelők amerikai hivatalát 2005-⁠ben nyílt forrású központtá szervezték át, 2015-⁠ben ez beolvadt a CIA új részlegébe. 2006-⁠ban törvény mondta ki, mi az OSINT. 2024-⁠ben a hírszerző közösség közös stratégiát adott ki, amelynek alcíme szerint a nyílt forrás az, amelyhez #emph[először] kell nyúlni~#hiv(96). Huszonnyolc évvel a kormánybizottság figyelmeztetése után.

A gyorsaságnak ára van. Ahol percek alatt lehet közölni, ott percek alatt lehet tévedni is. És ahol mindenki filmez, ott az is rajta lesz a képen, aki nem akart. A következő két fejezet ezért nem eszközökről szól, hanem korlátokról: arról, amit a törvény tilt, és arról, amit a törvény megenged, de nem kellene.

#place.flush()
#biz((("4.1", [Az Egyesült Államok 1995-⁠ben nyilvánossá tette az első kémműholdak képeit, 2008-⁠ban ingyenessé a Landsat archívumát.]), ("4.2", [A Google Earth 2005-⁠ben jelent meg.]), ("4.3", [A Bellingcat 2014. július 14-⁠én indult, három nappal az MH17 lelövése előtt.]),), (("4.4", [A fordulatot nem egyetlen eszköz, hanem az olcsó kép, tárolás, keresés és együttműködés találkozása hozta.]),), (("4.5", [Megmarad-⁠e a nyitottság, ha a közösségi oldalak és a képszolgáltatók sorra bezárják vagy megdrágítják a hozzáférést?]),))

#place.flush()
#fejezet(5, "A törvény", [Amit mindenki láthat, azt nem mindenki használhatja mindenre. A határ nem a képernyőn húzódik, hanem abban, mit csinálunk vele.], c: petrol)
Vegyünk egy hétköznapi helyzetet. Egy ismerős ismerőse a közösségi oldalán nyaralási képeket tesz közzé, és mindenki láthatja őket. Megnézni szabad. Elmenteni és egy táblázatba írni, mikor nincs otthon, már adatkezelés. Elküldeni valakinek, aki haragszik rá, lehet bűncselekmény is. A kép végig ugyanaz maradt, és végig nyilvános volt.

Ez a fejezet a magyar és az uniós szabályok vázlata a kézirat lezárásakor, 2026 decemberében. Tájékoztat, tanácsot nem ad. Más országban más törvény él, és aki határon átnyúló ügyön dolgozik, annak többet kell figyelembe vennie.

#kep("/02_ILLUSZTRACIOK/jogfa.svg", 126.0mm, "5.1", [Négy kérdés, ebben a sorrendben. Ha valamelyiknél megakadunk, nem a gyorsabb út a megoldás, hanem az ügyvéd.])

== Hogyan jutottam hozzá?

Az első kérdés a hozzáférésé. A büntető törvénykönyv bünteti azt, aki információs rendszerbe #emph[jogosulatlanul belép], akár úgy, hogy a jelszót megkerüli, akár úgy, hogy a jogosultságát túllépi; ez a 423. szakasz~#hiv(4). Nem számít, hogy a jelszó #emph[1234] volt. Az sem, hogy az ajtó résnyire nyitva maradt, ha látszott rajta, hogy zárva kellene lennie.

A 422. szakasz a tiltott adatszerzésé: más levelének, üzenetének kifürkészése, titkos megfigyelés, lehallgatás, akár három év szabadságvesztéssel. A 422\/A. szakasz külön szól a drónról, amellyel valaki engedély nélkül lakást vagy bekerített helyet vesz fel.

#kep("/03_KEPEK_RENDEREK/fotok/strasbourg.jpg", 126mm, "5.2", [Az Emberi Jogok Európai Bíróságának tárgyalóterme Strasbourgban. A magánélet és a véleményszabadság határát sokszor itt húzzák meg.], vag: 61.6mm)

== Kiről szól?

A második kérdés: van-⁠e benne ember. Az általános adatvédelmi rendelet szerint személyes adat minden, ami alapján valaki azonosítható: név, arc, rendszám, útvonal, egy becenév a többivel együtt~#hiv(8). A rendelet nem ismer olyan kivételt, hogy #emph[de hát fönt volt a hálón]. A nyilvános adat is személyes adat.

Aki ilyet gyűjt, annak jogalap kell. Magánszemély puszta otthoni kíváncsiságára a rendelet nem vonatkozik, a rendszeres gyűjtésre és a közlésre igen. Szervezetnél többnyire a #emph[jogos érdek] jön szóba, vagyis mérlegelni kell: mi fontosabb, a cél vagy az érintett nyugalma. Újságírásra, tudományos kutatásra és levéltárra külön szabályok vannak, de azok sem korlátlanok.

Különösen védett az, ami egészségről, vallásról, politikai véleményről, származásról vagy szexuális életről szól. Ilyet akkor szabad használni, ha az érintett #emph[maga, egyértelműen] hozta nyilvánosságra. Az, hogy a szomszédja írta ki, nem elég.

A büntetőjog itt is ott van a háttérben. Aki személyes adattal haszonszerzésért vagy jelentős érdeksérelmet okozva él vissza, a 219. szakaszba ütközik; aki valakit rendszeresen háborgat, a 222-⁠be.

== Kié a kép?

A harmadik kérdés a tulajdonosé. A fénykép szerzői mű, akkor is, ha telefonnal készült, és akkor is, ha a készítője mindenkinek megmutatta. Idézni szabad belőle, a forrás megjelölésével, a cél által indokolt terjedelemben~#hiv(2). A szabadon felhasználható képek a licencükben mondják meg, mit kérnek cserébe, többnyire a szerző nevét. Szövegek és képek gépi elemzésére külön kivétel van, ha az oldalhoz jogszerűen fértünk hozzá, és a tulajdonosa nem tiltakozott.

A képen látható emberé egy másik jog. A polgári törvénykönyv szerint a képmás elkészítéséhez és közléséhez az érintett hozzájárulása kell, kivéve tömegfelvételnél és közszereplő nyilvános szereplésénél~#hiv(5).

== Mit teszek vele?

Az utolsó kérdés a legnehezebb. Ugyanaz az adat az egyik kézben cikk, a másikban zsarolás.

#kepalvo("/03_KEPEK_RENDEREK/fotok/arcfel.jpg", 59.3mm, "5.3", [Tábla egy londoni telefonfülkén: élő arcfelismerés működik. Az emberek többsége elsétál mellette.])

Jó példa erre az arcfelismerés. Egy amerikai cég nyilvános oldalakról összeszedett több tízmilliárd arcképet, és keresőt épített belőle a rendőrségeknek. Minden egyes kép nyilvános volt. Több európai hatóság mégis tízmilliós bírságot szabott ki, az unió mesterséges intelligenciáról szóló rendelete pedig 2025 februárja óta kifejezetten tiltja, hogy valaki válogatás nélkül szedjen össze arcképeket ilyen célra~#hiv(9).

A lekérdezés maga is vitatott. Az amerikai #emph[hiQ]-ügyben a bíróság 2022-⁠ben úgy látta, hogy nyilvános oldal gépi letöltése nem betörés~#hiv(53). Néhány hónappal később ugyanaz a cég mégis veszített, mert megsértette az oldal használati feltételeit. A két ítélet együtt pontos: nem bűncselekmény, de nem is következmény nélküli.

#tabla([Néhány gyakori helyzet, magyar jog szerint, vázlatosan], ([helyzet], [mire figyelj], [hol keresd],), (([nyilvános bejegyzést olvasol], [általában szabad], [–],), ([rendszeresen gyűjtöd valakiről], [adatkezelés, jogalap kell], [GDPR 6. cikk],), ([arcot közölsz a hozzájárulása nélkül], [csak tömeg vagy közszereplés], [Ptk. 2:48. §],), ([megkerülsz egy jelszót], [bűncselekmény], [Btk. 423. §],), ([drónnal kertet filmezel], [elzárás, közlésnél több], [Btk. 422\/A. §],), ([hivataltól adatot kérsz], [bárkinek joga van], [Infotv. 26–29. §],), ([idézel egy cikkből], [forrással, indokolt terjedelemben], [Szjt. 34. §],),), (50.46, 47.40, 28.14,), egyben: true)

== A másik irány

A törvény nem csak tilt, hanem nyit is. Magyarországon bárki, indoklás nélkül kérhet közérdekű adatot egy közfeladatot ellátó szervtől, szóban, írásban vagy elektronikusan. Tizenöt napon belül választ kell kapnia, és ez a határidő egyszer hosszabbítható~#hiv(3). Ez az eljárás az egész könyv egyik legerősebb eszköze, a harmincadik fejezet egyik feladata.

A nyitottság azonban vissza is fordulhat. Az unió 2018-⁠ban előírta, hogy a cégek valódi tulajdonosait bárki megnézhesse. 2022 novemberében az Európai Bíróság ezt érvénytelennek mondta ki, mert túlzott beavatkozás a magánéletbe~#hiv(10). Több ország napokon belül lekapcsolta a nyilvántartását. Aki tegnap még ingyen kereste a tulajdonost, annak ma jogos érdeket kell igazolnia. A nyílt forrás határa a parlamentekben és a bíróságokon is változik, nem csak a képernyőn.

Az állam nyílt forrású munkáját Magyarországon a nemzetbiztonsági törvény rendezi: a Nemzeti Információs Központ külön szervezetet tart fenn erre, és a szolgálatok nyílt forrásból is gyűjthetnek adatot~#hiv(1). Rájuk más szabályok vonatkoznak, mint az olvasóra. Az ő lehetőségeik nem adnak felmentést senki másnak.

#place.flush()
#biz((("5.1", [A nyilvánosan elérhető személyes adat is személyes adat, a kezeléséhez jogalap kell.]), ("5.2", [Jelszó megkerülése akkor is bűncselekmény, ha könnyű volt.]), ("5.3", [Magyarországon bárki kérhet közérdekű adatot, a válasz határideje 15 nap, egyszer meghosszabbítható.]), ("5.4", [Az Európai Bíróság 2022-⁠ben érvénytelenítette a tényleges tulajdonosok adatainak általános nyilvánosságát.]),), (("5.5", [A nyilvános oldalak gépi letöltése önmagában többnyire nem bűncselekmény, de szerződésszegés lehet.]),), (("5.6", [Hol húzódik a jogos érdek határa egy önkéntes vizsgálónál?]), ("5.7", [Hogyan ítélik meg az új tilalmakat a bíróságok?]),))

#place.flush()
#fejezet(6, "Az ember a kép mögött", [2013 áprilisában több ezer jó szándékú ember nyomozott együtt a hálón. Megtaláltak egy nevet. Rossz név volt.], c: petrol)
A bostoni maraton céljánál 2013. április 15-⁠én két bomba robbant. Másnap a Reddit oldalán külön fórum nyílt, ahol önkéntesek a helyszíni fényképeket nagyították: ki visz hátizsákot, ki néz félre. Néhány nap alatt több ezren csatlakoztak~#hiv(112).

Az FBI tizennyolcadikán közzétette két gyanúsított képét. Valaki hasonlóságot vélt fölfedezni az egyikük és Sunil Tripathi között. Tripathi huszonkét éves egyetemista volt, egy hónapja eltűnt, a családja külön oldalon kereste. A név éjszaka bejárta a világot. A család dühös üzeneteket kapott, tévések hívták őket hajnalban. Reggelre kiderült, hogy a tettesek mások. Tripathit néhány nap múlva holtan találták meg. A bomba előtt egy hónappal halt meg.

#kep("/03_KEPEK_RENDEREK/fotok/boston.jpg", 85.6mm, "6.1", [Virágok és futócipők a bostoni Copley téren 2013 nyarán.])

A fórum résztvevői segíteni akartak. Nem törvényt szegtek, hanem egy lépést hagytak ki: nem kérdezték meg, mi történik, #emph[ha tévednek]. Ugyanazon a héten egy New York-i napilap a címlapján mutatott két fiatalembert, akiknek semmi közük nem volt a merénylethez. A hibát tehát nem az amatőrség okozta.

== Két mérleg

A Berkeley-jegyzőkönyv külön sorolja fel a szakmai, a módszertani és az etikai elveket~#hiv(98). Az etikaiak közt első helyen áll a méltóság, utána az alázat, a befogadás, a függetlenség és az átláthatóság. Szép szavak, de a gyakorlatban két kérdéssé egyszerűsödnek: mennyire fontos ez a köznek, és mekkora kárt okozhat a közlés?

#kep("/02_ILLUSZTRACIOK/karmatrix.svg", 126.0mm, "6.2", [Közérdek és lehetséges kár. A példák nem ítéletek, csak kiindulópontok a mérlegeléshez.])

A táblázat két sarka könnyű. Egy közbeszerzésen nyertes cég tulajdonosa közügy, és nem kerül veszélybe attól, hogy leírják. Valakinek a napi útvonala puszta kíváncsiságból senkire nem tartozik. A munka a kettő között van, és ott három mozdulat segít: kitakarni, megkérdezni, átadni. Kitakarni azt, aki véletlenül került a képre. Megkérdezni azt, akiről szól. Átadni a nyomozónak vagy az orvosnak azt, amit nem nekünk kell nyilvánosságra hozni.

== A név a legutolsó lépés

Az azonosításnak fokozatai vannak, és mindegyik külön döntést kér. #emph[Egy férfi], #emph[egy katona], #emph[ennek az egységnek a katonája], #emph[ez a katona], és végül a név. A legtöbb közügyhöz elég a harmadik fok. A vizsgálat, amely egy egység felelősségét bizonyítja, semmit nem veszít azzal, hogy a közlegény nevét nem írja ki.

Ahol a név is számít, ott két független, egymástól különböző fajta bizonyíték kell. A hasonló arc egy bizonyíték, és gyenge. Az arcok és a nevek is ismétlődnek. A gépi arcfelismerés találatai #emph[jelöltek], és ugyanazt a kezelést kérik, mint egy névtelen bejelentés.

#lepesek([Mielőtt leírsz egy nevet], ([Kell-e a név ahhoz, hogy a kérdésre válaszolj?], [Van-e két független, más fajta bizonyítékod?], [Megpróbáltad-e bebizonyítani, hogy valaki más az?], [Megkérdezted-e az érintettet, és leírtad-e, mit felelt?], [Mi történik vele, ha igazad van?], [Mi történik vele, ha tévedsz, és hogyan hozod helyre?],))

== Az egyenlőtlen kockázat

A vizsgáló rendszerint otthon ül. Akik a videót fölvették, nem. Ha egy cikk megírja, hogy a felvétel egy adott ház harmadik emeletéről készült, a házban lakókat is megtalálhatják. A tapasztalt műhelyek ezért a legfontosabb bizonyítékot néha nem közlik, csak annyit írnak, hogy van, és ki kérheti el. A hiányt ilyenkor meg kell nevezni: #emph[tudjuk, honnan készült, és nem írjuk le, miért nem mondjuk meg].

Gyerek képe, áldozat arca, sebesült teste külön szabály alá esik: alapesetben nem közöljük. Aki elhagyja a kitakarást, annak kell megindokolnia, nem annak, aki kéri.

== Aki nézi

Egy háborús felvételt sokszor kell lejátszani, kockánként, hanggal és hang nélkül. Az emberi jogi szervezetek tapasztalata szerint ez azokat is megviseli, akik biztonságban ülnek ezer kilométerre. A jegyzőkönyv ezért a kutató védelmét is előírja~#hiv(98). Néhány bevált fogás: hang nélkül kezdeni, kicsiben nézni, a munkatársakat előre figyelmeztetni, nem este dolgozni vele, és beszélni róla. Nem az az erős, aki mindent megnéz.

== Miért éri meg?

2017\. augusztus 15-⁠én a Nemzetközi Büntetőbíróság elfogatóparancsot adott ki Mahmúd al-Werfalli líbiai parancsnok ellen, harminchárom ember megöléséért~#hiv(90). A parancs hét videóra hivatkozott, amelyek a közösségi oldalakon terjedtek. Olyan emberek mentették el és ellenőrizték őket, akiknek nem volt nyomozói igazolványuk. A felvételek nagy része azóta lekerült a hálóról, a mentések megmaradtak.

A fejezet két története ugyanazzal az eszköztárral dolgozott. Az egyikben egy ártatlan ember családja fizetett, a másikban harminchárom halott kapott ügyszámot. A különbséget az a néhány óra tette, amelyet valaki rászánt arra, hogy maga ellen bizonyítson.

#place.flush()
#biz((("6.1", [A 2013-⁠as bostoni merénylet után az internetes nyomozás Sunil Tripathit tévesen nevezte meg, ő egy hónappal korábban meghalt.]), ("6.2", [A Nemzetközi Büntetőbíróság 2017-⁠ben közösségi oldalakon terjedő videókra is alapozott elfogatóparancsot.]), ("6.3", [A Berkeley-jegyzőkönyv az áldozatok mellett a vizsgáló védelmét is előírja.]),), (("6.4", [A legtöbb közérdekű kérdéshez nem kell magánember neve.]),), (("6.5", [Mikor erősebb a közérdek a magánéletnél, és ki döntheti el?]), ("6.6", [Meddig maradhat fönn egy téves megnevezés, ha a cáfolatot kevesebben olvassák?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Második rész], [Módszer], 2, cinober, ((7, [A kérdés]), (8, [Gyűjtés és saját biztonság]), (9, [Megőrzés]), (10, [Forrás és állítás]), (11, [Keresés]), (12, [Elemzés]), (13, [Jelentés]),))

#fejezet(7, "A kérdés", [„Nézz utána ennek a cégnek!” Így kezdődik a legtöbb fölösleges munka.], c: cinober)
A megbízó türelmetlen, a kolléga szorgalmas. Két nap múlva kész a húsz oldal a cégről: mikor alapították, hány telephelye van, ki vezeti. A megbízó belelapoz, és azt mondja: #emph[jó, jó, de ki döntött a tavalyi szerződésről?]

A húsz oldalban minden igaz volt, csak éppen senki nem kérdezte. A rossz kezdés azért drága, mert a gyűjtés sosem fogy el magától. A háló mindig ad még valamit, és minden új találat haladásnak érződik.

== Mitől jó egy kérdés?

A jó kérdésre lehet rossz választ adni. A #emph[nézz utána] mondatra nem lehet, ezért nem is kérdés. Négy próbát érdemes kiállnia a keresés előtt.

Van-⁠e benne #emph[ki, mit, hol, mikor]? Eldönthető-⁠e nyílt forrásból legalább részben? Más lesz-⁠e valamilyen döntés attól, ha a válasz igen, mint ha nem? És meg tudjuk-⁠e mondani előre, milyen adat győzne meg minket arról, hogy tévedünk?

#tabla([Ugyanaz a kíváncsiság, használható alakban], ([homályos], [megválaszolható],), (([Nézz utána ennek a cégnek!], [Kié ma a Raktár Kft., és ki írta alá a szerződést?],), ([Igaz ez a videó?], [Ezen a hídon készült-⁠e, és az idei árvíz idején?],), ([Mi van a határon?], [Nőtt-⁠e a kikötőben álló teherautók száma október óta?],), ([Megbízható ez az ember?], [Dolgozott-⁠e 2015 és 2019 közt azon az egyetemen?],), ([Lesz-⁠e baj?], [Mekkora eséllyel zárják be az átkelőt márciusig?],),), (47.19, 78.81,), egyben: true)

A harmadik próba a legkegyetlenebb. Ha a megbízó igennél és nemnél is ugyanazt tenné, akkor a munka elmaradhat. Ezt az elején kell megkérdezni, mert a végén már udvariatlanság.

== A kör, amely nem kör

A tankönyvek körnek rajzolják a munkát, és tanításhoz ez jó is.

#kep("/02_ILLUSZTRACIOK/kor.svg", 126.0mm, "7.1", [A munka hét állomása. A nyilak a rendet mutatják, a valóságban sokszor kell egyet-kettőt visszalépni.])

A valóságban a harmadik mentésnél kiderül, hogy rossz a kérdés, a jelentés közben, hogy hiányzik egy dátum. A kör akkor segít, ha tudjuk, éppen melyik állomáson vagyunk. A legtöbb baj abból származik, hogy valaki gyűjtés közben már elemez, elemzés közben még gyűjt, és a kettő között semmit nem írt le. A napló azért áll középen, mert minden állomás abba ír.

== Bontsd szét!

Nagy kérdésre nem lehet találatot keresni, kicsire igen. Vegyük a leggyakoribbat: terjed egy videó, és azt állítják róla, hogy valami megtörtént valahol. Az #emph[igaz-⁠e] helyett négy külön kérdés van benne, és mindegyiket más dönti el.

#kep("/02_ILLUSZTRACIOK/kerdesfa.svg", 126.0mm, "7.2", [Kérdésfa egy terjedő videóhoz. Az alsó sorban már olyan dolgok állnak, amelyeket meg lehet nézni.])

A fának az a haszna, hogy látszik rajta a hiány. Lehet, hogy a hely biztos, az időpont valószínű, a feltöltő viszont ismeretlen. Ilyenkor nem azt mondjuk, hogy #emph[a videó valószínűleg igaz], hanem azt, hogy melyik ágon meddig jutottunk. Később, ha új adat jön, egyetlen ághoz kell nyúlni, nem az egészhez.

== Írd le, mi cáfolná!

Az ember arra keres bizonyítékot, amit már hisz. A pszichológia ezt megerősítési torzításnak hívja, és a kísérletek szerint okos és képzett emberek ugyanúgy beleesnek~#hiv(92). Akaraterővel nem lehet kikerülni, papírral valamennyire igen.

Gyűjtés előtt írjuk föl egy mondatban: #emph[ha ezt vagy ezt találom, akkor tévedtem]. Ha a kép márciusi, nem lehet lomb a platánokon. Ha a cég valóban raktároz, kell lennie raktárának. Ha a tanú az ötödik emeletről filmezett, látszania kell a szomszéd ház tetejének. Az ilyen mondat olcsó, és gyakran már az első tíz percben eldönti az ügyet.

== Mikor elég?

A gyűjtést három dolog állítja meg tisztességesen. Az idő, amelyet előre rászántunk. A pénz. Vagy az, hogy az utolsó tíz találat már semmit nem változtatott a válaszon. Ha egyik sem áll, folytatni kell. Ha bármelyik igen, akkor írni, és a hiányt is leírni. A spanyolnak külön szava van arra, ami különben történik: #emph[infoxicación], adatmérgezés~#hiv(77).

Van egy negyedik megállás is, amelyről ritkán beszélünk. Amikor kiderül, hogy a kérdésre csak olyan módon lehetne felelni, amelyet a törvény tilt vagy a lelkiismeret nem enged, akkor a helyes válasz ennyi: #emph[nyílt forrásból ez nem dönthető el]. Ez is eredmény, és sokszor többet ér egy ügyes találgatásnál.

#lepesek([Az első húsz perc], ([Írd le egy mondatban, mit akarsz tudni.], [Írd mellé, ki fogja használni, és mit tesz másképp az igen meg a nem után.], [Bontsd három-öt kisebb kérdésre.], [Mindegyikhez írj egy forrásfajtát, amely eldöntheti.], [Írd le, mi cáfolna meg.], [Határozd meg, mikor hagyod abba.], [Csak ezután nyisd meg a keresőt.],))

#place.flush()
#biz((("7.1", [A gyűjtés előtt leírt, eldönthető kérdés rövidíti a munkát, és láthatóvá teszi a hiányt.]), ("7.2", [A megerősítési torzítás képzett embereket is érint.]),), (("7.3", [A legtöbb nagy kérdés három-öt, külön forrásból eldönthető részre bontható.]),), (("7.4", [Mennyit ér a megbízó kérdése, ha már tudja, milyen választ szeretne hallani?]),))

#place.flush()
#fejezet(8, "Gyűjtés és saját biztonság", [Egy futóalkalmazás szép világtérképet készített a felhasználói útvonalaiból. Két hónappal később egy egyetemista titkos támaszpontokat talált rajta.], c: cinober)
A Strava nevű program 2017 novemberében közzétett egy hőtérképet: több mint egymilliárd edzés összes útvonala világított rajta, név nélkül. A nagyvárosok fehéren izzottak. A sivatag sötét volt, benne itt-ott egy-egy apró, szabályos hurok. 2018 januárjában Nathan Ruser ausztrál egyetemista megírta, mik ezek: katonák futottak körbe és körbe a kerítés mentén, bekapcsolt órával~#hiv(113). Némelyik tábor addig semmilyen nyilvános térképen nem szerepelt.

Senki nem hibázott látványosan. A cég névtelenített, a katonák edzettek, a térkép összesített adatot mutatott. A nyom mégis ott volt. A gyűjtőnek ebből két tanulsága van. Az első: mások így árulnak el dolgokat. A második: ő is így fogja.

== Milyen nyomot hagysz?

Minden kattintás két irányba mutat. Amikor megnyitunk egy oldalt, a gazdája naplójába bekerül a hálózati címünk, az időpont, a gépünk típusa, és sokszor az is, honnan jöttünk. Ha egy kis cég honlapját naponta tízszer nézi valaki ugyanabból a szerkesztőségből, azt a cég észre fogja venni.

#kep("/02_ILLUSZTRACIOK/nyom.svg", 126.0mm, "8.1", [Mennyit árulsz el magadról? Balról jobbra egyre többet, és az utolsó két lépés már kapcsolat.])

Ezért érdemes a gyűjtést balról kezdeni. Sokszor elég az archív példány vagy a kereső mentett szövege, és az eredeti oldalt meg sem kell nyitni. Aki belép valahová a saját fiókjával, az már bemutatkozott.

A szakma #emph[passzív] és #emph[aktív] gyűjtést különböztet meg. A passzív csak néz. Az aktív kérdez, kérelmet küld, barátnak jelöl, letapogat egy kiszolgálót. Nyílt forrású munkának az első való. A második lehet jogszerű, de más felkészülést, sokszor engedélyt kér, és a kérdezettet figyelmezteti.

#kep("/03_KEPEK_RENDEREK/fotok/kamerak.jpg", 126mm, "8.2", [Három kamera egy ház sarkán. Aki figyel, azt is figyelik.], vag: 81.0mm)

Az álprofil külön kérdés. Nézelődéshez nem kell, a legtöbb oldal szabályzata tiltja, és abban a pillanatban, amikor valakit rábeszélünk vele valamire, a dolog neve megtévesztés. Ebben a könyvben ezért nincs róla tanács.

== A munkaasztal

A saját biztonság nem kémkellék, hanem háztartás. A legtöbb baj abból lesz, hogy a munka és a magánélet egy böngészőben lakik.

Legyen külön felhasználó vagy legalább külön böngészőprofil a kutatáshoz, amelyben egyetlen személyes fiók sincs bejelentkezve. Legyen rajta minden frissítés. A mentett oldalak kerüljenek külön mappába, a jelszavak jelszókezelőbe, a fontos fiókok mellé második azonosító lépés. Az ismeretlen helyről származó iratot olyan nézőben nyissuk meg, amely nem futtat benne semmit, és soha ne azon a gépen, amelyen a családi képek vannak.

A magánhálózat, közismert rövidítéssel VPN, másik címet mutat a felkeresett oldalnak. Ennyit tud. Nem tesz láthatatlanná, és a szolgáltatója onnantól ugyanúgy láthatja a forgalmat, ahogy addig az internetcég.

Van egy fordított irányú hiba is: amikor mi magunk visszük ki az anyagot. Egy ingyenes fordító, átalakító vagy képjavító oldal mindent megkap, amit feltöltünk rá. A névtelen forrás levelét nem fordíttatjuk le ismeretlen kiszolgálóval.

== Saját képeink

A telefon a fényképbe többnyire beleírja a helyet, az időt és a készülék típusát. A nagy közösségi oldalak feltöltéskor ezt rendszerint eltávolítják, az e-mail és sok más csatorna nem. Mielőtt helyszíni képet küldünk valakinek, nézzük meg a tulajdonságait. És nézzük meg a tükröződéseket is: szemüvegben, kirakatban, kanálban gyakran ott a fényképész.

== Kinek adhatod tovább?

A begyűjtött anyag közös munkában kézről kézre jár, és mindenki mást gondol arról, mennyire titkos. Erre jó a közlekedési lámpa mintájára készült jelölés, a TLP, amelyet számítógépes biztonsági csapatok használnak világszerte~#hiv(41). Egy szó az irat tetején, és nem kell találgatni.

#tabla([A közlekedési lámpa jelölés, 2.0 változat], ([jel], [kinek adható tovább],), (([TLP:RED], [senkinek, csak a megnevezett címzetteké],), ([TLP:AMBER+STRICT], [csak a saját szervezeten belül, akinek kell],), ([TLP:AMBER], [a saját szervezetnek és az ügyfeleinek, akinek kell],), ([TLP:GREEN], [a szakmai közösségnek, nyilvánosan nem],), ([TLP:CLEAR], [bárkinek],),), (38.14, 87.86,), egyben: true)

#lepesek([Mielőtt megnyitod], ([Van-e belőle archív példány vagy keresőmásolat?], [Ki fogja látni, hogy itt jártál, és baj-e?], [Be vagy-e jelentkezve valahová ugyanebben a böngészőben?], [Fájl esetén: kell-e egyáltalán letölteni, és hol nyitod meg?], [Van-e a naplódban sor arról, mit keresel itt?],))

#place.flush()
#biz((("8.1", [A Strava 2017-⁠es hőtérképén katonai létesítmények körvonala is felismerhető volt.]), ("8.2", [Egy megnyitott oldal gazdája látja a látogató hálózati címét és az időpontot.]), ("8.3", [A magánhálózat címet cserél, névtelenséget nem ad.]),), (("8.4", [A legtöbb kutató a saját bejelentkezett fiókjával vagy egy feltöltött fájllal árulja el magát.]),), (("8.5", [Mennyi nyom marad a keresőcégeknél, és meddig őrzik?]),))

#place.flush()
#fejezet(9, "Megőrzés", [Egy honlap, amely 2013-⁠ban még megvolt, tíz évvel később harmincnyolc százalék eséllyel már sehol sem volt.], c: cinober)
Az amerikai Pew kutatóközpont 2024-⁠ben megnézte, mi lett a régi oldalakkal~#hiv(104). A 2013-⁠ban begyűjtött webcímek harmincnyolc százaléka 2023 őszére nem vezetett sehová. A Wikipédia-cikkek felénél több tartalmaz legalább egy halott hivatkozást. Harvardi jogászok korábban azt találták, hogy a legfelsőbb bírósági ítéletekben idézett webcímek fele már nem azt mutatja, amire a bíró hivatkozott~#hiv(134). A tudományos cikkek ötöde is érintett~#hiv(70).

Aki tehát csak a linket írja föl, az egy ajtó címét írta föl, nem azt, ami mögötte volt. Ami vitás, az még gyorsabban tűnik el: a videót a feltöltő törli, az oldal kitiltja, a cég átírja. A mentést ezért nem a végén kell megcsinálni, hanem abban a percben, amikor megláttuk.

== Mit ments el?

A Berkeley-jegyzőkönyv szerint a bírósági használat alapja három dolog: a webcím, az oldal forráskódja és egy kép a teljes oldalról~#hiv(98). Hozzá ajánlja a beágyazott képeket és videókat, a kísérő adatokat, a környezetet, vagyis például a hozzászólásokat, és azt, hogy ki, mikor, milyen géppel gyűjtötte. Végül egy lenyomatot, amellyel később bizonyítható, hogy a fájl azóta nem változott.

#kep("/02_ILLUSZTRACIOK/mentolap.svg", 126.0mm, "9.1", [Mentőlap egy valódi lekérdezésről. Az alsó sorok éppolyan fontosak, mint a fölsők.])

A mentőlapon két sor szokatlan. Az egyik az, hogy #emph[mit állít] az adat, a másik, hogy #emph[mit nem]. Ha ezt mentéskor leírjuk, fél év múlva nem fogunk többet beleolvasni, mint amennyi benne volt.

Az időt mindig egyezményes világidőben írjuk, a helyit zárójelben. A hálón a budapesti hajnal kaliforniai este, és egy óra tévedés egész idővonalakat borít föl.

== A lenyomat

A lenyomat, angolul #emph[hash], egy számítás eredménye. Akármilyen hosszú fájlból mindig ugyanolyan rövid jelsort készít. A legelterjedtebb, az SHA-256 hatvannégy jelet~#hiv(88). Ha a fájlban egyetlen betű megváltozik, a jelsor teljesen más lesz.

#kep("/02_ILLUSZTRACIOK/lavina.svg", 126.0mm, "9.2", [Két mondat, egyetlen számjegy különbséggel. A lenyomatuk 256 bitjéből 115 eltér, nagyjából minden második.])

A lenyomat nem azt mondja meg, hogy a fájl igaz. Azt mondja meg, hogy #emph[ugyanaz]. Ha ma fölírjuk egy videó lenyomatát, és egy év múlva a bíróságon újra kiszámolják, a kettőnek egyeznie kell. Ezt bárki elvégezheti, a gép beépített parancsával is.

Azt, hogy a lenyomat mikor keletkezett, külön kell bizonyítani. Erre valók az időbélyegző szolgáltatók, amelyek aláírják, hogy egy adott jelsort egy adott pillanatban láttak~#hiv(6). Szegényebb, de működő megoldás: elküldeni valakinek levélben, vagy kinyomtatni és keltezve aláírni.

A könyv hátsó előzéke harminchárom ilyen lenyomatot mutat, fejezetenként egyet. Aki megváltoztat egy vesszőt valamelyik fejezet forrásszövegében, annál a négyzet fele átrendeződik.

== Két példány

Az eredeti mentést soha ne nyissuk meg szerkesztésre. Ez a #emph[bizonyítéki példány]: írásvédett helyen, a lenyomatával együtt. Amivel dolgozunk, amit kivágunk, világosítunk, lassítunk, az a #emph[munkapéldány]. Ha a kettő közt valaha vita támad, a bizonyítéki dönt.

A rendőrségi gyakorlatban az irat útját is följegyzik: kitől kihez került, mikor, milyen céllal. Magánkutatónak ennek egyszerűbb változata is elég, egyetlen táblázat: sorszám, webcím, mentés ideje, lenyomat, hol van, ki nyúlt hozzá.

#kepalvo("/03_KEPEK_RENDEREK/fotok/mikrofilm.jpg", 77.4mm, "9.3", [Mikrofilmolvasó. A papír alapú század saját mentési módszere: a lencse mögött ma is olvasható.])

== Az internet könyvtára

1996-⁠ban egy San Franciscó-i alapítvány elkezdte menteni a világhálót. 2025 októberében túllépte az egybillió oldalt. A Wayback Machine nevű keresőjébe beírunk egy címet, és megmutatja, mikor nézett ki hogyan.

#kep("/03_KEPEK_RENDEREK/fotok/iarchive.jpg", 126mm, "9.4", [Az Internet Archive kiszolgálói San Franciscóban, egy volt templom épületében.], vag: 81.0mm)

Pompás eszköz, de olvasni kell tudni. A dátum a webcímben világidő szerinti. Az oldal elemei különböző napokról származhatnak: lehet, hogy a szöveg márciusi, a kép mellette júliusi. Hiányzik belőle, ami belépéshez kötött, és amit a tulajdonosa eltávolíttatott. Ha egy oldal nincs benne, abból nem következik, hogy nem létezett.

Mi magunk is kérhetünk mentést tőle, bármely nyilvános oldalra. Ez azért értékes, mert egy #emph[harmadik fél] tanúsítja, mit látott. A saját képernyőképünket könnyű lenne meghamisítani, az övét jóval nehezebb. Magyar oldalakat az Országos Széchényi Könyvtár webarchívuma is gyűjt.

#lepesek([Mentés öt perc alatt], ([Teljes oldalkép, a webcímmel és az idővel együtt.], [Az oldal mentése fájlba, forráskóddal.], [A képek és videók letöltése az elérhető legnagyobb méretben.], [Kérelem egy nyilvános archívumhoz, és a kapott cím fölírása.], [Lenyomat minden fájlról.], [Egy sor a naplóba: mi ez, honnan, mikor, mire kell.], [Másolat egy másik lemezre.],))

#place.flush()
#biz((("9.1", [A 2013-⁠as webcímek 38 százaléka tíz év múlva elérhetetlen volt.]), ("9.2", [Az SHA-256 lenyomat egyetlen jel változására teljesen megváltozik, és azt igazolja, hogy a fájl azonos, nem azt, hogy igaz.]), ("9.3", [Az archív oldalak elemei különböző időpontokból származhatnak.]),), (("9.4", [Vitatott tartalom gyorsabban tűnik el az átlagosnál.]),), (("9.5", [Mit fogad el egy bíróság tíz év múlva a mai mentésekből?]), ("9.6", [Ki őrzi az archívumot, ha az alapítvány megszűnik?]),))

#place.flush()
#fejezet(10, "Forrás és állítás", [1948\. november 3-⁠án a Chicago Daily Tribune címlapján az állt, hogy Dewey legyőzte Trumant. Az újság tekintélyes volt, a hír hamis.], c: cinober)
A nyomdászok sztrájkja miatt korán volt a lapzárta, minden közvélemény-kutatás Dewey-t mondta, a szerkesztőség pedig megbízott a washingtoni tudósítójában, aki az előző öt választásból négyet eltalált. Százötvenezer példány készült el. Másnap Truman, aki közben megnyerte a választást, egy vonat hátsó peronján föltartotta az újságot, és azóta mindenki ezt a képet ismeri.

#kep("/03_KEPEK_RENDEREK/fotok/dewey.jpg", 111.8mm, "10.1", [Truman elnök a téves címlappal, 1948. november 4-⁠én St. Louisban.])

A #emph[megbízható-⁠e ez az újság] és az #emph[igaz-⁠e ez a cikk] két külön kérdés. A hírszerzés ezt régen szabályba foglalta.

== Két betű, két szám

A brit haditengerészettől származik az a jelölés, amelyet ma a NATO országai és sok rendőrség is használ. A betű a forrást méri, a szám az állítást, és a kettőt külön kell megadni.

#kep("/02_ILLUSZTRACIOK/admiralty.svg", 126.0mm, "10.2", [Az Admiralty-kód. A betűt a forrás múltja adja, a számot az, hogy más forrás mit mond ugyanerről.])

Egy régi, pontos megfigyelő jelenthet hallomásból valamit, amit senki más nem lát: #emph[B5]. Egy ismeretlen új fiók fölrakhat egy videót, amelyet három műholdkép igazol: #emph[F1]. Az utóbbi az erősebb.

A rendszer gyengéje mi vagyunk. Aki egy A jelű forrástól kap hírt, az a számot is hajlamos egyesre állítani, pedig a szám csak más, #emph[független] forrásból jöhet. Ha nincs ilyen, a helyes jel a hatos: nem ítélhető meg. A hatos nem szégyen. Azt jelenti, hogy még dolgozni kell.

#kep("/03_KEPEK_RENDEREK/fotok/titanic.jpg", 79.9mm, "10.3", [„Az elsüllyeszthetetlen hajó.” A Manchester Guardian 1912. április 16-⁠án még a hajótársaság alelnökét idézi. A Titanic huszonnégy órája a tenger fenekén volt.])

A Titanic társaságának alelnöke jó forrásnak látszott, hiszen ki tudná nála jobban? Csakhogy nem volt a hajón, nem volt új híre, és minden érdeke azt kívánta, hogy a hajó ússzon. A közelség az ügyhöz egyszerre ad tudást és okot a szépítésre.

== A visszhang

A leggyakoribb hiba csendes. Valaki összeszámolja, hány helyen olvasta ugyanazt, és ahány hely, annyi megerősítés.

#kep("/02_ILLUSZTRACIOK/visszhang.svg", 126.0mm, "10.4", [Nyolc közlés, egyetlen bejegyzés. A nyilak azt mutatják, ki kitől vette át.])

2002-⁠ben több ország titkosszolgálata tudni vélte, hogy Irak uránt akar venni Nigertől. Az egyik jelentés erősítette a másikat. Valójában ugyanarra a néhány iratra ment vissza mind, és az iratok hamisak voltak. Amikor 2003 márciusában a Nemzetközi Atomenergia-ügynökség végre kézbe vehette őket, a szakértőinek állítólag néhány óra elég volt: rossz dátumok, téves tisztségviselők, a nigeri hivatalok valódi leveleitől elütő forma és aláírás~#hiv(32).

Ugyanebben az ügyben egy másik forrás, a #emph[Curveball] fedőnevű iraki mérnök mozgó fegyverlaborokról beszélt. A német szolgálat hallgatta ki, az amerikaiak csak a kivonatát kapták, és a kivonat több iratban is megjelent, mintha többen mondták volna. A későbbi vizsgálat szerint a szolgálatok gyakorlatilag egyetlen, rossz forrásra építettek~#hiv(118). A férfi 2011-⁠ben nyilvánosan elismerte, hogy hazudott.

A visszhangot apró jelek árulják el. Ugyanaz az elírás. Ugyanúgy levágott kép. Ugyanaz a kerekített szám. Olyan mondat, amelynek a fordítása idegenszerű, mert máshol született. Ha két cikk ugyanazt a #emph[hibát] tartalmazza, akkor nem két forrás.

== Hogyan kérdezzünk egy forrást?

#lepesek([Öt kérdés minden forráshoz], ([Látta, hallotta, olvasta vagy kikövetkeztette?], [Honnan tudhatta egyáltalán?], [Mit nyer vagy veszít azzal, ha elhiszik neki?], [Mit mondott korábban, és bejött-e?], [Ki az, aki tőle függetlenül láthatta ugyanezt?],))

Az utolsó a legfontosabb. Két forrás akkor független, ha az egyik elhallgatása vagy tévedése nem változtatna a másikon. Két szomszéd, aki ugyanazt a robbanást hallotta, független. Két lap, amely ugyanattól a hírügynökségtől vette át, nem az. A különböző #emph[fajta] források a legjobbak: egy szemtanú, egy műholdkép és egy villanyszámla nem beszélhetett össze.

== Olvass oldalra!

A Stanford kutatói negyvenöt embert ültettek ismeretlen honlapok elé: történészeket, egyetemistákat és hivatásos tényellenőröket~#hiv(129). A történészek és a diákok többnyire fölülről lefelé olvastak, megnézték a kinézetet, a szerzőt, az irodalomjegyzéket. A tényellenőrök néhány másodperc után otthagyták az oldalt, és új lapokon azt nézték meg, #emph[mások mit mondanak róla]. Gyorsabban végeztek, és pontosabban ítéltek.

Az ok egyszerű. Egy oldal magáról azt mond, amit akar. Aki a kinézetéből ítél, az a szerkesztőjét dicséri meg. Aki viszont megnézi, ki fizeti, ki idézi és ki vitatja, az kívülről látja, ahogy a házat az utcáról.

#place.flush()
#biz((("10.1", [A forrás megbízhatósága és az állítás hitelessége két külön mérték.]), ("10.2", [Azonos eredetű közlések nem erősítik egymást.]), ("10.3", [A nigeri iratok hamisítványok voltak, az Atomenergia-ügynökség 2003 márciusában ezt jelentette a Biztonsági Tanácsnak.]), ("10.4", [Curveball 2011-⁠ben elismerte, hogy hazudott.]),), (("10.5", [A tényellenőrök módszere, az oldalra olvasás, gyorsabb és pontosabb, mint az oldal belső jegyeinek vizsgálata.]),), (("10.6", [Hogyan mérjük egy névtelen forrás múltját?]), ("10.7", [Mennyit ér két független forrás, ha mindkettőnek ugyanaz az érdeke?]),))

#place.flush()
#fejezet(11, "Keresés", [Robbanás: 2541 találat. Robbanás, raktár: 177. Ammónium-nitrát, kikötő, Bejrút: egyetlen egy.], c: cinober)
A számok a magyar Wikipédia keresőjéből valók, a kézirat zárásakor. Aki az első sornál megáll, az a kétezer-ötszáz cikkből az elsőt olvassa el, és azt gondolja, keresett. A keresés a szűkítés mestersége: minden új szónak ki kell zárnia valamit.

#kep("/02_ILLUSZTRACIOK/tolcser.svg", 126.0mm, "11.1", [Öt lekérdezés, ugyanazon a napon. A jó szó nem több találatot ad, hanem kevesebbet.])

== Gondolj a szerzőre!

A kereső nem a kérdésünkre felel, hanem szavakat keres. Azokat a szavakat kell tehát beírni, amelyeket az használt, aki a keresett oldalt írta. A szemtanú nem azt írja, hogy #emph[detonáció], hanem hogy #emph[kitört az összes ablak]. A mérnök nem azt, hogy #emph[műtrágya], hanem #emph[ammónium-nitrát]. A hivatal #emph[rendkívüli esemény]-ről beszél.

Segít elképzelni a mondatot, amelyben a válasz áll, és azt beírni idézőjelben, a hiányzó résszel együtt. #emph[A raktár tulajdonosa] többet ér, mint a #emph[raktár tulajdonos ki].

#tabla([A leghasznosabb keresőjelek], ([jel], [mit tesz], [példa],), (([idézőjel], [pontosan ezt a szósort], [„rakparti raktár”],), ([kötőjel a szó előtt], [kizár], [jaguár -autó],), ([site:], [egyetlen oldalon belül], [árvíz site:hydroinfo.hu],), ([filetype:], [csak ilyen fájl], [költségvetés filetype:xlsx],), ([OR], [egyik vagy másik], [Kolozsvár OR Cluj],), ([before: after:], [időhatár], [híd after:2024-06-01],), ([intitle:], [a címben álljon], [intitle:jegyzőkönyv],),), (37.45, 41.62, 46.94,), egyben: true)

A jelek keresőnként eltérnek, és időnként megszűnnek. A keresett szó helyére semmi sem lép: ha a tárgyat nem tudjuk megnevezni, az első feladat az, hogy megtanuljuk a nevét. Ehhez kép, szótár vagy szakember kell.

== A szó nyelve

A kérdés nyelve eldönti, kinek a válaszát kapjuk. Aki egy portugál erdőtűzről magyarul keres, az három magyar cikket talál, mind ugyanabból az angol hírből. Portugálul ott a tűzoltóság, a megyei lap és a polgármester. Néhány szót bárki megtanulhat hozzá: a helyi #emph[tűz], a helyi #emph[áldozat], a helyi #emph[polgármester].

A nevek különösen csúszósak. Ugyanazt a zeneszerzőt Csajkovszkijnak, Tchaikovskynak, Tschaikowskinak és Чайковский-nak írják. Kolozsvár Cluj és Klausenburg is. Arab, orosz vagy kínai névnek tucatnyi átírása lehet, és a hivatalos iratban egy tizenharmadik áll. A legjobb ingyenes névszótár a Wikipédia: a cikk mellett ott a lista, hogyan hívják ugyanazt más nyelveken.

== Amit a kereső nem lát

A keresőgép azt ismeri, amihez hivatkozás vezet. Nem látja, ami űrlap mögött van: cégjegyzéket, ingatlan-nyilvántartást, könyvtári katalógust, bírósági ítéletet, menetrendet, levéltárat. Ezek a legjobb források, mert nem azért készültek, hogy meggyőzzenek valakit.

#kep("/03_KEPEK_RENDEREK/fotok/olvasoterem.jpg", 126mm, "11.2", [A British Museum olvasóterme. A keresés előtt itt is katalógus állt, és aki azt nem ismerte, az a könyvet sem találta meg.], vag: 42.9mm)

Itt nem szót keresünk, hanem gazdát. A kérdés így hangzik: #emph[ki köteles ezt fölírni?] A hajót a kikötő, a házat az építési hatóság, a szerződést a közbeszerzési értesítő, a felhőt a meteorológiai állomás, a meccset a jegyzőkönyv. Aki tudja, melyik hivatal melyik fiókja, az már a felénél tart. A könyv #emph[D] függeléke ilyen fiókokat sorol föl.

== Ki rakja sorba?

A találatok sorrendje nem az igazság sorrendje. Számít benne, honnan kérdezünk, mit kerestünk korábban, ki fizetett, és ki írta úgy az oldalát, hogy a gép szeresse. Ezért kell legalább két különböző kereső, és ezért érdemes belenézni a harmadik oldalba is. Képet és arcot nem mindegyik ugyanúgy keres, a tizennegyedik fejezet visszatér erre.

Egyre több kereső kész választ ír a találatok fölé. Ez kényelmes, és néha hibás. Forrásnak nem fogadható el, legföljebb útjelzőnek: a mögötte álló oldalt kell megnyitni, és azt idézni.

== A nulla is találat

#emph[Nem találtam] és #emph[nincs]: két különböző mondat, és az elsőt nagyon könnyű a másodiknak olvasni. Amit nem találtunk, az lehet más néven, más nyelven, papíron, fizetős helyen, vagy valóban sehol.

A különbséget a keresési napló teszi láthatóvá. Fölírjuk, hol, mikor, milyen szavakkal kerestünk, és mennyi jött. #emph[Három cégjegyzékben, négy névváltozatra, 2026. december 28-⁠án nulla találat]: ez már adat. Fél év múlva valaki megismételheti, és ha akkor találat lesz, az is mond valamit.

#lepesek([Keresési terv], ([Írd föl a mondatot, amelyben a válasz állna.], [Szedd össze a tárgy neveit: szakszó, hétköznapi szó, helyi nyelv, rövidítés, elírás.], [Kérdezd meg, ki köteles nyilvántartani.], [Kezdd a legritkább szóval.], [Két kereső, két nyelv, két időszak.], [Napló: hely, szavak, idő, találatok száma, akkor is, ha nulla.],))

#place.flush()
#biz((("11.1", [A nyilvános adatok nagy része űrlapok és katalógusok mögött van, ahová az általános keresők nem látnak be.]), ("11.2", [A találatok sorrendje nem hitelességi sorrend.]), ("11.3", [A dokumentált nulla találat is adat.]),), (("11.4", [A helyi nyelvű keresés több független forrást ad, mint ugyanaz a kérdés magyarul vagy angolul.]),), (("11.5", [Mi lesz a kereséssel, ha a keresők kész válaszokat adnak, és az oldalakat már senki nem nyitja meg?]),))

#place.flush()
#fejezet(12, "Elemzés", [– A kutya nem csinált semmit az éjjel. – Éppen ez a különös – mondta Sherlock Holmes.], c: cinober)
A #emph[Silver Blaze] című elbeszélésben egy versenylovat visznek el éjszaka az istállóból, és a kutya nem ugat~#hiv(23). Holmes ebből tudja, hogy a tettes ismerős volt. A példa azért jó, mert megmutatja, mikor bizonyíték a csend: akkor, ha #emph[szólnia kellett volna] valaminek.

#kep("/03_KEPEK_RENDEREK/fotok/holmes.jpg", 114.3mm, "12.1", [Holmes és Watson a vonaton, Sidney Paget rajza a Silver Blaze című elbeszéléshez, 1892.])

Ha egy faluból nincs videó a robbanásról, az semmit nem jelent, ha a faluban nincs térerő. Ha egy nagyvárosból nincs, az már furcsa. A hiányzó adat súlya attól függ, mekkora eséllyel kellene meglennie. Az elemzés jó része ilyen mérlegelés: nem az a kérdés, összefér-⁠e egy adat a magyarázatunkkal, hanem az, hogy #emph[mennyire lepne meg], ha a magyarázat rossz volna.

== Versengő magyarázatok

Richards Heuer, a CIA elemzője évtizedeken át nézte, hogyan tévednek okos emberek. Azt látta, hogy az első elfogadható magyarázat megnyeri a versenyt, és onnantól minden új adat mellé áll~#hiv(51). A javaslata egy táblázat: fölül az összes magyarázat, oldalt az összes adat, és minden kockában az, hogy a kettő összefér-⁠e.

#kep("/02_ILLUSZTRACIOK/ach.svg", 126.0mm, "12.2", [Kitalált eset: egy hajó jele nyolc órára eltűnik. Az a magyarázat marad állva, amelynek a legkevesebb ellentmondása van.])

A trükk az olvasás iránya. Oszloponként olvasva mindig a kedvencünk nyer. Soronként olvasva látszik, hogy az adatok fele #emph[mindegyikkel] összefér, tehát nem dönt semmit. Ami dönt, az az ellentmondás. A végén nem az a magyarázat a legjobb, amely mellett a legtöbb adat szól, hanem az, amelyik ellen a legkevesebb.

A módszert sok szolgálat tanítja~#hiv(124). Tisztesség kérdése hozzátenni, hogy a hatását keveset mérték, és a mérések nem fényesek. Egy 2019-⁠es kísérletben ötven gyakorló elemző közül azok, akik a táblázatot használták, a torzításból csak részben szabadultak meg, és az ítéleteik nem lettek következetesebbek~#hiv(26). A táblázat tehát nem gép, amely igazságot ad. Arra jó, hogy #emph[más is lássa], mit mivel vetettünk össze.

== Jel és zaj

Pearl Harbor után a vizsgálók sorra találtak figyelmeztető jeleket: lehallgatott üzeneteket, eltűnt repülőgép-hordozókat, égetett iratokat a követségeken. Roberta Wohlstetter történész 1962-⁠ben kimutatta, hogy a jelek megvoltak, de tengernyi más jel között, amelyek Szibériára, Fülöp-szigetekre, szabotázsra mutattak~#hiv(130). A végkifejlet ismeretében a jó jel világít. Előtte csak egy a sok közül.

Ezért nem elég utólag azt mondani, hogy #emph[minden jel megvolt]. Az elemző dolga az, hogy a zajjal együtt írja le, mit látott, és melyik jelhez milyen súlyt adott. Így lesz utólag is ellenőrizhető, hogy szerencséje volt, vagy jól mérlegelt.

== Az alapgyakoriság

Legyen egy szűrőnk, amely a hamis képek kilencven százalékát megtalálja, és a valódiak csupán kilenc százalékára ad téves riasztást. Szól. Mekkora az esélye, hogy a kép valóban hamis?

A legtöbben kilencven százalékot mondanak. A válasz attól függ, hány hamis kép van a sokaságban.

#kep("/02_ILLUSZTRACIOK/alaparany.svg", 126.0mm, "12.3", [Ezer kép, tíz hamis. A szűrő kilencvennyolcszor szól, és ebből kilencszer van igaza.])

Ha ezerből tíz hamis, a riasztások közül minden tizedik talál. A szűrő jó, a következtetés rossz. A pszichológusok fél évszázada tudják, hogy az emberek az alapgyakoriságot hajlamosak elhagyni~#hiv(65). Segít, ha százalék helyett darabszámban gondolkodunk: képzelj el ezer esetet, és rakd őket kupacokba~#hiv(44). Ugyanez a csapda minden arcfelismerőnél, csalásszűrőnél és #emph[gyanús mintázatnál] ott van, amely ritka dolgot keres.

== Kik látnak jobban előre?

Philip Tetlock pszichológus húsz éven át gyűjtötte politikai szakértők jóslatait: 284 ember, huszonnyolcezer jóslat~#hiv(116). Az átlag alig volt jobb a véletlennél, és a médiában legismertebbek különösen rosszul teljesítettek. 2011-⁠től új versenyt szerveztek, ahol önkéntesek adtak becslést világpolitikai kérdésekre, és minden választ pontoztak. Három dolog javított: a rövid képzés a valószínűségekről, a csapatmunka, és az, ha a legjobbakat együtt dolgoztatták~#hiv(79).

#kep("/03_KEPEK_RENDEREK/fotok/tetlock.jpg", 79.7mm, "12.4", [Philip Tetlock Davosban, 2017-⁠ben. A jóslatokat nem megítélni kell, hanem megszámolni.])

A hivatásosok sem reménytelenek. Kanadai hírszerzők 1514 becslését összevetve azzal, ami valóban történt, az derült ki, hogy jól különböztették meg a várhatót a valószínűtlentől, és inkább #emph[túl óvatosak] voltak, mint túl magabiztosak~#hiv(75). Ezt azonban csak azért lehet tudni, mert valaki fölírta a számokat, és később visszanézte.

#lepesek([Mielőtt elhiszed a saját magyarázatodat], ([Sorolj föl legalább három másikat, köztük a legunalmasabbat.], [Húzd ki az adatok közül azt, amely mindegyikkel összefér.], [Keresd meg azt az egy adatot, amely a kedvenced ellen szól.], [Kérdezd meg: milyen gyakori az ilyesmi egyáltalán?], [Írj mellé százalékot, dátummal.], [Add oda valakinek, akinek az a dolga, hogy megcáfoljon.],))

#place.flush()
#biz((("12.1", [A mindennel összeférő adat nem dönt a magyarázatok közt.]), ("12.2", [Ritka jelenség keresésekor a jó szűrő riasztásainak többsége is téves lehet.]), ("12.3", [Tetlock vizsgálatában 284 szakértő átlaga alig volt jobb a véletlennél.]), ("12.4", [A rendszeres pontozás és visszajelzés javítja a becsléseket.]),), (("12.5", [A versengő magyarázatok táblázata átláthatóbbá teszi a gondolatmenetet, a pontosságát nem bizonyosan növeli.]),), (("12.6", [Mennyit ér egy módszer, amelyet mindenki tanít, de alig mért valaki?]),))

#place.flush()
#fejezet(13, "Jelentés", [1951 márciusában egy amerikai becslés szerint „komoly esély” volt arra, hogy a szovjet tömb megtámadja Jugoszláviát. A szerzők közt volt, aki húsz százalékot értett ezen, és volt, aki nyolcvanat.], c: cinober)
Sherman Kent, a becslés felelőse néhány nappal később egy külügyi vezetővel beszélgetett, aki megkérdezte, mit jelent a #emph[komoly esély]. Kent azt felelte, olyan hatvanöt százalékot. A másik megütközött: ő és a munkatársai ennél jóval kisebbet értettek rajta. Kent visszament, és sorra kérdezte a szerzőtársait. A válaszok húsz és nyolcvan százalék között szóródtak~#hiv(67). Hetekig vitatkoztak a szövegen, mindenki aláírta, és senki nem ugyanazt írta alá.

== Szavak, amelyek mérnek

Kent ezután szótárat készített: melyik szó hány százalékot jelent. A kollégái közül sokan utálták, mert szerintük a próza nem fogadóiroda. Az ötlet túlélte őket. A mai amerikai elemzési szabvány ugyanezt teszi, hét fokozattal~#hiv(97).

#kep("/02_ILLUSZTRACIOK/skalak.svg", 126.0mm, "13.1", [Kent 1964-⁠es szótára és a mai szabvány. Lent az a tartomány, ahogyan 1951-⁠ben a „komoly esélyt” értették.])

Magyarul is lehet így írni. Az #emph[F] függelékben áll egy javasolt sor. Mindegy, melyiket választjuk, ha odaírjuk a jelentés elejére, és végig tartjuk magunkat hozzá. A #emph[lehetséges], a #emph[nem zárható ki] és az #emph[elképzelhető] viszont kerülendő, mert semmit nem mond: a Holdról érkező ló is elképzelhető.

== Valószínűség és bizonyosság

Két dolgot szoktunk összekeverni. A #emph[valószínűség] az eseményről szól: mekkora az esélye. A #emph[bizonyosság] rólunk: mennyire jó az alapunk, amiből ezt mondjuk.

Egy szabályos pénzérméről tudjuk, hogy ötven százalék a fej, és ebben teljesen biztosak vagyunk. Egy görbe érméről, amelyet még senki nem dobott föl, szintén ötven százalékot mondunk, de alig van mögötte valami. Az esély ugyanaz, az alap nem. A jelentésben ezért két külön mondat jár nekik, sosem egy.

== Elöl a válasz

A jelentés olvasója fáradt, és telefonon olvas. Az első mondatban a válasz áll, a másodikban a bizonyosság, a harmadikban az, mitől változna meg. Aki tovább olvas, az indokokat kapja, forrással. A gyűjtés izgalmas története, amelyet a szerző a legjobban szeretne elmesélni, a függelékbe kerül.

#kep("/02_ILLUSZTRACIOK/jelentes.svg", 126.0mm, "13.2", [Egyoldalas jelentés egy keringő képről. A margón az, amiért minden sor ott van.])

Az ábrán a legértékesebb sor az, amely kimondja, mi döntené el a maradék kérdést, és hogy ezt már kikérték. Az olvasó ebből tudja, hogy a válasz ideiglenes, és azt is, meddig.

== Számonkérhető szöveg

A meteorológusok 1950 óta pontozzák az előrejelzéseiket. Glenn Brier képlete egy sor: a kimondott esély és a valóság különbsége, négyzetre emelve~#hiv(17). Ha nyolcvan százalékot mondtam, és az esemény bekövetkezett, a pont 0,2 négyzete, vagyis 0,04. Ha nem következett be, 0,8 négyzete, azaz 0,64. A nulla a tökéletes, az egy a legrosszabb. Aki mindenre ötven százalékot mond, mindig 0,25-⁠öt kap, és sosem tanul semmit.

A pontozás egyetlen esetről semmit nem mond, ötvenről már sokat. Aki egy évig vezeti, az megtudja, hogy a #emph[szinte biztos] nála valójában hetven százalék. Kellemetlen ismeret, és pótolhatatlan.

== Ha tévedtél

Előbb-utóbb mindenki téved. Ami ezután jön, az különbözteti meg a szakmát a véleménytől. A javítás ugyanott jelenik meg, ahol a hiba, ugyanakkora betűvel. A régi szöveg nem tűnik el, hanem áthúzva vagy változatként megmarad, a dátummal. Aki a hibás állítást átvette, azt értesítjük.

A hiba okát is leírjuk, egy mondatban. Rossz volt a forrás? Jó volt, de félreértettük? Elhagytunk egy lépést? A gyűjtemény, amely ezekből összeáll, többet tanít, mint a sikerek listája.

#lepesek([A jelentés ellenőrző lapja], ([Az első mondat felel a kérdésre?], [Külön áll az esély és a bizonyosság?], [Minden állítás mögött ott a forrása?], [Kimondtad, mit nem tudsz?], [Ott a legerősebb ellenérv?], [Mi változtatná meg a véleményedet, és mikor derülhet ki?], [Kinek árthat, ha ez a szöveg kikerül?], [Rajta a dátum és a változat száma?],))

#place.flush()
#biz((("13.1", [Az 1951-⁠es becslés szerzői ugyanazt a kifejezést 20 és 80 százalék közti értékekkel azonosították.]), ("13.2", [A mai amerikai szabvány hét fokozatot és hozzájuk rendelt százalékokat használ.]), ("13.3", [A valószínűség és a bizonyosság két külön dolog.]),), (("13.4", [A számszerű becslések pontozása idővel javítja a szerzőt.]),), (("13.5", [Hogyan értik a magyar olvasók a „valószínű” szót? Erre nem találtam mérést.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Harmadik rész], [Eszközök], 3, lila, ((14, [A kép]), (15, [Hol készült?]), (16, [Mikor készült?]), (17, [Fentről]), (18, [Hajók és repülők]), (19, [Cégek és pénz]), (20, [A háló rétegei]), (21, [Emberek a hálón]), (22, [Gépi kép, gépi szöveg]),))

#fejezet(14, "A kép", [1920 decemberében Sherlock Holmes írója tündérekről közölt fényképeket. Szakértők vizsgálták meg a lemezeket, és hibát nem találtak rajtuk.], c: lila)
Két angol unokatestvér, a tizenhat éves Elsie és a kilencéves Frances 1917 nyarán kölcsönkérte a családi fényképezőgépet, és lement vele a kert végében folyó patakhoz. A lemezen Frances körül négy tündér táncolt. Három évvel később a képek Arthur Conan Doyle kezébe kerültek, aki a #emph[Strand] karácsonyi számában közölte őket~#hiv(22). Előtte megkérdeztek egy fényképész szakértőt és a Kodakot is. A szakértő szerint a lemezeket nem babrálta meg senki, és hozzátette: azt mutatják, ami a gép előtt volt. A Kodak technikusai egyetértettek, de hozzátették: ez #emph[nem bizonyítja], hogy tündérek vannak a képen, és nem adtak igazolást.

#kepalvo("/03_KEPEK_RENDEREK/fotok/cottingley.jpg", 73.3mm, "14.1", [A Strand Magazine 1920. decemberi cikke. A képek hamisítatlanok voltak, a tündérek kartonból.])

1983-⁠ban a két idős asszony elmondta, hogy a tündéreket Elsie rajzolta le egy gyerekkönyvből, kivágták és kalaptűvel tűzték a fűbe. Az ötödik képről Frances haláláig azt állította, hogy valódi. A szakértő tehát jól mondta, hogy a lemez hibátlan. A kérdés volt rossz. Nem azt kellett volna megkérdezni, #emph[belenyúltak-⁠e a képbe], hanem azt, hogy #emph[mi állt a gép előtt].

== Ötféle hazugság

Egy fénykép ötféleképpen vezethet félre, és mindegyiket máshol kell keresni.

A #emph[beállítás] a gép előtt történik, mint Cottingleyben. A kép technikailag tökéletes.

A #emph[retusálás] eltüntet vagy hozzátesz. A szovjet képszerkesztők a kegyvesztetteket sorra kivágták a csoportképekről~#hiv(69).

#keppar(("/03_KEPEK_RENDEREK/fotok/jezsov.jpg", 57.0mm, "14.2", [Molotov, Sztálin és Nyikolaj Jezsov belügyi népbiztos a Moszkva–Volga-csatornánál, 1937 körül.]), ("/03_KEPEK_RENDEREK/fotok/jezsov2.jpg", 56.8mm, "14.3", [Ugyanez a kép később. Jezsovot letartóztatták és kivégezték, a helyére víz került.]))

A #emph[montázs] több képből rak össze egyet. A washingtoni Kongresszusi Könyvtár munkatársai egy híres polgárháborús képről mutatták ki, hogy három negatívból készült: Grant tábornok feje egy másik tiszt testén ül, mögöttük egy hadifogolytábor~#hiv(72). A ló nyakát és a váll-lapot vették észre, aztán megkeresték az eredetiket.

#kep("/03_KEPEK_RENDEREK/fotok/grant.jpg", 111.0mm, "14.4", [„Grant tábornok City Pointnál.” Három felvételből összeállított kép a huszadik század elejéről.])

A #emph[gép által rajzolt] kép soha nem állt semmilyen lencse előtt; erről a huszonkettedik fejezet szól.

Az ötödik a leggyakoribb, és a legegyszerűbb: #emph[igazi kép, hamis felirat]. Egy régi árvíz, egy másik ország tüntetése, egy film díszlete. Ehhez nem kell tudás, csak egy új mondat a kép alá. Ezért az ellenőrzés is itt kezdődik.

== Volt-⁠e már?

Az első lépés mindig ugyanaz: megkeresni a kép #emph[legkorábbi] előfordulását. A képkeresők nem a szöveget nézik, hanem magát a képet; az első ilyen nyilvános kereső 2008-⁠ban indult. A működésük egyik alapötlete könnyen elmagyarázható. A képet apró, szürke rácsra kicsinyítik, és fölírják, melyik kocka világosabb a szomszédjánál. A kapott hatvannégy igen-nem jel a kép ujjlenyomata.

#kep("/03_KEPEK_RENDEREK/fotok/hosok.jpg", 126mm, "14.5", [A budapesti Hősök tere. Ez a fénykép a következő ábra alapanyaga.], vag: 76.1mm)

#kep("/02_ILLUSZTRACIOK/phash.svg", 126.0mm, "14.6", [Valódi számítás a Hősök teréről készült fényképen. A piros jelek mutatják, hol tér el a lenyomat az eredetitől.])

Kicsinyítés, világosítás alig változtat rajta, a kivágás valamennyit. A tükrözés viszont teljesen fölborítja: a gép szemében a tükrözött kép idegenebb, mint egy egészen más fénykép. Aki tehát nem talál semmit, próbálja meg #emph[tükrözve], #emph[kivágva], és ha videó, több különböző kockával. És ne egyetlen keresővel, mert mindegyik más képtárat ismer.

A találatok közt a legrégebbi érdekel. Ha a #emph[tegnapi] árvíz képe hat éve fönt van egy pakisztáni oldalon, az ügy lezárult.

== A kép iratai

A fényképbe a gép adatokat ír: időt, beállítást, típust, néha a helyet. Ez az Exif. Hasznos, és bizonyítéknak gyenge. A nagy közösségi oldalak feltöltéskor törlik, az óra rosszul járhat, 2016 előtt az időzónát föl sem lehetett jegyezni benne, és egy ingyenes programmal bármi átírható. Az Exif arra jó, hogy #emph[kérdést] adjon: miért 2019-⁠es a dátum egy mai képen?

Néha akaratlanul is segít. Előfordult, hogy valaki kivágta a képből, amit titkolni akart, de a fájlban ott maradt az eredeti kicsinyített mása.

== Amit a vonalzó lát

Az ember szeme rosszul ítéli meg az árnyékokat, a geometria jól. Ha egyetlen fényforrás van, akkor minden tárgy csúcsát az árnyékának csúcsával összekötő egyenes #emph[ugyanabban a pontban] találkozik a képen. Hany Farid és munkatársai erre építettek módszert~#hiv(66). Ha az egyik alak árnyéka máshová mutat, azt az alakot máshonnan hozták. Hasonlóan működik a tükörkép és a párhuzamos élek összetartása~#hiv(38).

Van olyan eszköz is, amelyik meggyőzőbbnek látszik, mint amilyen. A tömörítési hibák színes térképe, az #emph[error level analysis], minden képen fest valamit, és az avatatlan szem mindenütt foltot lát. Egy igazságügyi képszakértő a hobbisták módszerének nevezte. Ha egy cikk egyetlen bizonyítéka ilyen színes ábra, ne tekintsük bizonyítéknak.

#lepesek([Egy kép vizsgálata, sorrendben], ([Mentsd el a legnagyobb változatot, lenyomattal.], [Keresd meg a legkorábbi előfordulását, tükrözve és kivágva is.], [Olvasd el, mit írtak alá #emph[először].], [Nézd meg az adatait, és kérdezd meg, mi nem illik össze.], [Hol készült? Mikor készült? A következő két fejezet.], [Csak ezután vizsgáld, belenyúltak-e.], [Kérdezd meg a készítőjét, ha elérhető, és kérd el az eredeti fájlt.],))

#place.flush()
#biz((("14.1", [A cottingleyi tündérképek kivágott kartonfigurákat mutatnak, a készítőik 1983-⁠ban elismerték.]), ("14.2", [A Grant tábornokot ábrázoló kép három felvétel montázsa.]), ("14.3", [A képi lenyomat a kicsinyítést és világosítást tűri, a tükrözést nem.]), ("14.4", [Az Exif-adat könnyen átírható.]),), (("14.5", [A félrevezető képek többsége valódi felvétel hamis felirattal.]),), (("14.6", [Meg lehet-⁠e tartani a kép bizonyító erejét, ha az eredeti fájl nem kérhető el?]),))

#place.flush()
#fejezet(15, "Hol készült?", [Három hegy, két szög, egy pont. Ennyi kell ahhoz, hogy megmondjuk, hol állt a fényképező.], c: lila)
#kep("/03_KEPEK_RENDEREK/fotok/tapolcai.jpg", 126mm, "15.1", [A Tapolcai-medence tanúhegyei. Hol állt a fényképezőgép? A fejezet végére kiderül.], vag: 70.9mm)

Aki először lát ilyen feladatot, a részleteket kezdi nézni: a templomot, a piros tetőket, a lakótelepet jobb oldalt. A gyakorlott szem fordítva halad, nagytól a kicsi felé.

== Nagytól a kicsiig

Az első kérdés a földrész, az utolsó az erkély. Közben minden lépés kizár valamit.

#tabla([Miből lehet szűkíteni?], ([mit nézz], [mit árul el],), (([a Nap járása], [délen vagy északon delel, vagyis melyik féltekén vagyunk],), ([növényzet, talaj színe], [éghajlat, évszak],), ([írás, ábécé, ékezetek], [nyelvterület, sokszor ország],), ([az út melyik oldalán hajtanak, felfestés, oszlopok], [ország],), ([rendszám, busz színe, telefonszám], [ország, néha város],), ([tetők, kémények, villanyoszlopok], [tájegység],), ([üzletnév, utcatábla, templomtorony], [település, utca],), ([hegyek vonala, folyókanyar], [a pontos nézőpont],),), (60.43, 65.57,), egyben: true)

Egyetlen jel ritkán dönt. Cirill betű van Bulgáriában, Szerbiában és Kazahsztánban is. Ha azonban a cirill felirat fölött szőlőhegy látszik, az autók jobbra tartanak, és a kilométerkő sárga, már csak néhány ország marad. A módszer ugyanaz, mint a kirakósnál: előbb a szélek.

== A hegyek vonala

A legerősebb jel az, amelyet a legnehezebb elmozdítani. Épületet lehet bontani, táblát cserélni, hegyet nem. A látóhatár vonala minden pontról más, ezért egy hosszabb gerinc majdnem olyan egyedi, mint az ujjlenyomat.

A Föld felszínének magasságát 2000 februárjában egy űrrepülőgép radarja tizenegy nap alatt fölmérte, és az adatok ingyen letölthetők~#hiv(39). Ebből bármelyik pontra kiszámolható, milyen vonalat rajzolnak onnan a hegyek. A fejezet elején álló fényképpel ezt meg is tettük. A számítógép nem kapta meg a felvétel helyét, csak azt, hogy valahol egy tízszer tíz kilométeres területen kell keresnie.

#kep("/02_ILLUSZTRACIOK/gerinc.svg", 126.0mm, "15.2", [Fölül a fénykép egy sávja, alatta a róla leolvasott és a magassági adatból számított gerinc, háromszorosára nyújtva.])

Százhuszonegy pontról számolta ki a látóhatárt, mindegyiket ráillesztette a képre, aztán a legjobbak körül sűrítette a keresést. A legkisebb eltérés 1,4 képpont lett egy 1800 képpont széles képen, és a Haláp nevű hegy délkeleti vállára esett, háromszázötven méterre a csúcstól. A fényképész a képhez azt írta: #emph[a Halápról].

#kep("/02_ILLUSZTRACIOK/metszes.svg", 126.0mm, "15.3", [A keresés térképe. Minél nagyobb a kör, annál jobban illik onnan a látóhatár a fényképre. A vonalak három hegyre mutatnak.])

== Papíron is megy

Számítógép nélkül is megoldható, csak pontatlanabbul. Fölismerünk három hegyet, és megmérjük a képen a köztük lévő szöget. Azok a pontok, ahonnan két hegy adott szögben látszik, egy körív mentén fekszenek. A másik két hegy egy másik körívet ad. Ahol a kettő metszi egymást, ott állt a gép. A földmérők ezt hátrametszésnek hívják, és négyszáz éve ismerik.

Van egy csapdája. Ha a három hegy és a néző nagyjából egy körön van, akkor a két ív majdnem egybeesik, és a metszéspont elmosódik. Ilyenkor negyedik tereptárgy kell.

#kep("/03_KEPEK_RENDEREK/fotok/badacsony.jpg", 114.7mm, "15.4", [Ugyanaz a Badacsony délről, Balatonmáriafürdő partjáról. Innen koporsó alakú, északról púpos.])

#kep("/03_KEPEK_RENDEREK/fotok/totihegy.jpg", 126mm, "15.5", [Kilátás a Tóti-hegyről: balra a Badacsony, jobbra a Gulács. Két hegy sorrendje is szűkíti, merről nézzük őket.], vag: 32.3mm)

Kisebb léptékben ugyanez a házakkal csinálható. Ha a képen a kémény pontosan eltakarja a torony sarkát, akkor a gép a kettőt összekötő egyenes meghosszabbításán volt. Két ilyen takarás két egyenes, és a metszéspontjuk egy ablak. A borító terén ezt a harmincadik fejezetben ki is lehet próbálni.

== Egy zászló az égen

2017 márciusában amerikai művészek egy zászlót közvetítettek a hálón. A kamera csak a zászlót mutatta és az eget, hogy senki ne tudja, hol van. Harmincnyolc óra múlva megtalálták. A nézők a kondenzcsíkokat összevetették a repülőgépek nyilvános útvonalával, éjszaka a csillagok járásából szélességet számoltak, végül a beszámolók szerint egyikük a környéken autózott és dudált, amíg a közvetítésben meg nem hallották. Még azon az éjszakán leszedték és ellopták a zászlót.

A történet egyszerre a helymeghatározás legszebb és legrosszabb példája. A módszer hibátlan volt. A cél miatt van ennek a könyvnek hatodik fejezete.

== Tárgyak, amelyek mentenek

Van, ahol a kérdés nem játék. Az Europol 2017 óta közöl olyan képrészleteket, amelyeket gyermekbántalmazási felvételek hátteréből vágtak ki: egy zacskót, egy hotelszoba függönyét, egy iskolai pulóver jelét. Áldozat nem látszik rajtuk. Bárki megírhatja, hol látott ilyet. 2026 szeptemberéig több mint 28 600 bejelentés érkezett 319 tárgyról, és harmincöt áldozatot sikerült azonosítani~#hiv(36).

A tárgyat hatósági szakértők adják közre, a válasz hozzájuk megy, és a nyilvánosság soha nem tudja meg a neveket. Így néz ki, amikor a tömeg tudását jól szervezik meg.

#lepesek([Helymeghatározás, lépésenként], ([Írd le, mi látszik, értelmezés nélkül: tíz tárgy, balról jobbra.], [Félteke, éghajlat, írás, forgalom: melyik ország?], [Mi a legnagyobb, legritkább tereptárgy? Azt keresd először.], [Vesd össze légi képpel: hány épület, milyen sorrendben, melyik takarja a másikat?], [Rajzold meg legalább két takarás egyenesét.], [Nézd meg ugyanazt a helyet más időpontban készült képen is.], [Írd le, mi #emph[nem] egyezik. Ha semmit nem találtál, keress tovább.],))

#place.flush()
#biz((("15.1", [A látóhatár alakjából és nyilvános magassági adatokból a felvétel helye megbecsülhető; a könyv példáján az eltérés a hegy csúcsától 350 méter volt.]), ("15.2", [Az Europol programjában 2026 szeptemberéig harmincöt áldozatot azonosítottak a nyilvánosság segítségével.]),), (("15.3", [Három jól mérhető tereptárgyból a nézőpont egyértelműen számolható, ha nem esnek egy körre a nézővel.]),), (("15.4", [Mekkora a tévedés, ha a kép vágott, és nem tudjuk, milyen lencsével készült?]),))

#place.flush()
#fejezet(16, "Mikor készült?", [1941 őszén Ansel Adams lefényképezte a holdkeltét egy új-mexikói falu fölött. Az időpontot nem írta föl, és ötven évbe telt, mire valaki pontosan megmondta.], c: lila)
Adams az élete leghíresebb képét készítette aznap, és később hol 1940-⁠et, hol 1941-⁠et, hol 1942-⁠t mondott. 1980 körül egy coloradói csillagász, David Elmore a Hold állásából számolta ki a napot. Harminchat szóba jövő estéből egyet talált: 1941. október 31., 16 óra 3 perc. Adams megköszönte, és a következő könyveiben már ezt írta.

Dennis di Cicco, egy csillagászati lap szerkesztője újraszámolta, és nem jött ki. Tíz éven át vissza-visszatért hozzá, elment a faluba, és megkereste a régi út nyomvonalát, ahol a gép állt. Az új eredmény 1941. november 1., 16 óra 49 perc 20 másodperc lett~#hiv(27). A képlet az első számításban is jó volt. A falu koordinátáit írták be rosszul, és a képernyő torzított egy kicsit. Elmore átnézte, és elfogadta a javítást.

== A Nap mint óra

Minden árnyék egy óramutató. Két dolgot mutat: merre van a Nap, és milyen magasan. Ha a hely ismert, a kettőből kiszámolható a dátum és az idő, legalábbis majdnem.

#kep("/02_ILLUSZTRACIOK/napjaras.svg", 126.0mm, "16.1", [A Nap útja Budapest fölött három napon. A számok a helyi idő szerinti órák, nyáron nyári időben.])

A magasságot a legkönnyebb megmérni. Kell egy tárgy, amelynek a magasságát ismerjük, és az árnyékának a hossza.

#kep("/02_ILLUSZTRACIOK/arnyekgeo.svg", 126.0mm, "16.2", [Hat méteres oszlop, majdnem kilenc méteres árnyék. A két szám hányadosa megadja a Nap magasságát.])

Még egyszerűbb, ha arányokkal dolgozunk: egy álló ember árnyéka akkor pontosan akkora, mint ő maga, amikor a Nap negyvenöt fokon áll. Az irányhoz az északi irány kell a képen, ezt egy azonosított utca vagy épület adja meg.

#kep("/03_KEPEK_RENDEREK/fotok/napora.jpg", 126mm, "16.3", [Napóra egy delaware-i csillagvizsgáló kertjében. A meggörbített mutató az időegyenletet is kijavítja.], vag: 83.4mm)

A módszernek három korlátja van, és mindhármat le kell írni. Egy adott Nap-magasság #emph[naponta kétszer] fordul elő, délelőtt és délután. Ugyanaz a pálya #emph[évente kétszer] ismétlődik, a napfordulótól egyforma távolságra: április vége és augusztus közepe a Nap szempontjából ugyanaz. És lejtős talajon az árnyék hosszabb vagy rövidebb, mint kellene. A nyers eredmény tehát mindig négy lehetőség, amelyek közül más jel választ: falevél, kabát, nyitva tartó bolt.

#kep("/03_KEPEK_RENDEREK/fotok/napora2.jpg", 126mm, "16.4", [Belgiumi precíziós napóra. A módszer kétezer éve ugyanaz, csak a leolvasás lett finomabb.], vag: 83.4mm)

A legrégibb ismert mérés, amely árnyékból nagy következtetést vont le, Eratoszthenészé. Tudta, hogy a nyári napforduló delén Szüénében egy kút fenekéig ér a fény, Alexandriában viszont ugyanekkor 7,2 fokos árnyék van. Ez a teljes kör ötvenede, tehát a Föld kerülete a két város távolságának ötvenszerese. Két nyilvános adat, egy arány.

== Egy hajnal Le Havre-ban

Claude Monet #emph[A felkelő nap impressziója] című képe adta a nevét az impresszionizmusnak. Az évszám rajta van, 1872, de sokáig vitatták, és azt is, hogy hajnalt vagy alkonyt mutat-⁠e.

#kep("/03_KEPEK_RENDEREK/fotok/monet.jpg", 114.2mm, "16.5", [Claude Monet: Impression, soleil levant. A dokkok, a Nap iránya és a dagály együtt dátumot ad.])

Donald Olson texasi csillagász régi térképekről és fényképekről azonosította a szállodát, ahonnan Monet a kikötőre látott. Ebből megvolt az irány. A Nap körülbelül három fokkal állt a látóhatár fölött, tehát mintegy fél órával napkelte után vagyunk. A nagy vitorlások csak dagálykor mozoghattak a zsilipben. A lehetséges reggelekből ezután a kikötő időjárási naplója és a füst dőlése válogatott~#hiv(117).

#kep("/02_ILLUSZTRACIOK/monet.svg", 126.0mm, "16.6", [Négy szűrő egymás után. A reggelek száma minden lépésnél csökken, de az utolsó lépés már valószínűség.])

A végeredmény: 1872. november 13., helyi idő szerint 7 óra 35 perc körül. Olson nem írta, hogy bizonyosan. A szélirány után két nap maradt, és a másik 1873. január 25. volt; kettejük közt a képre festett évszám döntött~#hiv(99). Az ilyen eredmény akkor tisztességes, ha az utolsó előtti lépést is megmutatja.

== Melyik volt előbb?

Néha nem a dátum kell, csak a sorrend. Roger Fenton 1855-⁠ben két képet készített ugyanarról a krími útról. Az egyiken ágyúgolyók hevernek az úton, a másikon az út üres, a golyók az árokban vannak.

#kep("/03_KEPEK_RENDEREK/fotok/fenton2.jpg", 126.0mm, "16.7", [Roger Fenton: A halál árnyékának völgye, 1855. Az út üres.])

#kep("/03_KEPEK_RENDEREK/fotok/fenton.jpg", 115.6mm, "16.8", [Ugyanaz a hely, golyókkal az úton. Melyik készült előbb?])

Ha előbb volt a golyós kép, valaki letakarította az utat. Ha az üres, akkor a golyókat #emph[odagörgették], hogy drámaibb legyen. Errol Morris filmrendező megkérdezte a történészeket, de fele-fele arányban megoszlottak. Elutazott a helyszínre, kölcsönkért néhány ágyúgolyót, és a fény szögéből próbálta eldönteni a sorrendet~#hiv(83). Nem sikerült. A megoldást a bal oldali lejtő kavicsai adták, és egy mérnök vette észre őket. Öt kis kő a golyós képen lejjebb fekszik, mint a másikon. A kövek maguktól csak lefelé gurulnak, tehát a golyós kép a későbbi: valaki megtaposta a lejtőt, amíg a golyókat hordta~#hiv(119).

A bizonyíték ott volt, ahová senki nem nézett. Aki csak a feltűnő tárgyakat figyeli, azt vizsgálja, amit a kép készítője is figyelt.

== Más órák

#kep("/03_KEPEK_RENDEREK/fotok/lanchid.jpg", 123.8mm, "16.9", [A fölrobbantott Lánchíd, 1946. február 3-⁠án. A rom maga is óra: 1945 januárja előtt és 1949 ősze után ilyen kép nem készülhetett.])

A Nap mellett sok minden jár óraként. A legerősebbek azok, amelyek két végük közé szorítják a képet: mi #emph[van] már rajta, és mi #emph[nincs] még. Az időjárási állomások megőrzik, mikor esett. Az utca képe változik: állvány, plakát, kirakat, új aszfalt. A műholdas archívumokban meg lehet nézni, melyik hónapban tűnt el egy épület. Rendezvények, sportközvetítések, menetrendek, holdfázisok, dagálytáblák mind nyilvánosak.

A legjobb időmeghatározás két különböző órából áll. Ha az árnyék délután négyet mond, és a képen a templomóra is négyet mutat, az megerősítés. Ha nem egyezik, az még jobb, mert akkor találtunk valamit: áll az óra, rossz a hely, vagy hazudik a kép.

#lepesek([Időmeghatározás, lépésenként], ([Előbb a hely, aztán az idő. Hely nélkül nincs számítás.], [Mérd meg egy árnyék irányát és hosszát, a hibájával együtt.], [Számold ki a Nap állását, és írd föl #emph[mind a négy] megoldást.], [Zárd ki az évszakokat növényzettel, ruhával, hóval.], [Vesd össze az időjárási adatokkal.], [Keress egy második, másfajta órát.], [Az eredmény időszak legyen, nem másodperc, ha nem tudsz másodpercet.],))

#place.flush()
#biz((("16.1", [Ismert helyen az árnyék iránya és hossza megadja a Nap állását, de ugyanaz az állás naponta és évente is ismétlődik.]), ("16.2", [Adams képét 1941. november 1-⁠jére teszi a javított számítás.]), ("16.3", [Fenton két képe közül az üres út a korábbi, ezt az elmozdult kövek mutatják.]),), (("16.4", [Monet képe 1872. november 13-⁠án reggel fél nyolc körüli látványt ábrázol.]),), (("16.5", [Miért kerültek a golyók az útra: a hatás kedvéért, vagy volt más oka is?]),))

#place.flush()
#fejezet(17, "Fentről", [1960 augusztusában egy teherrepülőgép horoggal kapott el a levegőben egy ejtőernyőn ereszkedő tartályt. A benne lévő film több szovjet területet mutatott, mint az összes korábbi U–2-⁠es repülés együtt.], c: lila)
#kep("/03_KEPEK_RENDEREK/fotok/corona.jpg", 107.6mm, "17.1", [Egy C–119-⁠es elkapja a Corona műhold filmtartályát a levegőben.])

A Corona volt az első sikeres fényképező kémműhold. Az első képein tizenhárom méternél kisebb tárgy nem látszott. Az első próbák sorra kudarcot vallottak: a film a légüres térben rideggé vált és elpattant, az egyik tartály Hawaii helyett a Spitzbergákra esett. A program ezután 1972-⁠ig működött. A képei az 1995-⁠ös elnöki rendelet óta nyilvánosak~#hiv(37). Ma régészek keresnek rajtuk eltűnt utakat, környezetkutatók kiszáradt tavakat. Ami valaha szigorúan titkos volt, ma bárki számára letölthető.

== Madártávlat

#kepalvo("/03_KEPEK_RENDEREK/fotok/nadar.jpg", 75.7mm, "17.2", [Nadar a léggömbjén, Honoré Daumier rajzán, 1862. A fölirat: a fényképészet a művészet magasságába emelkedik.])

A fölülről készült kép majdnem egyidős a fényképezéssel. Nadar léggömbről fotózta Párizst, a huszadik század elején galambokra szereltek apró gépet, a világháborúkban repülők százai dolgoztak a front fölött.

#keppar(("/03_KEPEK_RENDEREK/fotok/galamb.jpg", 38.4mm, "17.3", [Galambra szerelhető fényképezőgép a CIA múzeumában.]), ("/03_KEPEK_RENDEREK/fotok/sztereo.jpg", 79.0mm, "17.4", [Sztereoszkóp: két, kissé eltérő helyről készült légi képből domborzatot lát a szem.]))

A képet először ember olvasta: sztereonézővel, árnyékból, mintákból. Megtanulták, hogy a kerek folt lehet víztorony, tartály vagy légvédelmi állás, és hogy a különbséget nem maga a folt mondja meg, hanem a #emph[környezete]. Vezet-⁠e hozzá út? Van-⁠e körülötte kerítés? Mekkora az árnyéka?

#kepalvo("/03_KEPEK_RENDEREK/fotok/elsokep.jpg", 75.7mm, "17.5", [Az első műholdas kép a Földről: az Explorer VI készítette 1959. augusztus 14-⁠én. A világos folt a Csendes-óceán napsütötte, felhős része.])

== Egy képpont mekkora?

A műholdkép legfontosabb adata az, hogy egy képpont hány méter a földön. A borító terét hatféle felbontásban rajzoltuk le.

#kep("/02_ILLUSZTRACIOK/keppont.svg", 126.0mm, "17.6", [Ugyanaz a hely hatféle képpontmérettel. Harminc méteren a tér maga is négy kocka.])

Harminc centiméteren megszámolható a pad. Másfél méteren a minta még megvan, az ember már nem. Tíz méteren a torony egyetlen, alig világosabb kocka. Ezért nem érdemes ingyenes képen autót keresni, és ezért gyanús minden cikk, amely ilyen képen tankot #emph[lát]. A film híres jelenete, ahol a kezelő a rendszámra nagyít, a fizikának mond ellent: a képpontban nincs több adat, mint amennyi belefért.

#tabla([Nyilvános műholdak, röviden], ([név], [mire jó], [képpont], [milyen gyakran],), (([Landsat], [hosszú idősor, 1972 óta], [30 m], [8–16 nap],), ([Sentinel-2], [növényzet, víz, égés, építkezés], [10 m], [5 nap],), ([Sentinel-1], [radar, felhőn át és éjjel is], [kb. 20 m], [6–12 nap],), ([MODIS, VIIRS], [tűz, füst, hó, éjszakai fény], [375–1000 m], [naponta többször],), ([kereskedelmi műholdak], [épület, jármű], [0,3–3 m], [igény szerint, fizetve],),), (31.95, 42.29, 18.73, 33.04,), egyben: true)

== Miért ingyenes?

A negyedik fejezetben szerepelt a számsor: a fizetős Landsat-képből egy jó évben huszonötezer kelt el, az ingyenesből 2020-⁠ig százmillió~#hiv(123). Az európai Copernicus-program 2014 óta ugyanígy, regisztráció után bárkinek adja a Sentinel-műholdak képeit~#hiv(35).

#kep("/03_KEPEK_RENDEREK/fotok/vajdasag.jpg", 92.2mm, "17.7", [Sentinel-2-⁠felvétel a Vajdaságról. A szántóföldek mozaikja, a Duna és a Tisza jól kivehető, egy autó soha.])

Ettől a döntéstől lett egy újságírónak, egy falusi önkormányzatnak és egy egyetemistának ugyanolyan archívuma, mint a kormányoknak húsz évvel korábban~#hiv(132).

== Amit a szem nem lát

A műhold több színt fényképez, mint amennyit mi látunk. A növény a közeli infravörösben világít, ezért a szomjazó tábla itt hamarabb elárulja magát, mint szabad szemmel. A frissen leégett erdő a közeli infravörösben elsötétül, a rövidhullámúban kivilágosodik, és a két szám különbségéből térkép rajzolható. A tűzfigyelő rendszer olyan forró pontokat jelez, amelyek a képpont töredékét foglalják el, néhány órán belül, bárhol a világon.

#kep("/03_KEPEK_RENDEREK/fotok/lavapalma.jpg", 126mm, "17.8", [A La Palma-i vulkánkitörés 2021. szeptember 30-⁠án. A kép valódi színű, de a lávát a rövidhullámú infravörös sáv emeli ki.], vag: 78.6mm)

A radar más elven dolgozik: maga világítja meg a földet, és a visszhangot méri. Átlát a felhőn, működik éjjel. Cserébe idegen látvány: a sima víz fekete, a fém fénylik, a magas épületek a műhold felé #emph[dőlnek].

#kep("/03_KEPEK_RENDEREK/fotok/sar.jpg", 83.4mm, "17.9", [Cleveland belvárosa radarképen, huszonöt centiméteres felbontással. Fényképnek látszik, de rádióhullám rajzolta.])

== Előtte és utána

Egyetlen műholdkép ritkán bizonyít valamit. Kettő már igen. Mikor jelent meg a gödör? Áll-⁠e még a ház? Mikor kezdtek irtani? A módszer neve #emph[változáskeresés], és három szabálya van. Azonos évszakból legyen a két kép, különben a lombot nézzük bombának. Hasonló legyen a Nap állása, különben az árnyék változik, nem a tárgy. És ha lehet, legyen egy harmadik kép is, a kettő között.

A legszebb példa arra, mennyire messziről árulkodhat valami, nem is műholdas. 1945 augusztusában a Kodak filmjein apró foltok jelentek meg. A cég fizikusa, Julian Webb az indianai Vincennes városáig vezette vissza a nyomot: ott készült a csomagolókarton, és az alapanyagát radioaktív por szennyezte. A por több mint másfél ezer kilométerről érkezett, az új-mexikói kísérleti robbantásból. Egy filmgyár a saját selejtjéből következtetett az első atomrobbantásra, és a fizikus évekig hallgatott róla.

#lepesek([Műholdkép olvasása], ([Írd föl a felvétel napját és a képpont méretét. Enélkül ne kezdj hozzá.], [Tájold: merre van észak, merre esik az árnyék?], [Mérj meg valamit, aminek ismered a méretét: futballpálya, vasúti kocsi.], [Írd le, amit látsz, azzal a szóval, ami biztos: #emph[hosszúkás tárgy], nem #emph[rakéta].], [Nézz meg egy korábbi és egy későbbi képet, azonos évszakból.], [Keress földi képet ugyanarról a helyről.], [Írd le, mit #emph[nem] lehet ezen a felbontáson látni.],))

#place.flush()
#biz((("17.1", [A Corona-program képeit 1995-⁠ben nyilvánossá tették.]), ("17.2", [A Landsat 2008, a Sentinel 2014 óta ingyenes.]), ("17.3", [Tízméteres képponton jármű nem azonosítható.]), ("17.4", [A radar felhőn át és éjjel is lát.]),), (("17.5", [A nyilvános műholdképek többet változtattak a nyílt forrású munkán, mint bármelyik egyes program.]),), (("17.6", [Hol a határ a megfigyelés és a leleplezés között, amikor bárki napi képet kap bármelyik udvarról?]),))

#place.flush()
#fejezet(18, "Hajók és repülők", [2021\. március 23-⁠án reggel egy négyszáz méteres hajó keresztbe fordult a Szuezi-csatornában. A világ nem a hírekből tudta meg, hanem egy térképről, amelyen egy apró jel nem mozdult többé.], c: lila)
#kep("/03_KEPEK_RENDEREK/fotok/evergiven.jpg", 126mm, "18.1", [Az Ever Given a Szuezi-csatornában, a mentés napján. Tízméteres képpontokkal is jól látszik.], vag: 73.8mm)

Az #emph[Ever Given] hat napig zárta el a csatornát, és több mint háromszáz hajó torlódott föl mögötte. Bárki nézhette, hogyan gyűlnek a jelek a két bejárat előtt. Nem kellett hozzá engedély, mert minden nagyobb hajó magától mondja meg, hol van.

#kep("/03_KEPEK_RENDEREK/fotok/evergiven2.jpg", 126mm, "18.2", [Ugyanaz a hajó a Nemzetközi Űrállomásról fényképezve.], vag: 78.6mm)

== A hajók, amelyek beszélnek

A hajók önműködő azonosító rendszerét, az AIS-t az ütközések ellen találták ki. A nemzetközi előírás szerint minden háromszáz bruttó tonnánál nagyobb, külföldre járó hajónak viselnie kell~#hiv(62). A készülék néhány másodpercenként rádión kiáltja a helyét, a sebességét, az irányát, és ritkábban a nevét meg az úti célját.

#kep("/02_ILLUSZTRACIOK/aisjel.svg", 126.0mm, "18.3", [Egy AIS-jel útja. Amit a készülék mér, az megbízhatóbb annál, amit valaki kézzel gépelt be.])

A jelet bárki foghatja egy egyszerű vevővel. A parti vevők nagyjából hetven kilométerig hallanak, azon túl műholdak dolgoznak. A térképes oldalak ezeket a vevőket fűzik össze.

#kep("/03_KEPEK_RENDEREK/fotok/aiskijelzo.jpg", 126mm, "18.4", [A környező hajók listája egy norvég komp hídján: név, távolság, irány.], vag: 78.6mm)

Az elemző számára a legfontosabb szám nem a hajó neve. A nevet át lehet festeni, a zászlót cserélni. Az #emph[IMO-szám] viszont a hajótesthez tartozik, és a bontóig elkíséri. Az Ever Givené 9811000. Aki egy hajó múltját keresi, ezzel keressen, ne a névvel.

== Aki elhallgat

A rendszernek két nagy hibája van: ki lehet kapcsolni, és lehet vele hazudni.

2020-⁠ban egy nemzetközi kutatócsoport azt vizsgálta, ki halászik Észak-Korea vizein, ahová az ENSZ szankciói miatt külföldi hajónak nem lett volna szabad mennie. Az AIS-térképen alig volt valami. Négyféle műholdas adatot raktak egymásra: a hajók jelét, radarképet, éjszakai fényeket és nagy felbontású fényképet. 2017-⁠ben több mint kilencszáz, 2018-⁠ban több mint hétszáz kínai eredetű hajót találtak. A két évben együtt több mint 164 000 tonna tintahalat foghattak ki, 440 millió dollár értékben~#hiv(102). A halászok elhallgattak a rádión, de a lámpáikat nem olthatták le, mert a tintahal a fényre jön.

Egy évvel később a másik hibára is fény derült. Bjorn Bergman, egy tengerfigyelő szervezet elemzője olyan hadihajókat talált az AIS-ben, amelyek a valóságban máshol voltak. Közel száz haditengerészeti hajónak volt gyanús nyoma, és tizenöt esetben műholdkép is igazolta, hogy a jelzett helyen üres a tenger~#hiv(16). 2021 júniusában a #emph[Defender] brit romboló Odesszában állt a rakparton, a jel szerint viszont éppen Szevasztopolba, az orosz hadikikötőbe tartott. A hamis nyomok gondosan készültek, és némelyik határt sértett volna, ha igaz. Az ilyen adat egy feszült napon ürügynek is jó.

A tanulság mindkét esetben ugyanaz. Az AIS #emph[állítás], nem megfigyelés. Az a hajó mondja, amelyikről szó van.

== Fölöttünk

A repülőgépek hasonlóan beszélnek. Az ADS-B nevű rendszer másodpercenként adja a helyet, a magasságot, a sebességet és egy hat jegyből álló azonosítót, 1090 megahertzen, titkosítás nélkül. Az Egyesült Államokban 2020 óta a legtöbb légtérben kötelező, Európában a nagyobb gépeknek szintén.

#kep("/02_ILLUSZTRACIOK/adsb.svg", 126.0mm, "18.5", [Pillanatkép Magyarország légteréről: 2026. december 28., 3 óra 32 perc világidő szerint. Hajnalban is ötvenegy gép van a térképen.])

A vevőket jórészt önkéntesek üzemeltetik, a tetőre szerelt antennával. A nagy oldalak közt van kereskedelmi és van közösségi is. A különbség lényeges. A kereskedelmi oldalak a tulajdonos kérésére elrejtenek gépeket, a közösségiek általában nem. Ha tehát egy gép #emph[nincs a térképen], az még semmit nem jelent: lehet, hogy nem repül, lehet, hogy elrejtették, és lehet, hogy arrafelé nincs vevő.

#kep("/03_KEPEK_RENDEREK/fotok/torony.jpg", 126mm, "18.6", [Légiforgalmi irányítók Washington közelében. A nyilvános térkép ugyanazokból a jelekből él, de nem helyettesíti a radart.], vag: 78.6mm)

#tabla([Mit mond a jel, és mit nem?], ([kérdés], [hajó], [repülőgép],), (([állandó azonosító], [IMO-szám], [gyári szám, a hatjegyű kód változhat],), ([hatótáv a földön], [kb. 74 km], [néhány száz km, magasságtól függ],), ([kikapcsolható?], [igen], [igen],), ([hamisítható?], [igen], [igen],), ([mit nem árul el?], [mi a rakomány], [ki ül benne],),), (35.59, 29.34, 61.08,), egyben: true)

Az utolsó sor a legfontosabb. Egy magángép leszállt egy városban, ez tény. Hogy #emph[kinek] a gépe, azt a lajstromból lehet tudni. Hogy #emph[ki ült rajta], azt a jel nem mondja meg soha. A két állítás közé gyakran csúszik be egy harmadik, amelyet senki nem ellenőrzött.

== Mire jó mégis?

Sok mindenre. Kiderül, mikor ért be egy hajó, és állt-⁠e meg útközben a nyílt tengeren egy másik mellett. Kiderül, hogy egy tűzoltógép hányszor fordult. Újságírók kormánygépek útvonalából mutattak ki titkolt utazásokat; a huszonkilencedik fejezetben magyar példa is lesz. A biztosítók, a kikötők, a környezetvédők naponta használják.

A katonai és mentőgépeknél a jogi és erkölcsi mérce szigorúbb. Attól, hogy egy jel fogható, a pillanatnyi hely közlése még árthat valakinek. Az utólagos elemzés ritkán.

#lepesek([Egy hajó vagy gép követése], ([Azonosítsd az állandó számával, ne a nevével.], [Mentsd el a nyomvonalat képként #emph[és] adatként, az időzónával együtt.], [Nézd meg a hézagokat: hol szakad meg a jel, és volt-⁠e ott vevő?], [Keress független nyomot: műholdkép, kikötői napló, parti fénykép.], [Kérdezd meg, lehetséges-⁠e: nem ugrik-⁠e a nyom, nem megy-⁠e szárazföldön?], [A jelből csak a jármű mozgására következtess, az utasokra soha.],))

#place.flush()
#biz((("18.1", [A háromszáz bruttó tonna fölötti, nemzetközi úton járó hajóknak kötelező az AIS.]), ("18.2", [A jel kikapcsolható és hamisítható, mindkettőre van tudományosan leírt eset.]), ("18.3", [Az IMO-szám a hajótesthez tartozik.]), ("18.4", [Az ADS-B jele titkosítatlan.]),), (("18.5", [A hamis hadihajó-nyomok mögött szándékos megtévesztés állt.]),), (("18.6", [Ki készítette a hamis nyomokat, és mi volt vele a célja?]),))

#place.flush()
#fejezet(19, "Cégek és pénz", [Egy raktárt építő kft. tulajdonosa egy másik kft., azé egy harmadik, a sor végén pedig egy sziget áll. Aki végig akarja járni, annak nem titkos forrás kell, hanem türelem és egy ceruza.], c: lila)
2015-⁠ben egy ismeretlen megírta egy német újságnak, hogy adatokat adna. Tizenegy és fél millió irat jött, 2,6 terabájt, a panamai Mossack Fonseca ügyvédi iroda belső anyaga. A #emph[Süddeutsche Zeitung] nem tartotta meg magának. Nyolcvan országban több mint száz szerkesztőség dolgozott rajta egy évig, titokban, és 2016 áprilisában egyszerre közölték~#hiv(61).

#kep("/03_KEPEK_RENDEREK/fotok/kajman.jpg", 126mm, "19.1", [Grand Cayman műholdról. A Kajmán-szigeteken 2024 végén 88 833 lakosra 121 449 bejegyzett cég jutott.], vag: 59.1mm)

Az irat szivárgott, tehát #emph[nem] nyílt forrás. Ami utána történt, az viszont tankönyvi nyílt munka volt. A kiszivárgott nevet minden országban nyilvános cégjegyzékkel, tulajdoni lappal, vagyonnyilatkozattal vetették össze, és csak azt írták meg, ami ott is látszott. A szervezet később 214 488 külföldi cég alapadatait kereshetővé tette mindenkinek. A cégek otthona többnyire olyan sziget, ahol több a vállalkozás, mint az ember~#hiv(31).

== A tulajdonos nyomában

A cégek alapadatai nyilvánosak. Ez az ára annak, hogy a tulajdonos nem felel a saját házával a kft. adósságáért. A nyilvántartás ezért megmondja, ki a cég, hol van, ki írhat alá, és többnyire azt is, kié. A nehézség ott kezdődik, amikor a tulajdonos maga is cég.

#kep("/02_ILLUSZTRACIOK/ceghalo.svg", 126.0mm, "19.2", [Kitalált példa. A nyertes kft. mögött két ember és egy ismeretlen áll. Mekkora része kié?])

Az ábrát alulról fölfelé kell olvasni. A Raktár Kft. négyötöde a Deltáé, a Delta hatvan százaléka az Alfáé, az Alfa teljesen Kovács A.-é. A láncon #emph[szorozni] kell: 0,8-⁠szor 0,6-⁠szor 1, vagyis 48 százalék. Aki két úton is odaér, annál a két szorzatot össze kell adni. A példa végigszámolása a harmincadik fejezet egyik feladata.

A #emph[tényleges tulajdonos] az az ember, aki a lánc végén áll, és tényleg dönt vagy részesedik. A jog ezt százalékhoz köti, a valóság nem mindig. A háttérben maradó tulajdonosnak sok eszköze van: névleges igazgató, bizalmi vagyonkezelő, rokon, opciós szerződés. A papíron ezek közül egyik sem jogsértés, és a nyilvános iratokból sokszor csak annyi látszik, hogy #emph[itt megszakad a nyom]. Ezt is le kell írni.

#kepalvo("/03_KEPEK_RENDEREK/fotok/hmrc.jpg", 55.2mm, "19.3", [A brit adóhivatal plakátja 2014-⁠ből, az eltitkolt külföldi jövedelmek ellen.])

Az ötödik fejezetben szó volt arról, hogy a tényleges tulajdonosok jegyzéke 2022 óta nem nyitott mindenkinek~#hiv(10). A bíróság ugyanabban az ítéletben elismerte, hogy az újságíróknak és a pénzmosás ellen dolgozó civil szervezeteknek jogos érdekük lehet a betekintéshez. Aki ilyen munkát végez, annak tehát kérnie kell, nem lemondania róla.

== Hol keressünk?

#tabla([Egy cég nyilvános nyomai], ([forrás], [mit mond meg],), (([cégjegyzék], [alapítás, székhely, aláíró, tulajdonos, változások dátuma],), ([éves beszámoló], [bevétel, létszám, tartozás, kiegészítő melléklet],), ([közbeszerzési hirdetmény], [ki nyert, mennyiért, hányan indultak],), ([hatósági engedély], [telephely, környezeti és építési ügyek],), ([bírósági határozat], [viták, felszámolás],), ([szabadalom, védjegy], [kapcsolódó személyek, termékek],), ([álláshirdetés, szakmai oldal], [mivel foglalkozik #emph[valójában]],),), (47.22, 78.78,), egyben: true)

A legtöbbet nem az adat mondja, hanem a #emph[változás napja]. Mikor cserélték le az igazgatót? Hány héttel a pályázat kiírása előtt alapították a céget? A cégjegyzék ezeket napra pontosan őrzi. Aki időrendbe rakja őket, sokszor többet lát, mint aki a mérleget olvassa.

A magyar források listája a huszonkilencedik fejezetben és a D függelékben van.

== Az első számjegy

1881-⁠ben Simon Newcomb csillagász fölfigyelt rá, hogy a logaritmustáblázatok első lapjai kopottabbak a többinél. Az emberek gyakrabban kerestek egyessel kezdődő számot~#hiv(91). 1938-⁠ban Frank Benford fizikus húszezer adaton mutatta meg ugyanezt: folyókon, településeken, fizikai állandókon, újságcikkek számain~#hiv(14). Az ilyen adatok harminc százaléka egyessel kezdődik, és alig öt százaléka kilencessel.

#kep("/02_ILLUSZTRACIOK/benford.svg", 126.0mm, "19.4", [Valódi adat: 1561 magyarországi lakott hely népességének első számjegye. A vonal a várt gyakoriság.])

A könyvvizsgálók ezt gyanújelként használják, mert aki számokat talál ki, az első jegyeket rendszerint egyenletesebben szórja. Nagyon fontos, hogy csak #emph[gyanújel]. A törvény akkor várható, ha az adatok több nagyságrendet fognak át. Emberek magassága, irányítószámok, árak, választókörök szavazatai sokszor nem ilyenek. Aki egy választás eredményét ezzel az egy próbával nevezi csalásnak, az a módszert nem érti, vagy a hallgatóságában bízik.

#lepesek([Egy cég átvilágítása], ([Írd föl a pontos nevet, a cégjegyzékszámot és az adószámot. A név önmagában kevés.], [Töltsd le a cégadatokat, és rakd időrendbe a változásokat.], [Rajzold meg a tulajdonosi láncot, minden nyílra írj százalékot és dátumot.], [Szorozz a láncon, adj össze az utak között.], [Vesd össze a beszámolót azzal, amit a cég magáról mond.], [Jelöld meg, hol szakad meg a nyom.], [Névazonosságot soha ne kezelj azonosságnak: kell egy második adat is.],))

A legdrágább hiba ebben a műfajban a névrokon. Kovács Péterből sok ezer van. Ha a cikkben #emph[rossz] Kovács Péter szerepel, az nem pontatlanság, hanem sérelem, és a hatodik fejezet összes szép szabálya sem hozza helyre.

#place.flush()
#biz((("19.1", [A panamai iratokból 214 488 cég adatait tették kereshetővé.]), ("19.2", [A tulajdonosi láncon a részesedések szorzódnak, a párhuzamos utak összeadódnak.]), ("19.3", [Több nagyságrendet átfogó adatokban az első jegyek gyakorisága közel áll a Benford-törvényhez.]),), (("19.4", [A változások dátuma többet árul el egy cégről, mint egyetlen évi beszámoló.]),), (("19.5", [Hogyan lehet a visszaélést és a magánélet védelmét egyszerre szolgálni a tulajdonosi adatoknál?]),))

#place.flush()
#fejezet(20, "A háló rétegei", [2001\. január 13-⁠án valaki bejegyzett egy nevet: wikipedia.org. Két nappal később elindult a honlap. Az első dátumot ma is bárki lekérdezheti.], c: lila)
Egy honlap olyan, mint egy ház. Van homlokzata, amelyet a gazdája mutatni akar. És van helyrajzi száma, közműbekötése, építési naplója, amelyet a hivatal vezet. A homlokzat azt mondja, #emph[százéves családi vállalkozás vagyunk]. A napló azt, hogy a nevet három hete jegyezték be.

#kep("/02_ILLUSZTRACIOK/retegek.svg", 126.0mm, "20.1", [Egy honlap hét rétege a wikipedia.org példáján, 2026 decemberében. Mindegyiket más tartja nyilván.])

== A név

Az internet elején a gépek nevét egyetlen szövegfájlban vezették. Aki új gépet kötött a hálóra, az munkaidőben fölhívta Elizabeth Feinler hivatalát Kaliforniában, és ott beírták. 1983-⁠ban ezt váltotta föl a ma is működő névrendszer, a DNS, amely ugyanezt sok ezer kiszolgálón osztja szét.

A név gazdájáról szóló nyilvántartás is Feinler csoportjától ered. Sokáig WHOIS volt a neve; 2025. január 28. óta a nemzetközi végződéseknél az utódja, az RDAP a hiteles forrás~#hiv(60). Megmondja, mikor jegyezték be a nevet, ki a közvetítő, meddig érvényes. A tulajdonos nevét ma már ritkán. 2018, vagyis az európai adatvédelmi rendelet óta a magánszemélyek adatait kitakarják. A dátum viszont maradt, és a dátum sokszor elég.

== A cím és a szomszédok

A névhez cím tartozik, a címhez gép, a géphez cég, amely üzemelteti. Innen indul a leggyakoribb tévedés. Ha két honlap ugyanazon a címen lakik, az úgy hangzik, mintha rokonok lennének. Valójában egy olcsó szolgáltató egyetlen gépén több ezer idegen oldal él együtt, ahogy a panelházban a lakók. A nagy védelmi szolgáltatók mögött pedig a fél világ ugyanazokon a címeken látszik.

#kep("/03_KEPEK_RENDEREK/fotok/wmszerver.jpg", 126mm, "20.2", [A Wikimédia kiszolgálói. A felhő mindig valakinek a gépe, valahol, egy számlával.], vag: 71.3mm)

#tabla([Mit jelent, ha két honlapon közös valami?], ([közös jel], [mennyit ér],), (([hálózati cím], [keveset, ha a szolgáltató nagy],), ([kinézet, sablon], [szinte semmit, bárki megveheti],), ([bejegyzés napja és közvetítője], [önmagában keveset, tíz oldalnál már sokat],), ([névkiszolgáló, saját néven], [közepeset vagy sokat],), ([tanúsítvány, amelyben mindkét név benne van], [sokat],), ([mérőkód vagy hirdetési azonosító], [sokat, mert ugyanoda fut be a statisztika vagy a pénz],),), (58.27, 67.73,), egyben: true)

A #emph[mérőkód] egy rövid azonosító az oldal forrásában, amellyel a gazdája a látogatóit számolja. Aki húsz #emph[független] hírportált működtet, de lustaságból mindegyiken ugyanazt a mérőkódot használja, az elmondta magáról, amit titkolni akart. Több összehangolt álhírhálózat így bukott le.

== A tanúsítvány

A böngésző kis lakatja mögött tanúsítvány áll: egy hitelesítő cég igazolja, hogy a név és a kiszolgáló összetartozik. 2011-⁠ben betörtek egy holland hitelesítőhöz, a DigiNotarhoz, és hamis tanúsítványokat adtak ki a nevében. A válasz az lett, hogy minden kiadott tanúsítványt nyilvános, visszamenőleg nem módosítható naplóba kell írni~#hiv(71).

A naplót biztonsági okból találták ki, de az elemzőnek kincs. Látszik benne, mikor kapott egy név először tanúsítványt, és milyen #emph[más nevek] álltak mellette ugyanazon a papíron. Néha egy meg nem jelent termék neve is ott van, hetekkel a bejelentés előtt.

#kep("/03_KEPEK_RENDEREK/fotok/internet.jpg", 75.7mm, "20.3", [Az internet egy részének térképe 2005-⁠ből. Minden vonal két hálózati cím kapcsolata.])

== Meddig nézelődés?

2009-⁠ben John Matherly olyan keresőt indított, amely nem oldalakat gyűjt, hanem #emph[készülékeket]: kamerákat, útválasztókat, ipari vezérlőket. Sorra bekopog a címeken, és fölírja, mit felelnek. Találtak vele vízművek vezérlőjét és közlekedési lámpákat is.

Itt húzódik a határ, amelyről az ötödik fejezet szólt. Megnézni, mit gyűjtött a kereső, nyílt forrású munka. Rákapcsolódni a talált kamerára vagy kipróbálni egy gyári jelszót már nem az. A helyes lépés ilyenkor az, hogy szólunk a gazdájának vagy a nemzeti kibervédelmi intézetnek.

#kepalvo("/03_KEPEK_RENDEREK/fotok/kabel.jpg", 68.6mm, "20.4", [Tengeralatti kábelre figyelmeztető tábla Ausztráliában. A földrészek közti adat szinte mind a tengerfenéken utazik.])

== A tartalom is réteg

Végül maga az oldal. Az impresszum és az adatkezelési tájékoztató az Unióban kötelező, és aki hamis oldalt csinál, az gyakran #emph[másolja]: ilyenkor benne marad az eredeti cég neve. A képek fájlneve, a fordítási hibák, a megjegyzések a forráskódban, a munkatársak arcképei mind kereshetők. Ha a főszerkesztő fényképe egy képügynökség mintaképe, nem kell tovább keresni.

Régebbi állapotát a webarchívum őrzi. Érdemes megnézni az #emph[első] mentett napot. Sok komolynak látszó portál két éve még horgászbolt volt: a nevet a lejárta után megvette valaki, a jó hírével együtt.

#lepesek([Egy ismeretlen honlap, tíz perc alatt], ([Mikor jegyezték be a nevet?], [Mit mutat az archívum első mentése?], [Ki van megnevezve az impresszumban, és létezik-⁠e a cégjegyzékben?], [Milyen más nevek állnak a tanúsítványában?], [Van-e közös mérőkódja más oldalakkal?], [Honnan valók a képei?], [Mit írnak róla mások?], [Minden válasz mellé írd oda a lekérdezés idejét.],))

#place.flush()
#biz((("20.1", [A wikipedia.org nevet 2001. január 13-⁠án jegyezték be. 2025. január 28. óta a nemzetközi végződések hiteles nyilvántartása az RDAP.]), ("20.2", [A nyilvánosan megbízható tanúsítványok nyilvános naplóba kerülnek.]), ("20.3", [A közös hálózati cím önmagában nem bizonyít kapcsolatot.]),), (("20.4", [A közös mérőkód ugyanarra az üzemeltetőre vagy ügynökségre utal.]),), (("20.5", [Mennyi marad a nyilvántartásokból, ha az adatvédelem tovább szigorodik?]),))

#place.flush()
#fejezet(21, "Emberek a hálón", [Négy hely és négy időpont. Ennyi elég ahhoz, hogy másfél millió ember közül kiválasszuk azt az egyet, aki mindegyiken ott volt.], c: lila)
2013-⁠ban négy kutató tizenöt hónapnyi mobiltelefon-adatot vizsgált. Név nem volt benne, telefonszám sem, csak az, hogy egy készülék melyik órában melyik torony közelében járt. Négy véletlenszerű pont az emberek kilencvenöt százalékát egyértelműen kijelölte~#hiv(25).

#kep("/03_KEPEK_RENDEREK/fotok/telefonok.jpg", 126mm, "21.1", [Kézben tartott telefon egy autóban. A készülék közben is tudja, melyik torony mellett jár.], vag: 81.0mm)

A mozgásunk olyan egyedi, mint az ujjlenyomatunk. Aki tudja, hogy valaki hétfőn reggel a fogorvosnál volt, délben a hivatalban, este az edzésen, az a #emph[névtelen] adatbázisban is megtalálja. És vele együtt azt is, hol járt kedden.

== A névtelen adat

Latanya Sweeney informatikus az 1990-⁠es években megmutatta, milyen vékony a függöny. Massachusetts államban név nélkül adtak ki kórházi adatokat, de benne maradt az irányítószám, a születési nap és a nem. A cambridge-i választói névjegyzékben, amelyet bárki megvehetett, a kormányzó születésnapja hat emberé volt. Közülük három volt férfi, és egyetlen lakott az ő körzetében. Így került elő a kormányzó kórlapja~#hiv(114).

Ebből két dolog következik, és mindkettő a kutatót kötelezi. Ha #emph[mi] adunk ki névtelenített adatot, gondoljunk arra, mivel lehet összekapcsolni. Ha #emph[mi] találunk ilyet, ne kapcsoljuk össze csak azért, mert lehet.

== Ki számít egy hálózatban?

A közösségi oldalakon mindenki a követők számát nézi. A hálózatkutatás fél évszázada tudja, hogy ez félrevezet. Linton Freeman szociológus 1977-⁠ben egy másik mérőszámot javasolt: hányszor vezet át valakin #emph[két másik ember] közt a legrövidebb út~#hiv(43).

#kep("/02_ILLUSZTRACIOK/halozat.svg", 126.0mm, "21.2", [Kitalált hálózat. Akinek a legtöbb kapcsolata van, nem biztos, hogy a legfontosabb.])

Az ábrán A és B a leghangosabb, a legfontosabb mégis H. Ha ő kilép, a két csoport nem tud egymásról. Az ilyen közvetítő néha kereskedő, néha fordító, néha az, aki egy álhírt az egyik nyelvről átvisz a másikra.

Mark Granovetter ugyanezt egy hétköznapi kérdésből vezette le: kitől hallanak az emberek az új állásukról? Nem a barátaiktól, hanem ritkán látott ismerősöktől~#hiv(48). A barátaink ugyanazt tudják, amit mi. Az új hír a gyenge szálakon érkezik. Aki tehát azt keresi, hogyan jutott át egy történet egyik közegből a másikba, a ritka kapcsolatokat nézze, ne a sűrűket.

== Az óra elárul

Az emberek alszanak. Ez a legmegbízhatóbb szokásuk.

#kep("/02_ILLUSZTRACIOK/oranap.svg", 126.0mm, "21.3", [Mikor olvassák a magyar, a japán és a portugál Wikipédiát? A mélypont mindenhol a helyi hajnal, 2026 decemberében mérve.])

Ha egy fiók hónapokon át ír, és minden nap ugyanabban a hat-hét órában hallgat, akkor valószínűsíthető, melyik időzónában él. Az eredmény sáv, nem pont. Vannak éjszakai műszakosok, időzített bejegyzések, és több ember által kezelt fiókok. Az utóbbiak néha azzal buknak le, hogy #emph[soha] nem alszanak, vagy hogy munkanapokon nyolctól ötig lelkesednek.

Ugyanez a módszer a #emph[magánembernél] a napirendjét adja ki, vagyis azt, mikor nincs otthon. Ugyanaz a számítás tehát egy befolyásolási kampánynál közérdek, egy szomszédnál zaklatás.

== Gépek vagy emberek?

A hamis hírekért a robotokat szokás hibáztatni. A legnagyobb vizsgálat, amely a Twitter első tizenegy évének ellenőrzött híreit nézte végig, mást talált. A hamis hírek gyorsabban, messzebbre és több emberhez jutottak el, mint az igazak. Amikor a kutatók kivették az adatból a robotokat, az eredmény #emph[nem változott]~#hiv(127). A robot az igazat és a hamisat egyformán gyorsította. A különbséget az emberek tették, akik az újat, a meglepőt és a fölháborítót adják tovább.

Az összehangolt fiókok azért léteznek. Jeleik vannak, és ezek csak együtt érnek valamit.

#tabla([Összehangoltság jelei, és az ártatlan magyarázat], ([jel], [mi más lehet?],), (([ugyanaz a mondat, ugyanabban a percben], [megosztás gomb, közös felhívás],), ([egyszerre létrehozott fiókok], [iskolai feladat, új közösség],), ([nincs saját tartalom, csak továbbadás], [sok valódi ember is így használja],), ([géppel rajzolt arckép], [szégyenlős felhasználó],), ([munkaidő szerinti ritmus], [tényleg a munkahelyén olvas],), ([hirtelen nyelv- vagy témaváltás], [eladott, föltört fiók],),), (66.20, 59.80,), egyben: true)

A jobb oldali oszlop a fontosabb. Embereket nevezni robotnak vagy ügynöknek azért, mert nem értünk velük egyet, a nyílt forrású munka egyik legrondább hibája.

== Mérték

Sir David Omand, a brit elektronikus hírszerzés korábbi vezetője 2012-⁠ben azt javasolta, hogy a közösségi oldalak megfigyelésének legyen saját neve és saját szabálya, mert az állam könnyen azt hiszi, hogy ami nyilvános, az korlátlan~#hiv(100). Az érvelése magánemberre is áll: a behatolásnak arányban kell lennie a céllal, és a legenyhébb eszközzel kell kezdeni.

Hogy mi történik mérték nélkül, azt Argentína megmutatta. 2020 áprilisában egy húszéves fiatal azzal viccelt a Twitteren, hogy késik a járványsegély. A védői szerint a csendőrség három szóra keresett: #emph[fosztogatás, karantén, Argentína]. A vicc fönnakadt a szűrőn, büntetőeljárás lett belőle, a végén fölmentés. Egy buenos airesi kutatóközpont 2023-⁠ban öt latin-amerikai országot hasonlított össze, és egyikben sem talált olyan törvényt, amely megmondja, meddig mehet el az állam a nyílt oldalak figyelésében~#hiv(133).

#lepesek([Egy fiók megítélése], ([Mikor jött létre, és mi volt az első bejegyzése?], [Mióta hívják így? Volt-e más neve?], [Van-e saját képe, saját élménye, hibája?], [Mikor ír, és mikor hallgat?], [Kikkel beszél #emph[oda-vissza], nem csak továbbad?], [Honnan való az arcképe?], [Mi az ártatlan magyarázat minden gyanús jelre?], [Szükséged van-e a nevére, vagy elég a szerepe?],))

#place.flush()
#biz((("21.1", [Négy tér-idő pont egy másfél milliós adatbázisban az emberek 95 százalékát egyértelműen azonosította.]), ("21.2", [A Twitteren a hamis hírek gyorsabban terjedtek az igazaknál, és ezt nem a robotok okozták.]), ("21.3", [A hálózatban a legtöbb kapcsolat nem azonos a legnagyobb jelentőséggel.]),), (("21.4", [Az aktivitás napi ritmusából az időzóna többnyire megbecsülhető.]),), (("21.5", [Hol kezdődik a megfigyelés, ha a nézőnek nincs hatalma, csak ideje?]),))

#place.flush()
#fejezet(22, "Gépi kép, gépi szöveg", [A fejezet első képén látható nőt soha senki nem látta. Nem azért, mert elrejtőzött, hanem mert nincs.], c: lila)
#kep("/03_KEPEK_RENDEREK/fotok/ganarc.jpg", 70.5mm, "22.1", [Géppel rajzolt arc. A képen látható nő nem létezik, a haja szálai sem.])

Ezt az arcot egy program készítette, amely sok ezer valódi fényképből tanulta meg, milyen egy arc. Jó útlevélkép lenne, csak nincs kihez.

2022-⁠ben Sophie Nightingale és Hany Farid megnézte, meg tudják-⁠e különböztetni az emberek az ilyen arcokat a valódiaktól. Nem tudták. A találati arány ötven százalék alatt maradt, vagyis egy feldobott érme jobban teljesített volna. Rövid képzés után is csak ötvenkilenc lett. Ráadásul a gépi arcokat valamivel #emph[megbízhatóbbnak] ítélték~#hiv(93). Az átlagos arc bizalmat kelt, és a gép átlagokból dolgozik.

== Ne az ujjakat számold!

Néhány éve még tanítani lehetett a hibákat: hat ujj, elfolyó fülbevaló, olvashatatlan felirat. Ezek sorra eltűnnek, mert a programok készítői ugyanazt a listát olvassák, amit mi. Aki a hibák keresésére építi a módszerét, az minden évben kezdheti elölről, és közben minden ügyetlen #emph[valódi] képet hamisnak néz.

A géppel végzett ellenőrzés sem végső szó. Egy amerikai kísérletben több mint tizenötezer ember nézett videókat, és ugyanezeket egy akkoriban élvonalbeli felismerő program is értékelte. Az emberek és a gép nagyjából egyformán jók voltak, #emph[másban] tévedtek, együtt pedig jobbak lettek. Ha viszont a gép rosszul mondta, az embereket is elrontotta: feladták a helyes véleményüket~#hiv(49). A felismerő tehát tanú, nem bíró.

Ami nem évül el, az a könyv eddigi része. Hol készült? Mikor? Ki tette föl először? Ki látta még ugyanezt máshonnan? Egy valódi robbanásnak sok szemtanúja van, sok szögből. Egy kitaláltnak egyetlen szép képe.

== Néhány perc a tőzsdén

2023\. május 22-⁠én, hétfő reggel egy fekete füstöt mutató kép terjedt el azzal, hogy robbanás történt a Pentagonnál. Egy fizetett kék pipával ellátott fiók is továbbadta. A tőzsdei árak néhány percre megbillentek, aztán visszatértek. A megyei tűzoltóság rövid üzenetben cáfolta: nincs robbanás.

A képen csak kerítés, fű és egy épület volt, amely nem egyezett a Pentagonnal. Aki föltette volna a #emph[hol] kérdést, két perc alatt eldönthette volna. Aki a #emph[valódi-⁠e] kérdésre várt választ egy programtól, az lekésett róla.

2022\. március 16-⁠án egy másik próbálkozás bukott meg ugyanígy. Egyperces videón az ukrán elnök látszólag megadásra szólította föl a katonáit. A mozgás merev volt, a hang mély, és az elnök kevéssel később saját felvételen válaszolt. Az ukránokat ráadásul előre figyelmeztették, hogy ilyesmi jöhet. A legolcsóbb védelem az volt, hogy #emph[számítottak rá].

== A fordított haszon

A hamisítás lehetősége a valódi felvételnek is árt. Akit rajtakapnak, az ezentúl legyinthet: #emph[ezt gép csinálta]. Bíróságon és politikában is hallani már. Ezért fontosabb lett az, amiről a kilencedik fejezet szólt: az első feltöltés, az eredeti fájl, a lenyomat, a több független felvétel. Nem a hamisat kell csak leleplezni tudni, hanem a valódit #emph[megvédeni].

== Aláírt képek

2021-⁠ben gyártók, szerkesztőségek és szoftvercégek szövetséget alapítottak, hogy a képek magukkal vigyék az eredetüket~#hiv(20). A fényképezőgép aláírja a felvételt, a szerkesztőprogram a változtatást, a lap a közlést. Az olvasó végigkövetheti a láncot.

#kep("/02_ILLUSZTRACIOK/eredet.svg", 126.0mm, "22.2", [Az aláírások lánca. Egyetlen képernyőkép megszakítja.])

Az ötlet jó, és két dolgot nem tud. Az aláírás #emph[hiánya] semmit nem jelent, mert a képek túlnyomó többségének nincs. A #emph[megléte] sem mondja meg, hogy a jelenet igaz, csak azt, hogy a gép ezt látta. Cottingley tündérei is hibátlan aláírást kaptak volna.

A jog is mozdul. Az uniós rendelet előírja, hogy aki valódinak látszó, géppel előállított képet, hangot vagy videót közöl, az jelezze~#hiv(9). A tisztességesek jelezni fogják.

== A szöveg, amely mindent tud

2023-⁠ban egy New York-i ügyvéd beadványt nyújtott be egy légitársaság ellen, és hat korábbi ítéletre hivatkozott. Az ellenfél egyiket sem találta. A bíró sem. Az ítéleteket egy szövegíró program találta ki, bírák nevével, ügyszámmal, idézetekkel. Az ügyvéd megkérdezte a programot, hogy valódiak-⁠e, és az igennel felelt. A bíróság ötezer dolláros bírságot szabott ki~#hiv(76).

A program nem hazudott, mert nem is állított semmit. Olyan szöveget írt, amilyen ezen a helyen állni szokott. A hiba ott történt, ahol az ember nem nyitotta ki a hivatkozást.

#tabla([Mire jó a gép a nyílt forrású munkában?], ([feladat], [használható?], [feltétel],), (([nyers fordítás], [igen], [fontos mondatot ember is nézzen meg],), ([hang leírása szöveggé], [igen], [neveket, számokat visszahallgatni],), ([ezer irat átnézése], [igen, előválogatásra], [mintán mérd meg, mennyit hagy ki],), ([kép helyének megtippelése], [ötletnek], [a bizonyítás úgyis a tiéd],), ([összefoglalás], [óvatosan], [minden állítás mellé eredeti hely],), ([tény forrásaként], [soha], [–],),), (40.31, 34.33, 51.36,), egyben: true)

Három szabály elég. A gép #emph[jelöltet] ad, nem választ. Bizalmas anyagot nem kap. És a naplóba beírjuk, mit kérdeztünk tőle és mit felelt, mert holnap mást fog.

#lepesek([Gyanús kép vagy videó, gépi gyanúval], ([Tedd föl a négy régi kérdést: hol, mikor, ki, miért.], [Keresd meg az első közlést és a legnagyobb változatot.], [Van-e más felvétel ugyanarról, más szögből?], [Nézd meg, van-e benne aláírt eredetadat.], [Futtass le két különböző felismerőt, és kezeld tanúnak őket.], [Kérdezd meg azt, akinek látnia kellett volna.], [Ha nem dönthető el, írd ezt.],))

#place.flush()
#biz((("22.1", [Egy 2022-⁠es vizsgálatban az emberek a gépi arcokat nem tudták megkülönböztetni a valódiaktól.]), ("22.2", [A felismerő programok hibás tanácsa az embert is megtéveszti.]), ("22.3", [A 2023-⁠as Pentagon-kép hamis volt, a helyi tűzoltóság cáfolta.]), ("22.4", [Egy New York-i bíróság 2023-⁠ban kitalált ítéletekre hivatkozó ügyvédeket bírságolt meg.]),), (("22.5", [A hely, az idő és az első közlés vizsgálata tartósabb módszer, mint a képi hibák keresése.]),), (("22.6", [Hogyan bizonyítja valaki öt év múlva, hogy egy róla készült kép #emph[nem] valódi?]),))

#place.flush()
#pagebreak(weak: true)
#resz([Negyedik rész], [Esetek], 4, okker, ((23, [MH17]), (24, [Zelevet]), (25, [Bejrút]), (26, [Üres csempék]), (27, [Háború nyílt képpel]), (28, [Járvány és földrengés]), (29, [Magyar nyílt források]),))

#fejezet(23, "MH17", [2014\. július 17-⁠én egy utasszállító gép lezuhant Kelet-Ukrajnában. Kétszázkilencvennyolcan haltak meg. Három nappal korábban indult el egy kis honlap, amelynek a neve egy mesére utalt.], c: okker)
A Malaysia Airlines 17-⁠es járata Amszterdamból tartott Kuala Lumpurba. Helyi idő szerint 16 óra 20 perckor tíz kilométer magasan darabokra szakadt. A roncsok ötven négyzetkilométeren szóródtak szét egy olyan vidéken, ahol háború volt, és ahová a vizsgálók napokig nem juthattak el. Nyolcvan utas nem volt még tizennyolc éves.

#kep("/03_KEPEK_RENDEREK/fotok/mh17emlek.jpg", 126mm, "23.1", [Virágok az amszterdami Schiphol repülőtéren 2014 júliusában.], vag: 84.0mm)

A helyszínt fegyveresek őrizték. A háló nyitva volt.

== Egy teherautó útja

Aznap délelőtt és délután több, egymást nem ismerő ember fényképezett le ugyanazon az úton egy föltűnő járművet: egy alacsony trélert, rajta egy álcázott, lánctalpas rakétaindítót. Az Associated Press tudósítója a saját szemével látta Sznyizsnében, tizenhat kilométerre attól a helytől, ahol a gép később lezuhant.

#kep("/03_KEPEK_RENDEREK/fotok/buk.jpg", 126mm, "23.2", [A Buk légvédelmi rendszer járművei egy bemutatón. Középen az indítójármű, a felső részén a rakétákkal.], vag: 79.5mm)

A képek mellé senki nem írt pontos helyet. A tizenötödik fejezet módszere kellett hozzá: reklámtábla, fasor, útkereszteződés, egy üzlet felirata. Aztán a tizenhatodiké: az árnyékok iránya megadta az órát. Ha a pontokat időrendbe rakjuk, egyetlen út rajzolódik ki, nyugatról keletre.

#kep("/02_ILLUSZTRACIOK/mh17.svg", 126.0mm, "23.3", [A jármű útja 2014. július 17-⁠én a nyilvános felvételek és a nyomozás alapján.])

Két évvel később egy műholdkép is előkerült a délelőttről. Ugyanaz a jármű látszik rajta Makijivkában, öt órával a robbanás előtt. Aki 2014-⁠ben a képekből dolgozott, azt a hely és az időpont is igazolta.

== Ugyanaz a gép?

#kepalvo("/03_KEPEK_RENDEREK/fotok/patkanyok.jpg", 85.0mm, "23.4", [A mese Gustave Doré rajzán. Mindenki egyetért abban, hogy a macskára csengő kell. A kérdés csak az, ki köti rá.])

A negyedik fejezetben szereplő #emph[Bellingcat] három napja létezett. A nevét arról a meséről kapta, amelyben az egerek csengőt akarnak kötni a macska nyakába. Néhány önkéntese azt a kérdést kezdte vizsgálni, honnan jött az indító. Orosz katonák és járókelők júniusi képei között kerestek olyan oszlopot, amely Kurszkból a határ felé tartott, és a járműveket egyenként összehasonlították: hol horpadt az oldallemez, hol kopott a festés, melyik kerék más. Egyetlen jármű sérülései egyeztek~#hiv(13).

A következtetésük az volt, hogy az indító az orosz hadsereg 53. légvédelmi rakétadandárjáé. A cikk nem kért bizalmat. Minden képhez odaírta, honnan való, és bárki megismételhette az összehasonlítást.

== A hivatal útja

A hivatalos vizsgálat mást is látott: roncsokat, repeszeket, lehallgatott beszélgetéseket, tanúkat. Lassabban haladt, és más mércével mért.

#kep("/03_KEPEK_RENDEREK/fotok/mh17hely.jpg", 126mm, "23.5", [Holland és ausztrál rendőrök a gép egy darabjánál a napraforgóföldek között.], vag: 84.0mm)

#tabla([Tizenegy év], ([mikor], [ki], [mit állapított meg],), (([2015\. október], [Holland Biztonsági Tanács], [egy Buk rakéta robbanófeje végzett a géppel],), ([2016\. szeptember], [nemzetközi nyomozócsoport], [az indítás helye egy mező Pervomajszke mellett, az indító Oroszországból jött és oda ment vissza],), ([2018\. május], [ugyanaz], [az indító az orosz 53. dandáré],), ([2022\. november], [hágai bíróság], [három vádlott életfogytig, egy fölmentve],), ([2025\. július], [Emberi Jogok Európai Bírósága], [Oroszország felelős],),), (32.02, 28.58, 65.95,), egyben: true)

A két út ugyanoda ért~#hiv(30, 33, 64, 107). Ez a fejezet legfontosabb mondata, és könnyű félreérteni. Nem azt jelenti, hogy az önkéntesek helyettesítették a nyomozást. Azt jelenti, hogy két #emph[különböző] módszer, külön adatokból, ugyanazt találta. A nyilvános képek önmagukban senkit nem ítéltek el. A nyomozás viszont fölhasználta őket, és tanúkat is ezeken az oldalakon át keresett.

== A másik kép

2014 novemberében az orosz első csatorna kiszivárgottnak mondott kémműholdképet mutatott be, amelyen egy vadászgép éppen rakétát lő az utasszállítóra. Szenzáció lett volna. A nézők azonnal szétszedték. A két gép a tájhoz képest óriási volt, vagyis valaki rámásolta őket egy térképre. Később kiderült, hogy a képet egy orosz fórumon találták. A csatorna vezetője 2019-⁠ben emberi hibának nevezte.

Ez a kép fordított irányból tanít. Aki hamisít, annak #emph[minden] részletet el kell találnia: a méretet, a felhőt, az árnyékot, a festést. Aki ellenőriz, annak elég egyetlen hiba.

== Mit tanít ez az ügy?

Az első órák zajában négy-öt magyarázat keringett, és mindegyiknek megvoltak a hívei. Ami végül megmaradt, azt nem a hangerő döntötte el, hanem három unalmas dolog. Az első képeket #emph[lementették], mielőtt a feltöltők törölték volna őket. Minden képről külön megállapították, hol és mikor készült. És az állítások olyan alakban jelentek meg, hogy meg lehetett cáfolni őket.

Az utolsó ítélet tizenegy évvel a zuhanás után született, és a három elítélt közül a hágai döntés miatt senki nem ül börtönben. A nyílt forrás a tényt tudta megadni. A többi nem rajta múlt.

#place.flush()
#biz((("23.1", [Az MH17-⁠et Buk rakéta lőtte le, az indítás helye egy szakadár ellenőrzés alatt álló mező volt.]), ("23.2", [Az indító az orosz 53. légvédelmi rakétadandáré.]), ("23.3", [A hágai bíróság 2022-⁠ben három embert távollétében elítélt.]), ("23.4", [Az orosz csatornán bemutatott „műholdkép” hamisítvány volt.]),), (("23.5", [A nyilvános fényképek és videók gyors mentése nélkül a jármű útja nem lett volna ilyen pontosan leírható.]),), (("23.6", [Ki adta a parancsot az indításra, és mit hittek, mire lőnek?]),))

#place.flush()
#fejezet(24, "Zelevet", [2018 júliusában egy videó terjedt el. Katonák két nőt és két kisgyereket vezettek egy földúton. A kormány azt mondta, álhír. Egy hegygerinc mást mondott.], c: okker)
Ezt a fejezetet nehéz olvasni. A felvételen a katonák bekötik az áldozatok szemét, és lelövik őket. A képet itt nem mutatjuk, és a részleteit sem írjuk le. A módszert viszont érdemes végigjárni, mert kevés tisztább példa van rá, hogyan lesz egy névtelen videóból bírósági ítélet.

A közösségi oldalakon azonnal elkezdődött a találgatás: Kamerun? Mali? A kameruni tájékoztatási miniszter július 11-⁠én #emph[álhírnek] nevezte a felvételt. Azt állította, hogy a látható fegyverek és ruhák nem a kameruni hadseregéi. A BBC afrikai vizsgálócsoportja és néhány önkéntes három hónapig dolgozott rajta~#hiv(11).

#kep("/03_KEPEK_RENDEREK/fotok/mandara.jpg", 126mm, "24.1", [A Mandara-hegység Észak-Kamerunban. A vulkáni kúpok vonala minden pontról más.], vag: 68.6mm)

== Hol?

A videó elején néhány másodpercig egy hegyvonal látszik a háttérben. Ennyi volt a kiindulás. A csoport műholdas térképek domborzatából próbálta megtalálni a gerincet, először sikertelenül. Végül egy külső ember írta meg, hogy a határ közelében, Zelevet falu mellett nézzék. A vonal egyezett.

Egy egyező hegyvonal még nem bizonyíték. Lassítva nézték a felvételt, és sorra vették a kisebb jegyeket: az út kanyarját, a fák helyét, épületeket. Mindegyiket megkeresték a műholdképen is. Az a hely volt~#hiv(105).

#kep("/03_KEPEK_RENDEREK/fotok/mandara2.jpg", 126mm, "24.2", [A Mandara-hegység egy másik nézetből. A helyi tudás, amely fölismeri, gyakran gyorsabb a gépnél.], vag: 81.0mm)

== Mikor?

Ezután következett a könyv egyik legszebb gondolatmenete. A csoport nem egyetlen órát keresett, hanem sok pontatlant, és egymásra fektette őket.

#kep("/02_ILLUSZTRACIOK/zelevet.svg", 126.0mm, "24.3", [Négy pontatlan óra. Ahol mind a négy egyszerre lehetséges, ott a válasz.])

Az egyik épület, amely a képen áll, 2014 novemberében a műholdképen még nincs ott. Tehát a videó #emph[később] készült. Egy másik épület, amely a képen szintén látszik, 2016 februárjára eltűnt. Tehát #emph[korábban]. A talaj száraz, vagyis az évszak január és április közé esik. Ezzel két lehetőség maradt: 2015 vagy 2016 eleje.

A döntést a katonák árnyéka hozta meg. Az úton vonuló emberek #emph[mozgó napórák] voltak, írta a csoport. Az irányból és a hosszúságból kijött a Nap magassága, abból két hét: március 20. és április 5. között. Ez 2016-⁠ban már késő lett volna, mert az épület addigra eltűnt. Maradt 2015.

Egyik adat sem volt pontos önmagában. A módszer lényege az, hogy a hibáik #emph[különbözők], tehát nem egyszerre tévednek.

== Kik?

A fegyverek közt volt egy szerb gyártmányú gépkarabély, amely Afrikának ezen a részén ritka, de a kameruni hadsereg egyes egységei használják. A helyszín 880 méterre feküdt a hadsereg egyik állásától. Ez megmagyarázta a könnyű öltözetet is, amelyre a miniszter hivatkozott: a katonák a szomszédból jöttek.

Augusztusban a kormány irányt váltott, és közölte, hogy hét katonát őrizetbe vett, a nevüket is megadta. A csoport a listát összevetette azzal, amit a videóban egymásnak kiáltottak, és nyilvános közösségi oldalakkal. Három embert azonosított. A neveket csak ezután, a kormány listájával és tanúkkal is alátámasztva közölték.

== Aztán

2020 szeptemberében a yaoundéi katonai bíróság négy katonát tíz évre, egyet két évre ítélt, kettőt fölmentett~#hiv(59). A tárgyalás zárt ajtók mögött folyt, és a jogvédők ezt bírálták. Mégis ritka dolog történt: egy kormány, amely 2018 júliusában még álhírről beszélt, két év múlva a saját bíróságán ismerte el, hogy a videó igaz.

#lepesek([Amit ebből a munkából érdemes eltenni], ([A tagadás is adat: a miniszter pontosan megmondta, mit kell ellenőrizni.], [Kérj segítséget. A helyet egy kívülálló találta meg.], [Sok gyenge óra együtt erősebb, mint egyetlen erős.], [A név utoljára jött, és két külön forrásból.], [A közlés óvatos volt: a gyilkosságot magát nem mutatták.],))

A csoport egyik tagja azt mondta később, hogy ő egyszerűen szeret műholdképeket nézegetni. A kezdőknek azt tanácsolta, induljanak kicsiben, keressék meg például a szomszéd macskáját. Az eszköz valóban ugyanaz. A tét nem.

#place.flush()
#biz((("24.1", [A felvétel a kameruni Zelevet közelében készült, a vizsgálat szerint 2015. március 20. és április 5. között.]), ("24.2", [A kameruni kormány 2018 júliusában álhírnek nevezte, augusztusban hét katona őrizetbe vételét jelentette be. 2020-⁠ban öt katonát elítéltek, kettőt fölmentettek.]),), (("24.3", [A nemzetközi nyilvánosság nélkül nem lett volna eljárás.]),), (("24.4", [Ki adott parancsot, és hány hasonló eset maradt felvétel nélkül?]),))

#place.flush()
#fejezet(25, "Bejrút", [2020\. augusztus 4-⁠én, 18 óra 7 perckor sok bejrúti az ablakban állt, és a kikötő füstjét filmezte. Harmincöt másodperccel később ezek a videók mérőműszerré váltak.], c: okker)
A második robbanás levitte a kikötőt, és kárt tett tíz kilométerrel odébb is. Legalább 218-⁠an meghaltak, hétezren megsérültek, háromszázezer ember veszítette el az otthonát. A lökéshullámot Cipruson is érezték.

#kep("/03_KEPEK_RENDEREK/fotok/bejrut.jpg", 126mm, "25.1", [A bejrúti kikötő tizenegy nappal a robbanás után. A gabonasiló egy része 2022-⁠ben leomlott.], vag: 38.2mm)

Az első órákban bombáról, rakétáról, atomfegyverről írtak. A fehér, gyűrű alakú felhő sokakat megijesztett, pedig a párás levegőben minden nagy robbanás ilyet kelt. A valódi ok hat éve egy raktárban állt, és nyilvános iratok beszéltek róla.

== Mekkora volt?

A Sheffieldi Egyetem robbanáskutatói a telefonok felvételeihez fordultak. Az ötlet iskolai. A fényt azonnal látjuk, a hangot később halljuk. Ha a videón megszámoljuk a képkockákat a fölvillanás és a lökéshullám megérkezése között, megvan az #emph[idő]. Ha megkeressük, honnan készült a felvétel, megvan a #emph[távolság]. A kettőből kiszámolható, mekkora töltet kellett hozzá, mert a nagyobb robbanás hulláma eleinte gyorsabb a hangnál.

#kep("/02_ILLUSZTRACIOK/bejrut.svg", 126.0mm, "25.2", [A lökéshullám érkezése a távolság függvényében. A három piros pont egyetlen videó három épülete.])

Tizenhat videót találtak, amelynek a helye megállapítható volt, összesen harmincnyolc mérhető ponttal, nyolcvanöt métertől majdnem két és fél kilométerig. A legjobb becslés ötszáz tonna TNT-nek megfelelő robbanás lett, ésszerű felső határnak pedig 1120 tonnát adtak meg~#hiv(108). A raktárban 2750 tonna ammónium-nitrát volt; ez gyengébb anyag, és nem is robban föl belőle minden.

Közben mások egészen más úton jártak. Földrengésjelzők, víz alatti mikrofonok és hanghullámmérők adataiból 0,5 és 1,1 kilotonna közötti értéket kaptak. Két módszer, amelynek semmi köze egymáshoz, ugyanoda mutatott. Az MH17 után ez a második eset, hogy a megerősítést nem az ismétlés, hanem a #emph[különbözőség] adja.

A cikkben van egy tanulságos mondat. Az első, gyors becslés ezer-ezerötszáz tonna volt, vagyis a duplája-háromszorosa. Azért, mert némelyik videóból feltöltéskor vagy letöltéskor #emph[képkockák vesztek el]. Kevesebb kocka, rövidebb idő, nagyobb robbanás. A kutatók újramérték, és kijavították a számot. A mentésről szóló fejezet egyik szabálya, az #emph[eredeti fájl], így ért ötszáz tonnát.

== Honnan jött?

A rakomány története papíron végigkövethető. 2013 szeptemberében a #emph[Rhosus] nevű, moldovai lobogójú hajó 2750 tonna ammónium-nitráttal indult Grúziából Mozambikba. Novemberben befutott Bejrútba, és nem mehetett tovább. A tulajdonosa magára hagyta a hajót, a legénység hónapokig a fedélzeten rekedt. 2014-⁠ben bírósági döntéssel partra vitték a rakományt, a 12-⁠es raktárba. A hajó 2018-⁠ban a kikötőben elsüllyedt.

#kep("/03_KEPEK_RENDEREK/fotok/rhosus.jpg", 126mm, "25.3", [Jobbra a Rhosus Bejrútban, 2017 októberében. Négy hónappal később elsüllyedt.], vag: 39.5mm)

Nyilvános volt a hajó útvonala és a kikötői vizsgálat eredménye. Egy hajókövető oldal már 2014 júliusában cikket írt a rekedt legénységről, és a címében #emph[úszó bombának] nevezte a hajót. A vámosok legalább hatszor írtak a bíróságnak, hogy vigyék el a rakományt. Az adat tehát évekig ott feküdt, részben a hálón, részben egy fiókban. A kérdést nem tette föl az, akinek hatalma volt cselekedni.

#tabla([Ami nyílt forrásból megállapítható volt, és ami nem], ([kérdés], [forrás], [válasz],), (([mekkora volt a robbanás?], [16 videó, térkép], [kb. 0,5 kilotonna],), ([mi robbant föl?], [közlemények, a felhő színe, az erő], [ammónium-nitrát],), ([hogyan került oda?], [hajónapló, szaklap, bírósági irat], [a Rhosus rakománya volt],), ([mitől gyulladt meg?], [ellentmondó közlések], [nem dönthető el],), ([ki tudott róla?], [kiszivárgott levelek], [részben],),), (38.71, 49.75, 37.54,), egyben: true)

== Ugyanez egy házzal

A módszer nemcsak robbanásra jó. 2018. január 15-⁠én nagyjából ötszáz rendőr és katona vett körül egy házat Caracas mellett. Délutánra a benne lévő hét ember és két támadó halott volt. Újságírók és építészek több mint hatvan fényképet, videót, hangfájlt és üzenetet helyeztek el egyetlen térbeli modellben, percre és helyre. A modellből kiderült, melyik háromnegyed órában haltak meg a házban lévők. Az nem derült ki, hogy ki lőtt először, és ezt a szerzők le is írták~#hiv(40).

== A hiányzó kocka

Bejrút azért került a könyvbe, mert megmutatja, mit ér a pontosság. Ugyanarról a robbanásról két szám született, a különbség oka egy láthatatlan technikai részlet volt, és a szerzők nem hallgatták el. Az olvasónak abból, hogy valaki kijavítja magát, bizalmat kell merítenie, nem gyanút.

Van egy emberi tanulsága is. Sokakat a kitört üveg sebzett meg, miközben az ablakból nézték a füstöt. A fény után csak néhány másodperc van a lökéshullámig. Aki messziről nagy villanást lát, az ne a telefont emelje föl, hanem lépjen el az üveg mellől.

#place.flush()
#biz((("25.1", [A bejrúti robbanást a 12-⁠es raktárban tárolt ammónium-nitrát okozta.]), ("25.2", [A Sheffieldi Egyetem kutatói videókból 0,5 kilotonna TNT-nek megfelelő értéket számoltak, 1,12-⁠es felső határral.]), ("25.3", [A rakomány a Rhosus hajóról származott, és 2014 óta állt a raktárban.]),), (("25.4", [Az első, 1,0–1,5 kilotonnás becslést az elveszett képkockák vitték túl magasra.]),), (("25.5", [Mi gyújtotta meg a raktárt, és kik felelősek azért, hogy hat évig ott maradt?]),))

#place.flush()
#fejezet(26, "Üres csempék", [Valaki eltakart valamit egy térképen. A takarás alatt nem látszott semmi, de az, hogy #emph[hol] takart, mindent elárult.], c: okker)
2017 után egyre több hír érkezett arról, hogy a kínai Hszincsiang tartományban ujgurok és más muszlimok ezreit zárják táborokba. A tartomány nagyobb, mint Franciaország, Németország és Olaszország együtt. Újságíró nem mozoghatott szabadon benne. A hatóságok előbb tagadtak, aztán #emph[szakképző központokról] beszéltek.

#kep("/03_KEPEK_RENDEREK/fotok/kasgar.jpg", 126mm, "26.1", [Kasgar óvárosa, Hszincsiang egyik legrégibb városa.], vag: 67.5mm)

Megha Rajagopalan újságíró 2017-⁠ben járt az egyik elsőként ismert tábornál, aztán el kellett hagynia az országot. Két társa akadt. Alison Killing építész volt, aki tudta, milyen egy börtön alaprajza. Christo Buschek programozó, aki tudta, hogyan kell sok millió dolgot megkérdezni egy géptől.

== Egy szürke négyzet

A digitális térképek csempékből állnak. Az egész Föld először egyetlen négyzet, aztán minden nagyításnál mindegyik négyfelé vágódik.

#kep("/02_ILLUSZTRACIOK/csempek.svg", 126.0mm, "26.2", [Fölül a csempék száma nagyításonként. Alul az a három lépés, amellyel ötmillió üres helyből 268 épületegyüttes lett.])

Killing a kínai Baidu cég nyilvános térképét nézegette egy ismert tábor helyén. Nagyításkor a műholdkép egyszer csak eltűnt, és egy világosszürke négyzet lett belőle. Tovább nagyítva visszajött. Megnézte a többi ismert tábort. Hat helyből ötnél ugyanaz történt~#hiv(106).

Innen a gondolat egyetlen fordulat. Aki a térképet takarta, az listát vezetett arról, mit kell titkolni. A listát nem tudjuk elkérni, de a #emph[takarás helye] maga a lista.

== Ötmillióból kétszázhatvannyolc

A tartományban nagyjából ötmillió ilyen üres csempét találtak. Többségüknek semmi köze a táborokhoz: katonai területek, erőművek, bányák, puszta sivatag. Ekkor jött az építész tudása. Egy táborhoz emberek kellenek, áram, út, őrség, élelem. Nem lehet a hegycsúcson. A csoport tehát csak azokat a helyeket tartotta meg, amelyek település, út vagy vasút közelében fekszenek. Ötvenezer maradt~#hiv(46).

Ezt már kézzel nézték végig, más cégek szabadon elérhető műholdképein, mert azokat senki nem takarta ki. Külső fal, őrtorony, belső kerítések, ablakok nélküli tömbök, az építkezés éve. 268 olyan nagy épületegyüttest írtak le, amely 2017 óta épült, és a tábor vagy börtön jegyeit viselte.

A képek mellé tanúk is kellettek. Több mint két tucat egykori fogvatartottat kérdeztek meg, többnyire Kazahsztánban. Az ő rajzaik és emlékeik egyeztek azzal, ami fölülről látszott, és hozzátették azt, ami fölülről soha nem látszik: hogy milyen bent.

#kep("/03_KEPEK_RENDEREK/fotok/hszterkep.jpg", 93.1mm, "26.3", [A táborok egyik összesített térképe nyilvános adatokból. Más kutatócsoportok külön úton hasonló képhez jutottak.])

2021 júniusában a három szerző Pulitzer-díjat kapott~#hiv(120): egy újságíró, egy építész és egy programozó.

== A hiány mint adat

Az eset azért került a könyv közepére, mert megfordítja a szokásos irányt. Itt nem az a kérdés, mi van a képen, hanem az, #emph[mi nincs, és miért éppen ott nincs]. Ugyanez a gondolat másutt is működik.

#tabla([Amikor a hiány beszél], ([mi hiányzik], [mit kérdezz],), (([kitakart vagy elmosott folt egy térképen], [mi van körülötte, és mióta takarják?],), ([kihagyott sorszám egy iratsorban], [mi volt a hiányzó számú irat?],), ([hirtelen véget érő adatsor], [ki állította le, és mit mért utoljára?],), ([eltüntetett bekezdés egy honlapon], [mit írt az archívumban őrzött változat?],), ([hajó, amely nyolc órára elhallgat], [volt-⁠e vevő arrafelé, és kikkel találkozhatott?],), ([arc, amelyet kivágtak egy csoportképből], [kit tartóztattak le abban az évben?],),), (59.35, 66.65,), egyben: true)

Az utolsó sor nem véletlen. A tizennegyedik fejezet eltűnt népbiztosa és a szürke csempe ugyanaz a mozdulat, nyolcvan év különbséggel.

Vigyázni is kell vele. A hiány legtöbbször csak hiány. Egy üres csempe lehet hálózati hiba, egy hiányzó sorszám elírás, egy elhallgató hajó rossz antenna. Azért lehetett ebből bizonyíték, mert volt #emph[ellenpróba]: az ismert táborok. Hat helyen tudták előre, mit kell látniuk, és ötnél azt látták. Ellenpróba nélkül a titkot kereső ember mindenütt titkot talál.

#lepesek([Módszer, amely másutt is használható], ([Kezdd olyan példákkal, amelyekről biztosan tudod, mik.], [Nézd meg, mi közös bennük, és mi nincs meg máshol.], [Kerestesd meg géppel az összes hasonlót.], [Szűkíts olyan tudással, amely a tárgyhoz ért: út, áram, víz, ember.], [Nézd végig kézzel, ami maradt, másik forrásból.], [Keress embert, aki járt ott.], [Írd le, hányszor tévedett a szűrő.],))

#place.flush()
#biz((("26.1", [A Baidu nyilvános térképén hat ismert tábor közül ötnél üres csempe volt.]), ("26.2", [A szerzők az ötmillió takart helyből ötvenezret vizsgáltak meg, és 268, 2017 után épült épületegyüttest írtak le.]), ("26.3", [A munka 2021-⁠ben Pulitzer-díjat kapott.]),), (("26.4", [A leírt épületegyüttesek többsége fogva tartásra szolgált, amikor a cikk megjelent.]),), (("26.5", [Hány embert zártak be összesen? Nyilvános, ellenőrizhető adat erről nincs.]),))

#place.flush()
#fejezet(27, "Háború nyílt képpel", [2022\. február 24-⁠én Belgorod mellett hajnali negyed négy volt. Egy kaliforniai intézetben valaki a telefonján nézte az orosz–ukrán határt, és az úton dugót látott.], c: okker)
Jeffrey Lewis tanár és a diákjai a Middlebury-intézetben napok óta egy radarképet nézegettek, amelyet egy magáncég műholdja készített Belgorod közelében. Katonai járművek hosszú oszlopai látszottak rajta egy mezőn. Aznap a Google Térkép, az, amelyik a reggeli csúcsforgalmat mutatja, piros vonalat rajzolt a tábortól a határ felé, olyan órában, amikor arra senki nem szokott járni. #emph[Valaki elindult], írta Lewis~#hiv(82). A támadást még azon a hajnalon bejelentették.

== Mit mutatott a dugó?

A történet azonnal bejárta a sajtót, és mindenki azt értette rajta, hogy a katonák zsebében lévő telefonok árulták el a hadsereget. Lewis később pontosított. A piros vonalat valószínűleg nem a katonák rajzolták, hanem azok a #emph[civilek], akik a lezárt útnál rekedtek az autójukban.

A következtetés jó volt, a magyarázat nem. Ez a különbség fontos. Aki csak az eredményt jegyzi meg, az legközelebb katonatelefont keres ott, ahol útzárat kellene. A radarkép nélkül pedig a dugó csak dugó lett volna: egy baleset vagy egy havazás is ilyet rajzol. A két adat együtt mondott valamit.

Néhány nappal később a Google Ukrajnában kikapcsolta az élő forgalmi réteget. Ami az elemzőnek jel, az a tüzérnek cél.

== A Jablunszka utca

Március végén az orosz csapatok kivonultak Bucsából, egy Kijev melletti kisvárosból. Április 1-⁠jén egy helyi képviselő végighajtott a Jablunszka utcán, és filmezett. Az úttesten halottak feküdtek, civil ruhában.

#kep("/03_KEPEK_RENDEREK/fotok/bucsa.jpg", 126mm, "27.1", [A Vokzalna utca Bucsában, 2022. április 6-⁠án. Itt egy orosz járműoszlopot lőttek ki február végén.], vag: 70.9mm)

Az orosz védelmi minisztérium azt állította, hogy a testek azután kerültek oda, hogy a csapataik elmentek, vagyis az egészet megrendezték. Ez ellenőrizhető állítás. Van benne egy dátum.

#kep("/02_ILLUSZTRACIOK/bucsa.svg", 126.0mm, "27.2", [Ha a testek már a kivonulás előtt ott voltak, az állítás nem lehet igaz.])

A #emph[New York Times] elemzői régebbi műholdképeket kértek ki ugyanarról az utcáról. Március 9. és 11. között legalább tizenegy sötét, emberi test méretű tárgy jelent meg az úttesten. Március 19-⁠én is ott voltak, ugyanazokon a helyeken. Az áprilisi videó képkockáit egyenként ráfektették a műholdképre, és a testek ugyanott feküdtek~#hiv(18). Az utca akkor három hete orosz ellenőrzés alatt állt.

Érdemes megnézni, mit #emph[nem] állít ez a cikk. Egy műholdkép nem mutatja meg, ki lőtt, és azt sem, kik az áldozatok. Azt mutatja, hogy #emph[mikor] voltak ott, és ennyi elég volt a tagadás megdöntéséhez. A többi hosszabb munka lett. Nyolc hónappal később ugyanez a lap videókból, telefonadatokból, tanúkból és nyilvántartásokból azt is megnevezte, melyik orosz ejtőernyős ezred katonái tartották megszállva az utcát.

== A ködben

Háborúban minden fél közöl, és minden félnek érdeke van. Az első napokban játékprogramból kivágott légi harcot, évekkel korábbi robbanást, másik országban készült képet adtak tovább milliók. A megszokott módszer ilyenkor nem változik, csak a sorrend lesz szigorúbb.

#tabla([Mit tud a nyílt forrás egy háborúban?], ([kérdés], [mennyire?], [miért?],), (([hol volt a robbanás?], [jól], [sok felvétel, műholdkép],), ([mikor?], [elég jól], [árnyék, több feltöltés, időjárás],), ([milyen fegyver?], [néha], [maradványok fényképe, szakértő kell],), ([ki tette?], [ritkán], [a felvétel ritkán mutatja a lövőt],), ([hány halott van?], [rosszul], [a kórház, a temető tudja, nem a háló],), ([mi volt a parancs?], [szinte soha], [irat, tanú, bíróság],),), (39.66, 25.79, 60.55,), egyben: true)

A veszteségek számolásánál van még egy csapda. Ami látszik, az nem minta. A győztes a kilőtt ellenséges járművet fényképezi, a sajátját nem. Aki a képeket számolja, az azt számolja, #emph[ki fényképez].

== Mit tegyen, aki csak nézi?

A megosztás is cselekvés. Egy friss kép egy hídról, egy oszlopról, egy lakóház becsapódás utáni pontos helyéről olyasvalakit is segíthet, akit nem szeretnénk segíteni. Több ország háborúban bünteti is az ilyen közlést.

#lepesek([Háborús felvétel előtt], ([Várj. Az első óra adata a legrosszabb.], [Kinek árthat, ha a hely most kiderül?], [Megvan-e a legkorábbi feltöltés?], [Mit állít a képaláírás, és abból mi látszik valóban?], [Ki tagadja, és milyen ellenőrizhető adatot mond közben?], [Láthatók-⁠e rajta fogoly, sebesült, gyerek? Akkor ne add tovább.], [Mentsd el. Lehet, hogy tíz év múlva kérik.],))

#place.flush()
#biz((("27.1", [2022\. február 24-⁠én hajnalban a nyilvános forgalmi térkép torlódást mutatott Belgorod mellett, ott, ahol egy korábbi radarképen katonai járművek álltak.]), ("27.2", [A Bucsában áprilisban talált testek egy részét már a március 11-⁠i és 19-⁠i műholdkép is mutatja, amikor a város orosz ellenőrzés alatt volt.]),), (("27.3", [A torlódást útzárnál rekedt civilek telefonjai okozták.]),), (("27.4", [Hogyan védhető meg a nyílt forrás a háborúban attól, hogy mindkét fél célzásra használja?]),))

#place.flush()
#fejezet(28, "Járvány és földrengés", [1854 szeptemberében egy londoni orvos házról házra járt Sohóban, és azt kérdezte: honnan hozzák a vizet?], c: okker)
A Broad Street környékén tíz nap alatt több mint ötszázan haltak meg kolerában. A kor orvosai a rossz levegőt okolták. John Snow a vízre gyanakodott, de a mikroszkóp nem mutatott neki semmi biztosat. Ezért adatot gyűjtött, olyat, ami mindenki számára hozzáférhető volt: a halottak nyilvános jegyzékét, a címekkel~#hiv(109).

#kep("/03_KEPEK_RENDEREK/fotok/snowterkep.jpg", 89.0mm, "28.1", [John Snow térképe. A fekete vonalkák a halottak, házanként egymásra rakva.])

A térkép híres lett, pedig a gondolkodás a kivételekben volt. A közeli dologházban, ahol 535-⁠en éltek, csak öten haltak meg: saját kútjuk volt. A Broad Street-i sörfőzde hetven munkása közül senki: ők sört ittak. Egy özvegy viszont Hampsteadben halt meg, kilométerekre onnan. A fia elmondta, hogy az anyja szerette a Broad Street-i vizet, és naponta vitetett magának egy nagy palackkal.

#kep("/02_ILLUSZTRACIOK/snow.svg", 126.0mm, "28.2", [Snow adatai mai számítással. 578 halottból 359-⁠nek a Broad Street-i kút volt a legközelebbi.])

Snow szeptember 7-⁠én este a kerületi elöljáróság elé állt, és másnap levették a kút karját. Ő maga írta le, hogy a járvány addigra már csökkenőben lehetett. Ezt a mondatot az utókor többnyire kihagyja a történetből. Pedig ettől lett tudós, nem hős.

#kep("/03_KEPEK_RENDEREK/fotok/pumpa.jpg", 126mm, "28.3", [A kút emlékmása Londonban, kar nélkül.], vag: 78.6mm)

== Akik előbb hallják

A járványokat sokáig a hivatalok jelentették, amikor már tudták, és amikor már akarták. 1994-⁠ben néhány kutató levelezőlistát alapított, amelyre bármely orvos megírhatta, ha furcsát látott. A neve ProMED~#hiv(74).

2003\. február 10-⁠én egy marylandi orvos továbbküldött egy kérdést, amelyet ő is levélben kapott: #emph[Hallottatok járványról Kantonban? Egy ismerősöm azt írja, hogy a kórházakat bezárták, és emberek halnak meg.] Másodkézből jött, ellenőrizetlen volt, ezért #emph[kérdésként] tették közzé, nem hírként. Másnap a kínai egészségügyi minisztérium 305 megbetegedést jelentett. A világméretű riasztás március közepén jött ki. A betegséget ma SARS néven ismerjük.

2019\. december 30-⁠án, egy perccel éjfél előtt ugyanerre a listára érkezett egy másik levél, egy vuhani tüdőgyulladásról. Kínai közösségi oldalakon terjedő hivatalos körlevélre hivatkozott.

A tudás ilyenkor nem titkos, csak szétszórt. A gyűjtőnek nem több adat kell, hanem valaki, aki #emph[olvassa], és akinek szólhat.

== A lekapcsolt riasztó

Kanada ugyanekkor, 1994-⁠ben kezdte építeni a saját rendszerét. A gép kilenc nyelven olvasta a híreket, az elemzők pedig kiszűrték, ami fontos. Az Egészségügyi Világszervezet egy időben a járványügyi információinak ötödét innen kapta.

#tabla([Egy riasztórendszer csendje], ([év], [kiadott riasztás],), (([2009], [877],), ([2013], [198],), ([2018], [21],), ([2019\. május 24. után], [0, több mint négyszáz napig],),), (56.22, 69.78,), egyben: true)

Senki nem kapcsolta ki egyetlen mozdulattal. A vezetők fontosabbnak látták a belföldi feladatokat, egyre magasabb szintű engedély kellett a riasztáshoz, az elemzők mást kaptak. 2020-⁠ban egy napilap megírta, vizsgálat indult, és a rendszer augusztusban újra megszólalt~#hiv(47). A járvány akkor már fél éve tartott.

A tizenkettedik fejezetben Pearl Harbor jelei a zajban vesztek el. Itt a fül hiányzott.

== Térkép három hét alatt

2010\. január 12-⁠én hétes erősségű földrengés rázta meg Haitit. A mentőknek nem volt használható térképük Port-au-Prince-ről. A nyilvános térképeken a főváros nagy része üres folt volt.

#kep("/03_KEPEK_RENDEREK/fotok/haiti.jpg", 126mm, "28.4", [Port-au-Prince a földrengés másnapján, a parti őrség gépéről.], vag: 78.6mm)

Műholdcégek szabadon elérhetővé tették a friss képeiket. Nagyjából hatszáz önkéntes, többségük soha nem járt Haitin, három hét alatt utcánként megrajzolta a várost egy szabad térképen, az OpenStreetMapen~#hiv(110). A mentők ezt töltötték le a készülékeikre~#hiv(135).

#kep("/03_KEPEK_RENDEREK/fotok/haiti2.jpg", 83.4mm, "28.5", [A földrengés környéke műholdképen. A vörös a növényzet, a fehér pontok valószínűleg földcsuszamlások.])

Közben egy ingyenes telefonszámra bárki üzenetet küldhetett, ha bajban volt. A mentők nem tudtak kreolul. Ezer önkéntes, sokan a külföldön élő haitiak közül, éjjel-nappal fordított: negyvenezer üzenetet, sokszor perceken belül, és hozzáírták, melyik utcát, melyik templomot érti rajta a küldő~#hiv(84). A gép ezt nem tudta volna. A helyet csak az ismerte föl, aki ott nőtt föl.

A nyílt forrású munka itt nem leleplezett senkit. Vizet és orvost irányított. Ez a módszernek legalább annyira igazi arca, mint a háborús vizsgálat.

== Ami közös

#lepesek([Snow kérdései, bármilyen térképhez], ([Honnan van a lista, és ki maradt ki belőle?], [Mihez van közel, és mennyivel közelebb, mint máshoz?], [Hol #emph[kellene] esetnek lennie, és nincs?], [Hol van eset ott, ahol nem kellene?], [Mi mással magyarázható ugyanez a kép?], [Ki tud tenni valamit, és szóltál-e neki?],))

#place.flush()
#biz((("28.1", [John Snow a halottak nyilvános jegyzékéből és a kivételekből következtetett a Broad Street-i kútra.]), ("28.2", [A SARS korai jele 2003. február 10-⁠én egy nyilvános levelezőlistán jelent meg.]), ("28.3", [A kanadai riasztórendszer 2019 májusától 2020 augusztusáig nem adott ki riasztást.]), ("28.4", [Haiti fővárosának használható térképét 2010-⁠ben önkéntesek rajzolták meg.]),), (("28.5", [A nyilvános jelek gyorsabban mutatják a járványt, mint a hivatalos jelentés.]),), (("28.6", [Megelőzhető lett volna-⁠e valami 2020 elején, ha a kanadai rendszer működik?]),))

#place.flush()
#fejezet(29, "Magyar nyílt források", [A legtöbb magyar kérdésre van magyar fiók. A baj az, hogy harminc különböző szekrényben állnak, és egyikre sincs kiírva a másik címe.], c: okker)
Van fiók, amelyet ellenségnek készítettek. A Távirati Iroda rádiófigyelője, amelyről a második fejezetben volt szó, a lehallgatott külföldi adásokat írta le. Az 1942. március 19-⁠től megmaradt lapok ma a hálón is kereshetők, és egy magyar kutató ezekből rekonstruálta, mit sugároztak magyarul a Közel-Keletről az angolok titkos adói~#hiv(50). A gépíró nem tudta, hogy forrást készít.

#kep("/03_KEPEK_RENDEREK/fotok/mti.jpg", 126mm, "29.1", [A Magyar Távirati Iroda székháza Budapesten, a Naphegyen.], vag: 71.3mm)

A másik irányból a müncheni figyelőosztály dolgozott, negyvenkét éven át. Azt keresték a budapesti rádió műsorában, amit Moszkva-figyelő társaik a Pravdában: ki került előrébb a névsorban, melyik szó tűnt el a hírekből. Aki ma egy 1963-⁠as déli hírműsor szövegére kíváncsi, az a Blinken OSA Archívumban, az #emph[ellenfél] irataiban találja meg~#hiv(126).

#kep("/03_KEPEK_RENDEREK/fotok/radiobp.jpg", 126mm, "29.2", [A Magyar Rádió új stúdiójának akusztikai próbája. Akit lehallgattak, arról is maradt kép.], vag: 71.3mm)

#kep("/03_KEPEK_RENDEREK/fotok/kozvetito.jpg", 126mm, "29.3", [A Magyar Rádió közvetítőkocsija. A figyelő Münchenben ezt a hangot írta le szóról szóra.], vag: 71.3mm)

== Mit mond a hazai szakirodalom?

A #emph[Nemzetbiztonsági Szemle] 2019-⁠ben egész számot szentelt a témának. Solti István azt vizsgálta, melyik eszköz fér bele: szerinte az álprofillal, legendával végzett gyűjtés már #emph[nem] nyílt forrású munka, hanem műveleti~#hiv(111). Csizner Zoltán a veszélyeket írta össze, köztük azt, hogy a gyűjtő is lábnyomot hagy~#hiv(24). Nyeste Péter és Szendrei Ferenc a bűnüldözési használatot, Szabó Károly és Dobák Imre a szolgálatok helyzetét elemezte~#hiv(28, 95, 115). Aki magyarul akar továbbtanulni, itt kezdje.

== Melyik hivatal melyik fiókja?

#kell(52mm)
#tabla([Magyar nyílt források, tárgy szerint], ([mit keresel], [hol],), (([cég alapadatai], [e-⁠cegjegyzek.hu, ingyenes céginformáció],), ([cég pénzügyei], [e-⁠beszamolo.im.gov.hu, minden éves beszámoló],), ([közbeszerzés], [ekr.gov.hu, Közbeszerzési Értesítő],), ([jogszabály], [Magyar Közlöny, Nemzeti Jogszabálytár],), ([bírósági ítélet], [birosag.hu, névtelenített határozatok],), ([képviselő, irat, szavazás], [parlament.hu],), ([választási adat], [valasztas.hu],), ([statisztika], [ksh.hu],), ([közérdekű adatigénylések és válaszok], [kimittud.hu, kozadat.hu],), ([időjárás és vízállás], [odp.met.hu, hydroinfo.hu],), ([környezet, szennyezés], [web.okir.hu],), ([régi légi fénykép], [fentrol.hu],), ([régi térkép], [maps.hungaricana.hu, maps.arcanum.com],), ([régi újság], [adt.arcanum.com, epa.oszk.hu],), ([régi rádió és tévé], [nava.hu],), ([eltűnt honlap], [webarchivum.oszk.hu],), ([régi fénykép], [fortepan.hu],),), (58.46, 67.54,))

A táblázat minden címét a kézirat zárásakor ellenőriztem, amelyik innen elérhető volt. A #emph[D] függelék bővebb listát ad. Vannak oldalak, amelyekhez azonosítás és díj kell, ilyen az ingatlan-nyilvántartás. Ott a lekérdezésnek nyoma marad, és ez így helyes.

#kep("/03_KEPEK_RENDEREK/fotok/oszk.jpg", 126mm, "29.4", [Az Országos Széchényi Könyvtár a Budavári Palotában. A magyar honlapokat is gyűjti.], vag: 62.9mm)

== Három fiók, amelyet kevesen húznak ki

A #emph[fentrol.hu] több mint százezer archív légi fényképet mutat az országról, évszám szerint. Aki tudni akarja, állt-⁠e már az üzem a patak mellett 1965-⁠ben, az itt perceken belül megnézheti. A látogatók hozzászólásban írják oda, mi az a folt a képen: egy sosem használt temető, egy betemetett szemétgödör, egy lokátor. Ez a magyar nyílt forrású munka legcsendesebb műhelye.

A #emph[Fortepan] magánemberek fényképeiből épül. 2010-⁠ben ötezer képpel indult, ma több mint kétszázezer van benne, dátummal, hellyel, szabadon felhasználható licenccel~#hiv(42). A könyv két rádiós képe is onnan való. Utca, felirat, autó, ruha: a tizenhatodik fejezet minden órája megvan rajtuk.

A harmadik a #emph[KiMitTud] oldal, ahol a közérdekű adatigénylések és a válaszok együtt olvashatók. Mielőtt bárki levelet ír egy hivatalnak, érdemes megnézni, nem kérdezte-⁠e meg más már ugyanezt.

#kep("/03_KEPEK_RENDEREK/fotok/leveltar.jpg", 126mm, "29.5", [Az Országos Levéltár épülete a Várban. Ami nincs a hálón, annak a katalógusa sokszor ott van.], vag: 71.3mm)

== Egy jacht és egy repülő

2018 nyarán az Átlátszó nevű lap egy máltai lobogójú jachtot és egy osztrák lajstromú magángépet figyelt. Mindkettő mögött cég állt, név nem. A szerkesztők hajózási és repülési adatokból rakták össze, merre járt a kettő, és az derült ki, hogy újra meg újra ugyanabban a városban vannak. Fotóst is küldtek, aki lefényképezte, ki száll le és föl~#hiv(45).

A módszer tanulságos, és a sorrendje még inkább. A nyomkövetés megmutatta, #emph[hol] érdemes várni. A fénykép mutatta meg, #emph[ki] van ott. A tizennyolcadik fejezet utolsó szabálya, hogy a jelből az utasra nem lehet következtetni, itt be volt tartva.

== Írj levelet!

A legkevésbé használt magyar nyílt forrás a kérdés. Az információs törvény szerint bárki kérhet közérdekű adatot, indoklás nélkül, és tizenöt napon belül választ kell kapnia~#hiv(3). A levél legyen rövid, és #emph[iratot] kérjen, ne véleményt. #emph[Kérem a 2025. évi parkfenntartási szerződés másolatát]: erre van válasz. #emph[Miért ilyen ronda a park?] Erre nincs.

A megtagadást indokolni kell, és bíróságon vagy a hatóságnál vitatható. A harmincadik fejezet tizenegyedik feladata egy ilyen levél megírása.

#place.flush()
#biz((("29.1", [Magyarországon a cégek alapadatai és éves beszámolói ingyen megnézhetők.]),), (("29.2", [A hazai nyilvántartások többsége külön-külön jó, de egymással nincs összekötve, ezért a munka java a kézi összevetés.]),), (("29.3", [Mely nyilvántartások maradnak nyitva? Néhányat a kézirat zárásakor innen nem lehetett megnyitni, és nem tudom, hogy átmeneti hiba vagy szándék volt-⁠e.]),))

#place.flush()
#pagebreak(weak: true)
#resz([Ötödik rész], [Gyakorlat], 5, tinta, ((30, [Tizenkét feladat]), (31, [Megoldások]), (32, [Húsz tévhit]), (33, [Ami nyitva maradt]),))

#fejezet(30, "Tizenkét feladat", [A megoldások a következő fejezetben vannak. Aki előbb odalapoz, annak igaza van: ez is információgyűjtés. Csak nem tanul belőle.], c: tinta)
Ceruza, vonalzó, szögmérő és egy számológép elég. Az ötödik feladathoz számítógép is kell. Mindegyiknél írd le az eredményt #emph[és] a bizonytalanságát, mert a megoldás is így szól.

== 1\. A kis tornyok

A fejezetek élén egy kis torony áll, felülnézetben. Észak fölfelé van. Ha kiemelkedne a papírból, a csúcsa öt milliméter magas lenne. Mérd meg az árnyékát az 1., a 9., a 17., a 25. és a 33. fejezet elején, a torony közepétől.

Melyik évszak van? Mennyi idő telik el két fejezet között, ha tudod, hogy a 17. fejezetben 12 óra 42 perc van, az elsőben pedig fél hat? Melyik szélességi fokon áll a torony?

== 2\. A felirat nélküli térkép

Az első előzéken szintvonalas térkép látszik, név nélkül. A méretaránya 1 : 50 000, vagyis egy centiméter a valóságban fél kilométer, és két szomszédos vonal közt tíz méter a szintkülönbség. Magyarországon van. Melyik táj ez?

== 3\. Hol állt a fényképező?

#kep("/03_KEPEK_RENDEREK/kesz/ter_szem.jpg", 126mm, "30.1", [Egy kitalált város főtere, szemmagasságból. A kép számítógépes rajz.], vag: 79.8mm)

#kep("/02_ILLUSZTRACIOK/ter_terv.svg", 126.0mm, "30.2", [Ugyanaz a tér felülnézetben. A hat betű közül melyik helyről készült a kép?])

Ne a hangulatból indulj ki, hanem abból, mi van mi előtt, és mi van mitől jobbra.

== 4\. Hány óra van a borítón?

A borítón ugyanaz a tér látszik fölülről. A torony 36 méter magas, az árnyéka 73 méter, és keletről tizenegy fokkal észak felé tér el. A város a 47,5. szélességi és a 19. hosszúsági fokon fekszik, a dátum augusztus 20. Számold ki, milyen magasan áll a Nap, és döntsd el, délelőtt van-⁠e vagy délután. Ha van számológéped a Nap járásához, add meg az órát is.

== 5\. Melyik mondat az eredeti?

Három mondat közül az egyiket aláírták egy lenyomattal. Melyiket?

#lepesek([A három mondat], ([A híd 2024. június 1-jén nyílt meg.], [A híd 2024. július 1-jén nyílt meg.], [A híd 2024. június 1-én nyílt meg.],))

Az SHA-256 lenyomat eleje: #kod("02443e77 faddb445"). Gépeld be a mondatokat, ne másold: a másolás láthatatlan jeleket is hozhat. Pont a végükön, idézőjel és sortörés nélkül.

== 6\. A visszhang

Egy délelőtt hat közlés jelenik meg ugyanarról.

#tabla([Tűz a raktárban], ([mikor, ki], [mit ír],), (([8\.12, egy lakó bejegyzése, fényképpel], [Nagy robaj a rakparti raktár felől, füst, három tűzoltóautó.],), ([8\.40, Városi Hírek], [Egy lakó bejegyzése szerint robbanás volt a rakparti raktárban, három tűzoltóautó érkezett.],), ([9\.05, Országos Portál], [A Városi Hírek szerint robbanás történt a rakpari raktárban, harminc tűzoltóautó vonult ki.],), ([9\.20, Hírfutár], [Robbanás a rakpari raktárban! Harminc tűzoltóautó a helyszínen.],), ([9\.31, a katasztrófavédelem közleménye], [8\.05-⁠kor riasztás a rakparti raktárhoz, gázpalack robbant, három jármű, sérült nincs.],), ([10\.10, egy angol hírportál], [Harminc tűzoltóautó egy magyar raktárrobbanásnál, a helyi sajtó szerint.],),), (43.27, 82.73,), egyben: true)

Hány független forrás van? Hány tűzoltóautó? Hol keletkezett a hiba, és mi bizonyítja, hogy a Hírfutár honnan vette át?

== 7\. Homályos mondatok

Írd át úgy, hogy utólag számon lehessen kérni: #emph[Elképzelhető, hogy hamarosan bezárják az átkelőt. Nem zárható ki, hogy a cég csődbe megy. Valószínűleg ők állnak a háttérben.]

== 8\. A szűrő

Tízezer kép között kétszáz hamis van. A szűrő a hamisak 95 százalékát megjelöli, a valódiaknak pedig öt százalékát tévedésből szintén. Egy képet megjelölt. Mekkora az esélye, hogy tényleg hamis?

== 9\. Hol élnek?

#kep("/02_ILLUSZTRACIOK/f_ora.svg", 126.0mm, "30.3", [Egy ismeretlen nyelvű Wikipédia olvasottsága óránként, világidő szerint, 2026 decemberében.])

A mélypont helye alapján melyik időzónában élhet az olvasók többsége? Van-⁠e ott olyan nagy ország, amelynek az órája a szomszédaiétól #emph[fél] órával tér el?

== 10\. Kié a Raktár Kft.?

Lapozz vissza a tizenkilencedik fejezet cégábrájához. Mekkora része van a nyertes cégben Kovács A.-nak, Kovács B.-nek és a névtelennek? Mennyi marad ismeretlen?

== 11\. Egy levél

Az önkormányzat tavaly új buszmegállókat állíttatott föl. Írj adatigénylést, amelyből kiderül, ki építette őket, mennyiért, és hány ajánlat érkezett. Fél oldal elég.

== 12\. A rendszám

Egy videó terjed, amelyen egy autó elüt egy kerékpárost és elhajt. A képet élesítve kiolvastad a rendszámot. A rendszámból és egy régi hirdetésből úgy látszik, megvan a tulajdonos neve is. Négyezer ember kérdezi a hozzászólásokban, hogy ki az. Mit teszel, és milyen sorrendben?

#lepesek([Mielőtt továbblapozol], ([Leírtad a válaszokat, nem csak gondoltad?], [Írtál melléjük bizonytalanságot?], [Van-e köztük olyan, amelyre két út is ugyanazt adta?], [Melyikben vagy a legbiztosabb? Azt nézd meg elsőként.],))

#place.flush()
#fejezet(31, "Megoldások", [Az a jó megoldás, amelyből kiderül, hol lehetett volna elrontani.], c: tinta)
== 1\. A kis tornyok

A legrövidebb árnyék a 17. fejezeté: 2,2 milliméter, és szinte pontosan észak felé mutat. Ez a dél. A Nap magassága abból a szögből jön ki, amelynek a tangense 5 : 2,23, vagyis hatvanhat fok.

Az első fejezet árnyéka délnyugat felé nyúlik, tehát a Nap #emph[északkeleten] kelt föl. Ilyen csak a nyári félévben van. A nap leghosszabb: a két szélső fejezet között több mint tizennégy óra telik el, két szomszédos között huszonhét perc.

#kep("/02_ILLUSZTRACIOK/f_torony.svg", 126.0mm, "31.1", [A harminchárom árnyék együtt. A csúcsuk végigjár egy görbét, amelyet a napórakészítők is ismernek.])

A napforduló idején a Nap 23,4 fokkal áll az Egyenlítő fölött. Délben ezért a magassága 90 mínusz a szélesség plusz 23,4. Ha ez hatvanhat, a szélesség 47,5 fok. A torony Budapesten áll, 2026. június 21-⁠én, a könyv pedig reggel fél hattól este 19 óra 54 percig tart. Hosszúsági fokot csak azért tudtunk mondani, mert megadtam az órát.

== 2\. A felirat nélküli térkép

A Tapolcai-medence. Aki magyar tájat keres, ahol lapos térszínből négy-öt magányos, meredek oldalú hegy emelkedik ki, annak kevés helyet kell megnéznie. A döntő jel a hegyek #emph[elrendezése]: ugyanaz a Badacsony, Szent György-hegy, Csobánc, Gulács és Tóti-hegy, mint a tizenötödik fejezet térképén. A sima terület délen a Balaton.

#kep("/03_KEPEK_RENDEREK/fotok/csobanc.jpg", 114.7mm, "31.2", [A Csobánc és a vára a levegőből. Az első előzék névtelen hegyeinek egyike.])

== 3\. Hol állt a fényképező?

A #emph[C] pontban, a délkeleti sarok közelében. A képen a kút balra van, a torony mögötte és tőle jobbra, az obeliszk még jobbra. Ez a sorrend a kulcs. Az #emph[A] pontból a kút lenne a kép jobb szélén. A #emph[B]-ből a kút a torony elé csúszna, a #emph[D]-ből az obeliszk. Az #emph[E]-ből és az #emph[F]-ből az obeliszk kerülne balra. Csak a #emph[C] marad.

#kep("/02_ILLUSZTRACIOK/m_ter.svg", 126.0mm, "31.3", [A három látóirány egyetlen pontban találkozik.])

Az ellenőrzés: a bódék az obeliszk mögött látszanak, tehát a gép dél felől néz északnak. A toronynak két oldala látszik egyszerre, a déli és a keleti, tehát a gép délkeletre van tőle.

== 4\. Hány óra van a borítón?

A Nap magassága 26,3 fok, mert 36 : 73 ennek a tangense. A többi a csillagászok képlete, a könyv Jean Meeus kézikönyvét követte~#hiv(78). Az árnyék kelet felé mutat, a Nap tehát nyugaton van: délután. Augusztus 20-⁠án ezen a helyen 17 óra 5 perckor áll ilyen magasan.

Aki csak a magasságot nézte, az 8 óra 29 percet is írhatott volna. Az irány döntött. Ha pedig a dátumot nem tudnánk, április 22-⁠e délután ötkor ugyanilyen jó lenne. Van egy független óra is: a harmadik feladat képén a toronyóra öt óra ötöt mutat. A kettő egyezik, #emph[ha a kép nem hazudik]. Ez a kép egyébként hazudik, mert ilyen város nincs.

== 5\. Melyik mondat az eredeti?

A második, a #emph[július 1-⁠jén] kezdetű. A #kod("printf '%s' \"mondat\" | shasum -a 256") parancs a három mondatra ezt adja: #kod("d1ed2477…"), #kod("02443e77…"), #kod("3ea72054…"). Ha neked egyik sem egyezett, valószínűleg sortörés vagy idézőjel került a mondat végére. A lenyomat ezt is változásnak látja.

== 6\. A visszhang

Két független forrás van: a lakó és a katasztrófavédelem. A többi átvétel. A tűzoltóautó három. A harminc az Országos Portálnál született, valószínűleg elírásból.

A Hírfutár nem írta oda a forrását, de elárulta magát: ugyanazt a #emph[rakpari] elírást használja. Az angol portál a #emph[helyi sajtóra] hivatkozik, és szintén harmincat ír, tehát ő is ezen az ágon ül. Négy közlésből három egyetlen elütés visszhangja.

== 7\. Homályos mondatok

Sokféle jó válasz van. Egy lehetséges: #emph[Hetven százaléknak tartom, hogy az átkelőt március 31-⁠ig bezárják; az alapja két hivatalos nyilatkozat, a bizonyosságom közepes. Tíz százalék az esélye, hogy a cég egy éven belül felszámolás alá kerül. Nyolcvan százalék, hogy a három oldalt ugyanaz üzemelteti, mert közös a mérőkódjuk; azt, hogy ki, nem tudom.]

Akkor jó a mondat, ha van benne szám, határidő, és egy idegen egy év múlva el tudja dönteni, igaz lett-⁠e.

== 8\. A szűrő

Huszonnyolc százalék. A kétszáz hamisból 190-⁠et jelöl meg, a 9800 valódiból 490-⁠et. Összesen 680 riasztás, és ebből 190 igaz. A megjelölt képek hetvenkét százaléka tehát valódi, pedig a szűrő #emph[jó].

== 9\. Hol élnek?

A mélypont világidő szerint 22 óra. A huszonegyedik fejezet görbéin a mélypont mindenhol helyi hajnali három és öt közé esett, az eltérés tehát öt-hét óra. A féleltérésű nagy ország India, ott az óra öt és féllel jár előbb. Az adat a hindi nyelvű Wikipédiáé.

A bizonytalanság: Pakisztán, Üzbegisztán vagy Banglades sem zárható ki pusztán a görbéből. Az #emph[India] válaszhoz a feladat szövege is segített.

== 10\. Kié a Raktár Kft.?

#tabla([Szorzás a láncon, összeadás az utak között], ([ki], [út], [rész],), (([Kovács A.], [1 × 0,6 × 0,8], [48%],), ([Kovács B., a Deltán át], [1 × 0,4 × 0,8], [32%],), ([Kovács B., a szigeten át], [0,5 × 0,5 × 0,2], [5%],), ([névtelen], [0,5 × 0,5 × 0,2], [5%],), ([ismeretlen], [az Epszilon másik fele × 0,2], [10%],),), (51.60, 57.65, 16.75,), egyben: true)

Kovács A. része 48, Kovács B.-é összesen 37, a névtelené 5 százalék. Tíz százalékról az ábra hallgat, mert az Epszilon Bt.-nek csak az egyik fele van fölrajzolva. Aki ezt nem vette észre, az a leggyakoribb hibát követte el: azt hitte, hogy az ábra teljes.

== 11\. Egy levél

#emph[Tisztelt Jegyző! Az információs önrendelkezési jogról és az információszabadságról szóló 2011. évi CXII. törvény 28. §-ára hivatkozva kérem az alábbi közérdekű adatokat elektronikus másolatban: 1. a 2025-⁠ben létesített buszmegállókra kötött szerződések; 2. a beérkezett ajánlatok száma és összege; 3. a teljesítésigazolások. Ha valamelyik adatot nem adják ki, kérem a megtagadás indokát. Válaszukat erre a címre várom.]

A hivatalnak tizenöt napja van, és ezt egyszer hosszabbíthatja meg tizenöt nappal~#hiv(3). A megtagadás ellen harminc napon belül bírósághoz lehet fordulni, vagy a hatóságnál bejelentést tenni. A jó levél iratot kér, nem magyarázatot, és nem mondja meg, minek kell. Nem is kell megmondani.

== 12\. A rendszám

Először elmented a videót az első feltöltés címével és lenyomatával. Másodszor elküldöd a rendőrségnek azzal együtt, hogyan olvastad ki a rendszámot. Harmadszor a hozzászólóknak annyit írsz: #emph[a felvétel a rendőrségnél van]. A nevet nem írod le, és azt sem, hogy tudod.

Az okok a hatodik fejezetben vannak. A rendszám egy karaktere rossz lehet. A régi hirdetés óta az autót eladhatták. Aki vezette, nem biztosan a tulajdonos. Négyezer ember pedig nem bíróság. Ha igazad van, a hallgatásod semmit nem ront el. Ha nincs, valakit megmentettél.

== A hátsó előzék

Ez a harmadik rejtett feladvány. A harminchárom négyzet mindegyike egy fejezet szövegének SHA-256 lenyomata, tizenhatszor tizenhat kockában, alatta az első nyolc jele. Ugyanezek a #emph[H] függelékben teljes hosszukban is ott állnak. Aki megkapja a könyv forrásszövegét, ellenőrizheti, hogy egyetlen vessző sem változott benne azóta.

#tabla([Hány pontod lett?], ([jó válasz], [mit jelent],), (([0–4], [olvasd újra a második részt, kérdéssel a kezedben],), ([5–8], [jó szemed van, írj melléjük bizonytalanságot is],), ([9–11], [kezdj el egy valódi, kicsi ügyet],), ([12], [ellenőrizd le még egyszer, gyanús],),), (28.72, 97.28,), egyben: true)

#place.flush()
#fejezet(32, "Húsz tévhit", [Hatvan évig egy játék-tengeralattjáró volt a Loch Ness-i szörny leghitelesebb fényképe. Azért hittek neki, mert egy tisztes londoni orvos adta el az újságnak.], c: tinta)
A kép 1934 áprilisában jelent meg a #emph[Daily Mail]-ben. Az orvost akkoriban kevesen merték hazugnak nevezni. Hatvan évvel később derült ki, hogy a nyak fagittből készült, és egy játék tornyára ragasztották~#hiv(73).

#kep("/03_KEPEK_RENDEREK/fotok/nessie.jpg", 97.1mm, "32.1", [A „sebész fényképe”, a közismert, körülvágott változatban. A vágatlan képen a tó partja is látszik.])

A megoldás egy apró részletben rejtőzött. A képet mindenki körbevágva ismerte, csak víz látszik rajta. Egy 1975-⁠ös, alig észrevett cikkben viszont a csaló fia azt mondta, hogy a háttérben a tó partja is ott van. A vágatlan változatot egyetlenegyszer nyomtatták ki, 1934-⁠ben. Ki emlékszik erre negyvenegy év múlva? Az, aki a képet készítette.

A nyílt forrásokról szóló tévhiteket is érdemes így, vágatlanul megnézni. Húsz következik.

== A munkáról

#tevhit(1, [A hírszerzés kilencvenöt százaléka nyílt forrásból jön.], [A harmadik fejezet végigkövette, honnan való ez a szám: egy elnök sajtótájékoztatójáról. A mérés, amely igazolná, sosem készült el. Ha valaki százalékot mond, egyetlen kérdés elég: #emph[minek] a százaléka? Iratoké, forintoké, vagy eldöntött kérdéseké?])

#tevhit(2, [Az OSINT valójában hackelés, csak szebb néven.], [Aki jelszót tör föl, az a büntető törvénykönyv 423. szakaszával találkozik~#hiv(4). A nyílt forrású munka addig tart, ameddig bárki engedély nélkül elmehet. A legtöbb jó vizsgálatban nincs semmi, amit egy türelmes könyvtáros ne tudna megcsinálni.])

#tevhit(3, [A titkos adat igazabb, mint a nyilvános.], [2003 elején a titkos jelentések mozgó fegyverlaborokról szóltak. Az Atomenergia-ügynökség ugyanakkor nyilvános ülésen közölte, hogy a nigeri uránról szóló iratok hamisak. A nyilvános oldalnak lett igaza~#hiv(32, 118). A pecsét azt mutatja, mennyire kell vigyázni az adatra, és semmit nem mond arról, hogy igaz-⁠e.])

#tevhit(4, [Nyílt forrás, tehát ingyen van.], [A hozzáférés többnyire olcsó, a munka nem. A Yale tizenöt kutatója kilencvenkilenc munkahetet töltött nyilvános nyomtatványok olvasásával~#hiv(121). A panamai iratokon több mint száz szerkesztőség dolgozott egy évig~#hiv(61). Az ingyenes adatért időben fizetünk, és aki ezt sajnálja, az tévedésben.])

#tevhit(5, [Egy jó eszközlista a mesterség fele.], [Az egyik legismertebb nyilvános lista 2018 novemberében 941 webhelyre mutatott. Összevetettem a 2026 októberi változattal: 418 azóta lekerült róla, vagyis majdnem minden második~#hiv(94). Aki programokat tanul, nyolcévenként kezdheti elölről. A #emph[hol], a #emph[mikor] és a #emph[honnan tudja] ugyanezen idő alatt semmit nem változott.])

#tevhit(6, [Minél több az adat, annál biztosabb az ítélet.], [Egy kísérletben nyolc tapasztalt lóversenyfogadó tippelt negyven futamra, előbb lovanként öt adatból, aztán tízből, húszból, végül negyvenből. A találati arányuk átlaga nem javult. Csak a magabiztosságuk nőtt, mindegyiküké~#hiv(51). Egy ponton túl a gyűjtés már nem a kérdést szolgálja, hanem a gyűjtő lelki nyugalmát.])

== Képekről és adatokról

#tevhit(7, [A képet föl lehet nagyítani, mint a filmekben.], [A képpontban nincs több, mint amennyi belekerült. A mai élesítő programok mégis szép arcot adnak, mert kitalálják. 2020-⁠ban az egyik Barack Obama elmosott arcképéből egy ismeretlen fehér férfit rajzolt~#hiv(80). A készítői nagy betűkkel írták ki: a program nem létező embereket rajzol, azonosításra alkalmatlan.])

#tevhit(8, [A műholdak élőben néznek minket.], [A legtöbb műhold hetente néhányszor halad el egy hely fölött, és minden alkalommal egyetlen képet hagy. A térképprogram fölülnézete sok ilyen képből varrt szőnyeg, két szomszédos utca között évek is lehetnek. A dátum megnézhető, de kevesen teszik.])

#tevhit(9, [A képkereső nem talált semmit, tehát a kép új.], [Mindegyik kereső csak a saját képtárát ismeri, és egy tükrözés is megzavarhatja. A tizennegyedik fejezet ábráján a tükrözött kép lenyomata #emph[messzebb] került az eredetitől, mint egy teljesen idegen fényképé. A helyes mondat így szól: #emph[három keresőben, kivágva és tükrözve is nulla találat].])

#tevhit(10, [Ha a lenyomat egyezik, a felvétel igazi.], [A lenyomat annyit bizonyít, hogy a fájl azóta nem változott. A cottingleyi tündéreknek és a fagittból gyúrt szörnynek is van lenyomata, mindkettő hibátlan.])

#tevhit(11, [Ha minden adat ártalmatlan külön-külön, együtt is az.], [Egy futókör semmiség. Egymilliárd edzés kirajzolta a katonai táborok kerítését~#hiv(113). Az összerakás maga is új adatot hoz létre, és azért az felel, aki összerakta.])

== A gépekről

#tevhit(12, [A magánhálózat láthatatlanná tesz.], [Másik címet mutat a felkeresett oldalnak, ennyi a dolga. Ha ugyanabban a böngészőben be vagy jelentkezve, az oldal a neveden szólít. A forgalmadat pedig ettől kezdve a hálózat szolgáltatója látja az internetcég helyett.])

#tevhit(13, [Az arcfelismerő talált valakit, tehát megvan az ember.], [2020 januárjában a detroiti rendőrség a felesége és a két kislánya előtt bilincselte meg Robert Williamst óralopás miatt. Egy homályos kamerakép alapján a gép az ő régi jogosítványképét dobta ki. Williams a közelben sem járt. Harminc órát ült~#hiv(7). A város később háromszázezer dollárt fizetett, és megtiltotta, hogy egy találatból önmagában letartóztatás legyen.])

#tevhit(14, [Külön program megmondja, gép írta-⁠e a szöveget.], [2023 januárjában a legismertebb szövegíró program gyártója is kiadott egy ilyen felismerőt. A saját mérése szerint a gépi szövegek huszonhat százalékát vette észre, és az emberek írásainak kilenc százalékát gépinek nézte. Fél év múlva visszavonta, a gyenge pontossága miatt~#hiv(101).])

== Az emberekről

#tevhit(15, [Ha fönt van a hálón, szabad fölhasználni.], [Megnézni, elmenteni, közölni és összekapcsolni: négy külön dolog, négy külön engedéllyel. A fénykép a készítőjéé~#hiv(2). Az arc azé, akit ábrázol~#hiv(5). Az adat arra tartozik, akiről szól~#hiv(8). Azzal, hogy valaki kitette, csak az elsőt adta meg.])

#tevhit(16, [Sok szem többet lát.], [Csak akkor, ha külön-külön néznek. Bostonban több ezren vizsgálták ugyanazokat a képeket, és egymás tippjét erősítették, amíg egy ártatlan ember neve lett belőle~#hiv(112). Száz ember, aki egymásról másol, egyetlen szempár.])

#tevhit(17, [A pizzarendelésekből látszik, mikor indul a háború.], [1990\. augusztus elsején a CIA állítólag rekordot döntött, huszonegy pizzát rendelt, és másnap Irak lerohanta Kuvaitot. 2025. június 12-⁠én egy népszerű fiók zsúfolt pizzériákat jelzett a Pentagon körül, egy órával az Irán elleni támadás előtt~#hiv(103). Augusztus 30-⁠án egy ilyen mutató a legmagasabb fokozatra ugrott, és sokan azt hitték, meghalt az elnök. Élt~#hiv(56). A jó kérdés ez: hány #emph[eseménytelen] estén volt még tele a pizzéria? Erről nincs adat.])

#tevhit(18, [A németek a Big Ben hangjából olvasták ki a londoni időjárást.], [A fele igaz, és ez a baj vele. 1944 nyarán a BBC valóban hanglemezről adta a harangszót. Csakhogy a szárnyas bombák miatt: egy élő adásban hallatszó robbanás elárulta volna, hová esnek~#hiv(55). Az időjárásról egy bestseller ír, forrás nélkül, és azóta őt idézik.])

#tevhit(19, [Engem nem lehet becsapni, ismerem a trükköket.], [A torzítás olyan, mint az optikai csalódás: akkor is látjuk, ha tudjuk, hogy az. Kísérletekben előre elmagyarázták a résztvevőknek, mire vigyázzanak, és nem segített~#hiv(51). Ezért kell papír, ellenőrző lap, és valaki, aki szívesen mond ellent.])

#tevhit(20, [Akinek bejött a jóslata, az jól dolgozott.], [Egy feldobott érme is eltalálja minden második kérdést. Az egyszeri telitalálat annyit mutat, hogy volt. A tudás ötven leírt becslésből látszik~#hiv(116). Kérd el a többit is!])

#place.flush()
#biz((("32.1", [A Loch Ness-i „sebész fényképe” a készítők egyikének vallomása szerint játék-tengeralattjáróra szerelt modell.]), ("32.2", [A BBC 1944 nyarán felvételről adta a Big Ben harangszavát, a szárnyas bombák miatt.]), ("32.3", [Egy 1973-⁠as kísérletben a több adat a fogadók magabiztosságát növelte, a pontosságukat nem.]), ("32.4", [Az egyik legismertebb eszközlista 2018-⁠as webhelyeinek 44 százaléka 2026-⁠ra lekerült a listáról.]),), (("32.5", [A szakma legendái sokáig élnek, mert van egy igaz felük.]),), (("32.6", [Van-⁠e kapcsolat a pizzaforgalom és a háborúk között?]), ("32.7", [Ki fogja megszámolni az eseménytelen estéket?]),))

#place.flush()
#fejezet(33, "Ami nyitva maradt", [A világ egyik legtöbbet sokszorosított fényképéről percre tudjuk, mikor készült. Azt nem, hogy ki készítette.], c: tinta)
1972\. december 7-⁠én három űrhajós úton volt a Hold felé. Öt órával az indulás után egyikük fölkapott egy Hasselblad gépet, és négy képet készített a teljes, napsütötte Földről. A másodikból lett a #emph[Kék golyó]~#hiv(15).

#kep("/03_KEPEK_RENDEREK/fotok/kekgolyo.jpg", 86.0mm, "33.1", [A Föld az Apollo–17-⁠ről, 1972. december 7-⁠én. Az eredeti felvételen a Déli-sark van fölül, a közismert változatot megfordították.])

Az űrügynökség mindhármukat megnevezi~#hiv(86). Külön-külön mindhárman azt mondták, hogy ők nyomták meg a gombot. Eugene Cernan és Ronald Evans már nem él. Az ügynökség képszakértői végigolvasták a beszélgetések átiratát, és egyiküket sem tudták sem igazolni, sem cáfolni. Egy önkéntes kutató Harrison Schmittre tippel. Az eredeti képen ráadásul dél van fölül, a lapok fordították meg, hogy az olvasó fölismerje Afrikát.

Egy egész bolygó van rajta, mindenki látta, és még ennek a képnek is maradt nyitott kérdése. Ez a fejezet azokat sorolja, amelyekre a könyv nem tudott felelni.

== Mennyire pontos ez az egész?

Nem tudjuk. A híres esetek a sikerek, a kudarcokról ritkán születik cikk. A hírszerzők becsléseit legalább néhányszor összevetették azzal, ami történt~#hiv(75). A nyílt forrású vizsgálatokról ilyen mérést nem találtam.

Pedig nem volna nehéz. Néhány műhely fölírná minden állítását, dátummal és százalékkal, és egy év múlva valaki kívülről megnézné, melyikből mi lett. Amíg ez nincs meg, addig a szakma ugyanazt kéri az olvasótól, amit másoktól nem fogad el: bizalmat.

== Ki engedi be a kérdezőt?

Az adat nyitottsága nem természeti állapot. A Twitter adataiból 2006 és 2024 között több mint harmincháromezer tanulmány készült. 2023-⁠ban a cég havi negyvenkétezer dollárra tette a teljesebb hozzáférés árát, és a tanulmányok száma tizenhárom százalékkal esett~#hiv(85). A Facebook gazdája 2024 augusztusában ugyancsak lekapcsolta azt az eszközt, amellyel újságírók és kutatók a terjedő bejegyzéseket követték~#hiv(68).

Van ellenkező mozgás is. 2025 októbere óta az unióban a hitelesített kutatók jogszabály alapján kérhetnek adatot a legnagyobb oldalaktól~#hiv(34). A kapu tehát nem egyszerűen csukódik, hanem #emph[őrt kap]. Nyitott kérdés, mi marad annak, aki nem egyetem és nem szerkesztőség, csak türelmes.

== Kinek a szeme előtt?

A huszonkettedik fejezet azt írta, hogy a gépi képeknél a hely és az idő vizsgálata tartósabb, mint a hibavadászat. Ez ma igaz. Azt nem tudjuk, igaz marad-⁠e akkor is, amikor egy program egész #emph[eseményt] gyárt, húsz szögből, helyes árnyékkal, húsz különböző fiókra. A védekezésnek akkor már nem a képen kell állnia, hanem azon a láncon, amely a képet egy emberhez köti, aki ott volt.

Ugyanez a gép a vizsgálónak is dolgozik. Ezer iratot átnéz, amíg az ember a kávéját issza. Ha azonban mindkét oldalon gép ír és gép olvas, valakinek a végén mégis azt kell mondania: #emph[ezt én ellenőriztem, és a nevemet adom hozzá].

== Kit véd a törvény?

A magyar jog ismeri az újságírót, a kutatót, a nyomozót. Az önkéntest, aki esténként hajójeleket vet össze műholdképpel, többnyire csak adatkezelőként ismeri. A szolgálatok lehetőségeit törvény írja le, az övét senki. Mire jogosult, ha közérdekből dolgozik? Ki áll mellé, ha beperelik? És ki áll azok mellé, akiket ő sért meg?

== Ahol a kézirat tévedett

A könyv első változatában több olyan mondat állt, amely #emph[jól hangzott], és az eredeti forrás mellett megbukott.

#tabla([Néhány mondat, amely nem élte túl az ellenőrzést], ([az első változat], [a forrás szerint],), (([a frissen leégett erdő a közeli infravörösben világít], [épp fordítva, ott elsötétül],), ([a SARS első nyilvános híre jelentés volt], [kérdés volt: tud erről valaki?],), ([a vizsgálók Bejrútban túlbecsülték a robbanást], [a videókból hiányzó képkockák miatt, nem figyelmetlenségből],), ([a belgorodi dugó hajnali negyed négykor volt, kaliforniai idő szerint], [helyi idő szerint, Kaliforniában még délután volt],), ([a Hold helyzetéből rosszul számolt a csillagász], [jól számolt, a falu koordinátája volt rossz],),), (66.55, 59.45,), egyben: true)

Ezek szerencsés hibák, mert kiderültek. Olyan is maradt biztosan, amelyik nem. Aki talál egyet, az jól használta a könyvet.

== A könyv zárósora

A nyolcadik szabály azt kéri, hogy minden válasz végén ott álljon a hatókör, az eredet, a bizonytalanság és a felülvizsgálat. Egy könyvre is érvényes.

#tabla([Négy adat erről a könyvről], ([mező], [tartalom],), (([hatókör], [nyilvánosan elérhető forrásokból végzett munka, a magyar és az uniós jog 2026. decemberi állapotával],), ([eredet], [a forrásjegyzék tételei, nyilvános adatbázisok, és az ábrákhoz végzett saját számítások],), ([bizonytalanság], [leghamarabb a jogi és a műszaki részek évülnek el; több eset ma is folyamatban van],), ([felülvizsgálat], [ha egy hivatkozott tétel megdől, ha a törvény változik, és legkésőbb két év múlva],),), (28.58, 97.46,), egyben: true)

== Egy hét

#lepesek([Hét kicsi munka, naponta egy], ([Hétfő: keresd meg egy ma látott kép legkorábbi előfordulását.], [Kedd: mondd meg egy ablakból készült fényképről, merre néz az ablak.], [Szerda: írj le három becslést százalékkal és dátummal, és tedd el.], [Csütörtök: kérdezd meg egy hivataltól, amire mindig kíváncsi voltál.], [Péntek: ments el egy archívumba egy oldalt, amely fontos neked.], [Szombat: keresd meg a saját utcádat egy régi légi képen.], [Vasárnap: keress egy adatot az ellen, amiben biztos vagy.],))

Aki ezt végigcsinálja, az már nem olvasója a könyvnek, hanem folytatója.

A borító terén közben délután öt óra múlt öt perccel, a torony árnyéka hetvenhárom méter, és a padon ül valaki. Legalábbis a kép szerint.

#place.flush()
#biz((("33.1", [A Kék golyó az Apollo–17 fedélzetén készült 1972. december 7-⁠én, a hivatalos szerzője a teljes legénység.]), ("33.2", [A Twitter adataira épülő tanulmányok száma a 2023-⁠as áremelés után 13 százalékkal csökkent.]), ("33.3", [Az unióban 2025 októbere óta jogszabály ad utat a hitelesített kutatóknak a legnagyobb oldalak adataihoz.]),), (("33.4", [A nyílt forrású munka pontosságát eddig senki nem mérte meg rendszeresen.]),), (("33.5", [Ki nyomta meg a gombot?]), ("33.6", [Mennyit téved a nyílt forrású munka?]), ("33.7", [Mi lesz a szabályokból, ha a kép már nem tanú?]),))

#place.flush()
#set text(size: 10pt)
#set par(first-line-indent: 0mm, spacing: 0.8em)
#nagycim("Időrend", [A könyv fordulópontjai egy helyen. A jobb szélső szám azt a fejezetet jelöli, ahol a forrás és a magyarázat áll.], jel: "A", ide: "fug-A")
#kell(52mm)
#tabla([Papír, lemez, rádió], ([mikor], [mi történt], [fejezet],), (([1854 ősze], [John Snow házról házra járva kideríti, honnan hozzák a vizet a sohói kolera áldozatai], [28],), ([1855\. április], [Roger Fenton két képet készít ugyanarról a krími útról], [16],), ([1870\. augusztus 24.], [Moltke a párizsi lapokból értesül a francia hadsereg helyéről], [2],), ([1872\. november 13.], [Monet legvalószínűbb napja a le havre-i ablaknál], [16],), ([1881], [Simon Newcomb észreveszi, hogy a logaritmustábla eleje kopottabb], [19],), ([1920\. december], [a #emph[Strand] közli a cottingleyi tündérképeket], [14],), ([1934\. április], [megjelenik a Loch Ness-i „sebész fényképe”], [32],), ([1935\. március], [Berthold Jacobot Bázelből elhurcolják], [2],), ([1939], [megindul a BBC rádiófigyelő szolgálata], [2],), ([1941\. december 6.], [az amerikai rádiófigyelők első elemzése a japán adások hangjáról], [2],), ([1942\. március 19.], [ettől a naptól maradt fenn a Távirati Iroda rádiófigyelőjének anyaga], [29],), ([1944\. június], [a BBC felvételről kezdi adni a Big Ben harangját], [32],), ([1945\. augusztus], [a Kodak filmjein foltok jelennek meg az első atomrobbantás porától], [17],), ([1947\. május 1.], [Vandenberg tábornok a szenátusban nyolcvan százalékról beszél], [3],), ([1948\. november 3.], [a chicagói lap téves címlapja: Dewey legyőzte Trumant], [10],), ([1951 nyara], [a Yale tizenöt kutatója nyilvános nyomtatványokból fölméri az amerikai haderőt], [3],), ([1951], [Münchenben magyar figyelőosztály kezd dolgozni], [3, 29],),), (37.18, 73.05, 16.54,))

#kell(52mm)
#tabla([Fentről és hálózatban], ([mikor], [mi történt], [fejezet],), (([1959\. augusztus 14.], [az Explorer VI elkészíti az első műholdas képet a Földről], [17],), ([1960\. augusztus], [a Corona első filmtartályát elkapják a levegőben], [17],), ([1962\. október 25.], [az amerikai nagykövet légi felvételeket mutat a Biztonsági Tanácsban], [3],), ([1964], [Sherman Kent közli a becslő szavak szótárát], [13],), ([1972\. július 23.], [pályára áll az első Landsat], [17],), ([1972\. december 7.], [az Apollo–17-⁠ről elkészül a Kék golyó], [33],), ([1983], [a névrendszer fölváltja a gépek nevét őrző szövegfájlt], [20],), ([1994], [elindul a ProMED levelezőlista], [28],), ([1995\. február 22.], [elnöki rendelet nyilvánossá teszi a Corona képeit], [4, 17],), ([1996], [menteni kezdik a világhálót, elkészül az amerikai kormánybizottság jelentése], [4, 9],), ([2000\. február], [űrrepülőgép radarja fölméri a Föld domborzatát], [15],), ([2001\. november], [megjelenik a NATO nyílt forrású kézikönyve], [1],), ([2003\. február 10.], [a ProMED egy kérdést közöl egy kantoni járványról], [28],), ([2003\. március 7.], [az Atomenergia-ügynökség hamisnak nevezi a nigeri iratokat], [10],), ([2005], [megjelenik a Google Earth], [4],), ([2006\. január 6.], [amerikai törvény határozza meg az OSINT fogalmát], [1, 4],), ([2008], [ingyenes lesz a Landsat archívuma], [4, 17],), ([2010\. január 12.], [a haiti földrengés után önkéntesek rajzolják meg a főváros térképét], [28],),), (37.18, 72.91, 16.54,))

#kell(52mm)
#tabla([A második nemzedék], ([mikor], [mi történt], [fejezet],), (([2010], [elindul a Fortepan], [29],), ([2013\. április 15.], [merénylet Bostonban, utána téves megnevezés a hálón], [6],), ([2014\. július 14.], [elindul a Bellingcat], [4],), ([2014\. július 17.], [lelövik az MH17-⁠es járatot], [23],), ([2016\. április], [a panamai iratok közlése], [19],), ([2017\. augusztus 15.], [a Nemzetközi Büntetőbíróság videókra alapozott elfogatóparancsa], [6],), ([2017\. november], [a Strava közzéteszi a hőtérképét], [8],), ([2018\. május 25.], [alkalmazni kell az általános adatvédelmi rendeletet], [5],), ([2018\. szeptember 24.], [a BBC bemutatja a zeleveti gyilkosság vizsgálatát], [24],), ([2020\. július], [tanulmány az észak-koreai vizeken halászó sötét flottáról], [18],), ([2020\. augusztus 4.], [robbanás a bejrúti kikötőben], [25],), ([2020\. augusztus 27.], [az üres csempék nyomán megjelenik a hszincsiangi vizsgálat], [26],), ([2022\. február 24.], [torlódás a forgalmi térképen Belgorod mellett], [27],), ([2022\. április 4.], [műholdképek a bucsai Jablunszka utcáról], [27],), ([2022\. november 17.], [a hágai bíróság ítéletet hirdet az MH17 ügyében], [23],), ([2022\. november 22.], [az Európai Bíróság korlátozza a tulajdonosi adatok nyilvánosságát], [5, 19],), ([2023\. május 22.], [hamis kép terjed egy robbanásról a Pentagonnál], [22],), ([2023\. június 22.], [bírság kitalált ítéletekre hivatkozó ügyvédeknek], [22],), ([2025\. január 28.], [az RDAP váltja a WHOIS-t], [20],), ([2025\. február 2.], [életbe lépnek a mesterséges intelligenciáról szóló rendelet első tilalmai], [5],), ([2025\. július 9.], [a strasbourgi bíróság ítélete az MH17 ügyében], [23],), ([2025\. október 29.], [a hitelesített kutatók adatot kérhetnek a legnagyobb oldalaktól az unióban], [33],),), (38.90, 71.28, 16.54,))

#nagycim("Fogalomtár", [Az angol szó azért áll mindenütt a magyar mellett, mert a szakirodalom nagyobb része angolul van, és a kereső azt ismeri.], jel: "B", ide: "fug-B")
#kell(52mm)
#tabla(none, ([magyarul], [angolul], [mit jelent],), (([adatkezelés], [processing], [személyes adaton végzett bármely művelet, a megnézett oldal elmentésétől a törlésig],), ([aktív gyűjtés], [active collection], [kérdezéssel, belépéssel, letapogatással járó gyűjtés, amelyről a másik fél tudomást szerezhet],), ([alapgyakoriság], [base rate], [milyen gyakori a keresett dolog a sokaságban, mielőtt bármit mértünk volna],), ([álhír], [disinformation], [szándékosan terjesztett hamis állítás],), ([becslő szó], [word of estimative probability], [szó, amelyhez előre megadott százaléksáv tartozik],), ([bizonyítéki példány], [evidence copy], [az eredeti, érintetlen mentés, lenyomattal],), ([bizonyosság], [confidence], [mennyire jó az alap, amelyre az ítélet épül],), ([Brier-pont], [Brier score], [a kimondott esély és a valóság különbségének négyzete, a kisebb a jobb],), ([csempe], [tile], [a digitális térkép egyetlen négyzete],), ([elemzés], [analysis], [az adatok egymás mellé állítása és mérlegelése egy kérdés szempontjából],), ([ellenpróba], [control], [ismert eset, amelyen a módszer kipróbálható],), ([előválogatás], [triage], [gyors szűrés, amely eldönti, mivel érdemes foglalkozni],), ([eredetlánc], [provenance], [honnan jött az adat, és kinek a kezén ment át],), ([gépi letöltés], [scraping], [nyilvános oldal tartalmának tömeges, programmal végzett mentése],), ([hátrametszés], [resection], [a saját hely kiszámítása ismert pontok közt mért szögekből],), ([helymeghatározás], [geolocation], [annak megállapítása, hol készült egy felvétel],), ([hiteles időbélyeg], [trusted timestamp], [harmadik fél aláírása arról, hogy egy jelsor egy adott pillanatban létezett],), ([időmeghatározás], [chronolocation], [annak megállapítása, mikor készült egy felvétel],), ([jogalap], [legal basis], [az ok, amelyre hivatkozva személyes adat kezelhető],), ([képi lenyomat], [perceptual hash], [a látványból számolt rövid jelsor, hasonló képeknél hasonló],), ([képpontméret], [ground sample distance], [hány méter a földön egyetlen képpont],), ([kérdés, követelmény], [intelligence requirement], [mit akar tudni a megbízó, és mit tesz a válasszal],), ([kérdésfa], [question tree], [nagy kérdés szétbontása olyan kicsikre, amelyekre van forrás],), ([kiszivárgott adat], [leaked data], [nyilvánosságra került belső anyag, amely attól még nem nyílt forrás],), ([közérdekű adat], [public interest data], [közfeladatot ellátó szerv kezelésében lévő, bárki által kikérhető adat],), ([köztesség], [betweenness], [hányszor vezet át valakin két másik ember közt a legrövidebb út],), ([lenyomat], [hash], [fájlból számolt rövid jelsor, amely a legkisebb változásra is teljesen más lesz],), ([megerősítés], [corroboration], [ugyanaz az állítás egy másik, független forrásból],), ([megerősítési torzítás], [confirmation bias], [hajlam arra, hogy azt vegyük észre, ami minket igazol],), ([metaadat], [metadata], [adat az adatról: mikor, mivel, ki készítette],), ([minősített adat], [classified information], [törvény szerint titkosnak nyilvánított adat],), ([munkapéldány], [working copy], [a másolat, amelyen dolgozni szabad],), ([napló], [log], [a lépések, keresések és döntések időrendi följegyzése],), ([nyers adat], [raw data], [elsődleges forrásból származó, szerkesztetlen anyag],), ([nyílt forrás], [open source], [amit bárki megfigyelhet, megvehet vagy kikérhet; nem azonos a nyílt forráskódú programmal],), ([oldalra olvasás], [lateral reading], [egy oldal megítélése abból, mit mondanak róla mások],), ([összehangolt fiókok], [coordinated accounts], [több fiók közös irányítással, különállónak mutatva],), ([passzív gyűjtés], [passive collection], [nézés és olvasás, amelyről a másik fél nem értesül],), ([radarműhold], [synthetic aperture radar], [maga világítja meg a földet, felhőn át és éjjel is lát],), ([strukturált módszer], [structured analytic technique], [kötött lépésekből álló elemzés, amelyet más is végigkövethet],), ([személyes adat], [personal data], [minden adat, amely alapján egy élő ember azonosítható],), ([szürke irodalom], [grey literature], [könyvkereskedelembe nem kerülő kiadvány: jelentés, jegyzőkönyv, szakdolgozat],), ([takarás], [occlusion], [két tárgy fedése a képen, amely egyenest jelöl ki a nézőponthoz],), ([tanúsítványnapló], [certificate transparency log], [a honlapok titkosító tanúsítványainak nyilvános jegyzéke],), ([tényellenőrzés], [fact-checking], [közölt állítás utólagos vizsgálata],), ([tényleges tulajdonos], [beneficial owner], [az az ember, aki a cégek láncának végén dönt vagy részesedik],), ([téves hír], [misinformation], [hamis állítás, amelyet a továbbadója igaznak hisz],), ([torzítás], [cognitive bias], [az ítélkezés rendszeres, kiszámítható hibája],), ([utólagos okosság], [hindsight bias], [az az érzés, hogy a történtek előre láthatók voltak],), ([valószínűség], [probability], [mekkora az esélye, hogy az esemény bekövetkezik],), ([változáskeresés], [change detection], [két időpontban készült kép összevetése],), ([versengő magyarázatok elemzése], [analysis of competing hypotheses], [táblázat, amely minden magyarázatot minden adattal összevet],), ([világidő], [UTC], [a nullás hosszúsági körhöz igazított közös idő, a naplók ideje],), ([visszhang], [circular reporting], [egyetlen forrás, amely több úton, többnek látszva jut el hozzánk],),), (32.02, 29.79, 64.23,))

#nagycim("Rövidítések", [A szakma imádja a betűszavakat. Ez a lista azt is mutatja, melyiket érdemes elfelejteni.], jel: "C", ide: "fug-C")
#kell(52mm)
#tabla([Betűszavak], ([rövidítés], [feloldás], [magyarul],), (([ACH], [Analysis of Competing Hypotheses], [versengő magyarázatok elemzése],), ([ADS-B], [Automatic Dependent Surveillance–Broadcast], [repülőgépek nyilvános helyzetjelentése],), ([AIS], [Automatic Identification System], [hajók azonosító jeladója],), ([C2PA], [Coalition for Content Provenance and Authenticity], [szövetség a képek aláírt eredetéért],), ([DNS], [Domain Name System], [az internet névrendszere],), ([DSA], [Digital Services Act], [az unió rendelete a digitális szolgáltatásokról],), ([Exif], [Exchangeable image file format], [a képfájlba írt felvételi adatok],), ([FBIS], [Foreign Broadcast Information Service], [az amerikai rádiófigyelő szolgálat],), ([GAN], [generative adversarial network], [képet rajzoló gépi tanulási eljárás],), ([GDPR], [General Data Protection Regulation], [általános adatvédelmi rendelet],), ([GEOINT], [geospatial intelligence], [térképi és képi hírszerzés],), ([GPHIN], [Global Public Health Intelligence Network], [kanadai járványfigyelő hálózat],), ([HUMINT], [human intelligence], [emberi forrásból végzett hírszerzés],), ([ICC], [International Criminal Court], [Nemzetközi Büntetőbíróság],), ([IMINT], [imagery intelligence], [képi hírszerzés],), ([IMO-szám], [International Maritime Organization], [a hajó egész életére szóló azonosítója],), ([JIT], [Joint Investigation Team], [közös nyomozócsoport, itt az MH17 ügyében],), ([MMSI], [Maritime Mobile Service Identity], [a hajó rádiójának kilencjegyű száma],), ([OSINF], [open source information], [nyílt forrásból való, föl nem dolgozott anyag],), ([OSINT], [open source intelligence], [nyílt forrású hírszerzés, információgyűjtés],), ([OSM], [OpenStreetMap], [önkéntesek szabad világtérképe],), ([RDAP], [Registration Data Access Protocol], [a webcímek nyilvántartásának lekérdezése],), ([SAR], [synthetic aperture radar], [képalkotó radar],), ([SHA-256], [Secure Hash Algorithm], [elterjedt lenyomatkészítő eljárás],), ([SIGINT], [signals intelligence], [rádiójelek és hálózatok lehallgatása],), ([SOCMINT], [social media intelligence], [közösségi oldalakból nyert hírszerzés],), ([SRTM], [Shuttle Radar Topography Mission], [a Föld domborzatának radaros fölmérése, 2000],), ([TLP], [Traffic Light Protocol], [közlekedési lámpa jelölés a továbbadhatóságra],), ([UTC], [Coordinated Universal Time], [egyezményes világidő],), ([VPN], [virtual private network], [magánhálózat, amely más címet mutat],), ([WHOIS], [who is], [a webcímek régi nyilvántartása],),), (19.98, 53.81, 52.22,))

#nagycim("Forráskatalógus", [Csupa olyan hely, amelyet böngészővel bárki megnyithat. A címeket 2026. december 28-⁠án néztük végig. Ahol belépés vagy díj kell, ott oda van írva.], jel: "D", ide: "fug-D")
#tabla([Magyarország: állam, jog, statisztika], ([hely], [mire jó],), (([parlament.hu], [irományok, szavazások, képviselői vagyonnyilatkozatok],), ([magyarkozlony.hu], [a kihirdetett jogszabályok hiteles szövege],), ([net.jogtar.hu, njt.hu], [hatályos jogszabályok],), ([eakta.birosag.hu], [névtelenített bírósági határozatok],), ([valasztas.hu], [választási eredmények szavazókörönként],), ([allamkincstar.gov.hu], [költségvetés, önkormányzati törzsadatok, támogatások],), ([ksh.hu], [népesség, gazdaság, településsoros adatok],), ([kozadat.hu], [közfeladatot ellátó szervek közzétételi jegyzéke],), ([kimittud.hu], [közérdekű adatigénylések és a válaszok],), ([naih.hu], [az adatvédelmi hatóság határozatai és tájékoztatói],),), (42.75, 83.25,), egyben: true)

#tabla([Magyarország: cég és pénz], ([hely], [mire jó],), (([e-⁠cegjegyzek.hu], [ingyenes céginformáció],), ([e-⁠beszamolo.im.gov.hu], [éves beszámolók, kiegészítő mellékletekkel],), ([ekr.gov.hu], [közbeszerzési eljárások, szerződések],), ([sztnh.gov.hu], [szabadalmak, védjegyek],), ([k-⁠monitor.hu], [közpénzekről szóló sajtócikkek adatbázisa],),), (47.60, 78.40,), egyben: true)

#tabla([Magyarország: idő, táj, emlékezet], ([hely], [mire jó],), (([met.hu, odp.met.hu], [időjárás, régi mérések letölthetően],), ([hydroinfo.hu], [folyók, tavak vízállása],), ([web.okir.hu], [környezeti adatok, telephelyek, hulladék],), ([fentrol.hu], [archív légi fényképek],), ([maps.hungaricana.hu, maps.arcanum.com], [régi térképek, a mai térképre illesztve],), ([fortepan.hu], [fényképek a huszadik századból, dátummal],), ([nava.hu], [rádió- és tévéműsorok archívuma, a teljes anyag kijelölt helyeken],), ([epa.oszk.hu, adt.arcanum.com], [folyóiratok és újságok, az utóbbi előfizetéssel],), ([webarchivum.oszk.hu], [mentett magyar honlapok],), ([mnl.gov.hu], [levéltári katalógusok, digitalizált iratok],), ([archivum.org], [a Blinken OSA Archívum: hidegháború, emberi jogok],),), (50.39, 75.61,), egyben: true)

#tabla([Térkép és műhold], ([hely], [mire jó],), (([openstreetmap.org], [szabad világtérkép, helyi tudással],), ([overpass-⁠turbo.eu], [kérdések a szabad térképhez: hol van vasút mellett víztorony?],), ([browser.dataspace.copernicus.eu], [Sentinel-képek, 2014-⁠től],), ([earthexplorer.usgs.gov], [Landsat, Corona és légi képek, regisztrációval],), ([worldview.earthdata.nasa.gov], [napi kép az egész Földről],), ([firms.modaps.eosdis.nasa.gov], [tűzpontok néhány órás késéssel],), ([livingatlas.arcgis.com\/wayback], [a világ műholdképes térképének régi változatai],), ([mapillary.com], [utcai képek önkéntesektől],), ([suncalc.org], [a Nap állása és az árnyék bármely helyen és időben],), ([peakfinder.com], [a látóhatár hegyei bármely pontról],), ([geonames.org], [településnevek, más nyelvű alakok, koordináták],),), (57.82, 69.02,), egyben: true)

#tabla([Hajó, repülő, földrengés, időjárás], ([hely], [mire jó],), (([marinetraffic.com, vesselfinder.com], [hajók élő helyzete, a régi adat fizetős],), ([globalfishingwatch.org], [halászhajók, sötét flották],), ([gisis.imo.org], [hajók és hajótársaságok hivatalos adatai, regisztrációval],), ([adsb.lol, globe.adsbexchange.com], [repülőgépek jelei, szűrés nélkül],), ([opensky-⁠network.org], [repülési adatok kutatóknak],), ([earthquake.usgs.gov, emsc-⁠csem.org], [földrengések, percek alatt],), ([ogimet.com], [időjárás-jelentések állomásonként, évekre vissza],), ([wunderground.com\/history], [egy nap időjárása egy adott helyen],), ([lightningmaps.org], [villámok élőben],),), (52.05, 73.95,), egyben: true)

#tabla([Cég, pénz, szankció], ([hely], [mire jó],), (([opencorporates.com], [több mint kétszázmillió cég, sok ország jegyzékéből],), ([e-⁠justice.europa.eu], [az uniós cégjegyzékek közös keresője],), ([find-and-update.company-information.service.gov.uk], [a brit cégjegyzék, teljes iratokkal, ingyen],), ([sec.gov\/edgar], [amerikai tőzsdei cégek jelentései],), ([search.gleif.org], [cégek nemzetközi azonosítója és anyavállalata],), ([ted.europa.eu], [uniós közbeszerzések],), ([offshoreleaks.icij.org], [kiszivárgott iratokból épített cégadatbázis],), ([aleph.occrp.org], [iratok és nyilvántartások újságíróknak, részben belépéssel],), ([opensanctions.org, sanctionsmap.eu], [szankciós listák],),), (59.64, 66.36,), egyben: true)

#tabla([Kép, háló, archívum], ([hely], [mire jó],), (([tineye.com], [képkereső, a legkorábbi előfordulás szerint is rendez],), ([exiftool.org], [a képfájl minden adatát kiírja, a saját gépeden],), ([invid-⁠project.eu], [böngészőbővítmény videók ellenőrzéséhez],), ([contentcredentials.org], [aláírt képek eredetadatainak megnézése],), ([lookup.icann.org], [ki és mikor jegyezte be a webcímet],), ([crt.sh], [egy webcím összes tanúsítványa],), ([stat.ripe.net], [hálózati címek gazdája és útvonala],), ([urlscan.io], [egy oldal biztonságos megnyitása más gépén; a kérés nyilvános lehet],), ([web.archive.org, archive.ph], [oldalak mentése és régi változatai],), ([perma.cc], [tartós hivatkozás szerkesztőségeknek és egyetemeknek],), ([wikidata.org], [nevek, azonosítók, kapcsolatok, minden nyelven],),), (43.09, 82.91,), egyben: true)

#tabla([Járvány, válság, háború, statisztika], ([hely], [mire jó],), (([promedmail.org], [járványhírek orvosoktól],), ([who.int\/emergencies\/disease-outbreak-news], [a világszervezet járványjelentései],), ([reliefweb.int], [segélyszervezetek jelentései],), ([data.humdata.org], [válságok adatai letölthetően],), ([acleddata.com], [fegyveres összecsapások adatbázisa, regisztrációval],), ([gdeltproject.org], [a világ híreinek gépi jegyzéke],), ([ec.europa.eu\/eurostat, data.worldbank.org, ourworldindata.org], [nemzetközi összehasonlító adatok],), ([eur-⁠lex.europa.eu], [az unió joga, magyarul is],), ([bellingcat.com, gijn.org], [esettanulmányok és útmutatók],),), (67.06, 58.94,), egyben: true)

Három figyelmeztetés a listához. Az első: egy cím ma él, holnap nem, ezért a mentés szabálya itt is érvényes. A második: a külföldi oldalakon a saját országuk joga szerint kerül ki adat, és ami ott nyilvános, azt itthon nem feltétlenül szabad közölni. A harmadik: egyikük sem mond igazat attól, hogy ezen a listán van.

#nagycim("Ellenőrző lapok", [Másolásra szánt űrlapok. Üresen hagyni szabad, csak tudni kell, hogy üres.], jel: "E", ide: "fug-E")
#tabla([1\. Kérdéslap], ([kérdés], [válasz],), (([Mit akarok tudni, egy mondatban?], [#v(5.6mm)],), ([Ki fogja használni, és mire?], [#v(5.6mm)],), ([Mit tesz másképp az igen és a nem után?], [#v(5.6mm)],), ([Milyen kisebb kérdésekre bontható?], [#v(5.6mm)],), ([Milyen adat cáfolna meg?], [#v(5.6mm)],), ([Mikor hagyom abba?], [#v(5.6mm)],), ([Van-⁠e benne élő ember adata, és mi a jogalap?], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([2\. Mentőlap], ([mező], [kitöltendő],), (([sorszám], [#v(5.6mm)],), ([webcím], [#v(5.6mm)],), ([mentés ideje, világidőben], [#v(5.6mm)],), ([az első közlés ideje és helye], [#v(5.6mm)],), ([ki tette közzé], [#v(5.6mm)],), ([fájlnév és SHA-256 lenyomat], [#v(5.6mm)],), ([harmadik félnél őrzött másolat címe], [#v(5.6mm)],), ([mit állít], [#v(5.6mm)],), ([mit #emph[nem] állít], [#v(5.6mm)],), ([ki nyúlt hozzá, mikor], [#v(5.6mm)],),), (59.25, 66.75,), egyben: true, racs: true)

#tabla([3\. Kép- és videólap], ([kérdés], [válasz], [alap],), (([Volt-⁠e már korábban fönn?], [#v(5.6mm)], [#v(5.6mm)],), ([Hol készült? Melyik jel dönt?], [#v(5.6mm)], [#v(5.6mm)],), ([Mikor készült? Melyik jel dönt?], [#v(5.6mm)], [#v(5.6mm)],), ([Mi állt a gép előtt, és mi maradt ki a képből?], [#v(5.6mm)], [#v(5.6mm)],), ([Kié, és elérhető-⁠e?], [#v(5.6mm)], [#v(5.6mm)],), ([Van-⁠e másik felvétel ugyanarról?], [#v(5.6mm)], [#v(5.6mm)],), ([Mi #emph[nem] illik össze?], [#v(5.6mm)], [#v(5.6mm)],),), (66.00, 30.00, 30.00,), egyben: true, racs: true)

#tabla([4\. Forráslap], ([kérdés], [válasz],), (([Látta, hallotta, olvasta vagy kikövetkeztette?], [#v(5.6mm)],), ([Honnan tudhatta?], [#v(5.6mm)],), ([Mit nyer vagy veszít azzal, ha elhiszik?], [#v(5.6mm)],), ([Bejött-⁠e, amit korábban mondott?], [#v(5.6mm)],), ([Ki láthatta tőle függetlenül ugyanezt?], [#v(5.6mm)],), ([Jel (betű és szám):], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#tabla([5\. Versengő magyarázatok], ([adat], [1\. magyarázat], [2\. magyarázat], [3\. magyarázat],), (([#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)],), ([#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)],), ([#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)],), ([#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)],), ([Hány ellentmondás?], [#v(5.6mm)], [#v(5.6mm)], [#v(5.6mm)],),), (32.90, 31.03, 31.03, 31.03,), egyben: true, racs: true)

#tabla([6\. Közlés előtt], ([kérdés], [igen vagy nem],), (([Az első mondat felel a kérdésre?], [#v(5.6mm)],), ([Minden állítás mögött ott a forrása?], [#v(5.6mm)],), ([Külön áll az esély és a bizonyosság?], [#v(5.6mm)],), ([Ott a legerősebb ellenérv?], [#v(5.6mm)],), ([Kell-⁠e benne név, arc, pontos hely?], [#v(5.6mm)],), ([Megkérdeztem-⁠e az érintettet?], [#v(5.6mm)],), ([Kinek árthat, ha igazam van? És ha nincs?], [#v(5.6mm)],), ([Le van írva, mitől változna meg a válasz?], [#v(5.6mm)],),), (66.00, 60.00,), egyben: true, racs: true)

#nagycim("Becslő szavak és forráskód", [Két sorozat, amelyet elég egyszer megtanulni. A lényegük, hogy a jelentés elején odaírjuk, melyiket használjuk.], jel: "F", ide: "fug-F")
#tabla([Javasolt magyar becslő szavak, a mai amerikai szabvány sávjaival], ([ezt írd], [ezt jelenti], [angolul],), (([szinte biztosan nem], [1–5%], [almost no chance],), ([nagyon valószínűtlen], [5–20%], [very unlikely],), ([valószínűtlen], [20–45%], [unlikely],), ([nagyjából fele-fele], [45–55%], [roughly even chance],), ([valószínű], [55–80%], [likely],), ([nagyon valószínű], [80–95%], [very likely],), ([szinte biztos], [95–99%], [almost certain],),), (48.20, 31.34, 46.45,), egyben: true)

A sávok az amerikai elemzési szabványból valók~#hiv(97), a magyar szavak a könyv javaslatai. Azt, hogy a magyar olvasó melyik szó mögé hány százalékot gondol, tudomásunk szerint senki nem mérte meg. A #emph[lehetséges], az #emph[elképzelhető], a #emph[nem zárható ki] és a #emph[felmerül a gyanú] szándékosan hiányzik.

#tabla([Bizonyosság], ([szint], [mikor írható],), (([magas], [több, egymástól független és különböző fajta forrás; kevés feltevés],), ([közepes], [hihető, összeillő források, de nem elég sok vagy nem elég független],), ([alacsony], [egyetlen forrás, vagy ellentmondó, töredékes adat],),), (22.42, 103.58,), egyben: true)

#tabla([Admiralty-kód], ([betű], [a forrás], [szám], [az állítás],), (([A], [teljesen megbízható], [1], [más, független forrás megerősíti],), ([B], [rendszerint megbízható], [2], [valószínűleg igaz],), ([C], [elég megbízható], [3], [lehetséges, hogy igaz],), ([D], [rendszerint nem megbízható], [4], [kétséges],), ([E], [megbízhatatlan], [5], [valószínűtlen],), ([F], [nem ítélhető meg], [6], [nem ítélhető meg],),), (13.92, 45.42, 13.92, 52.74,), egyben: true)

#nagycim("Jogszabályhelyek", [Vázlat a 2026 decemberében hatályos szövegről. Ügyben a teljes szakaszt és a bírói gyakorlatot kell elolvasni, lehetőleg ügyvéddel.], jel: "G", ide: "fug-G")
#tabla([Büntetőjog], ([hely], [miről szól],), (([Btk. 219. §], [visszaélés személyes adattal],), ([Btk. 222. §], [zaklatás: rendszeres vagy tartós háborgatás],), ([Btk. 422. §], [tiltott adatszerzés: levél, üzenet, lakás titkos kifürkészése],), ([Btk. 422\/A. §], [lakás vagy bekerített hely megfigyelése és fölvétele drónnal],), ([Btk. 423. §], [információs rendszer vagy adat megsértése, ide tartozik a jogosulatlan belépés],), ([Btk. 424. §], [az ehhez szükséges jelszó vagy program készítése, átadása],),), (27.20, 98.80,), egyben: true)

#tabla([Személy és kép], ([hely], [miről szól],), (([Ptk. 2:42–2:43. §], [a személyiségi jogok: magánélet, becsület, jó hírnév],), ([Ptk. 2:48. §], [képmás és hangfelvétel: hozzájárulás kell, kivéve tömegfelvételnél és nyilvános közéleti szereplésnél],), ([Ptk. 2:50. §], [kegyeleti jog: a meghalt ember emlékének védelme],), ([Szjt. 34. §], [idézés a forrás megnevezésével, indokolt terjedelemben],), ([Szjt. 35\/A. §], [szöveg- és adatbányászat],), ([Szjt. 68. §], [közterületen állandóan álló alkotás látképe],),), (27.35, 98.65,), egyben: true)

#tabla([Adat], ([hely], [miről szól],), (([GDPR 6. cikk], [a jogalapok, köztük a jogos érdek],), ([GDPR 9. cikk], [a különleges adatok, köztük amit az érintett maga hozott nyilvánosságra],), ([GDPR 14. cikk], [tájékoztatás, ha az adat nem az érintettől származik],), ([GDPR 85. és 89. cikk], [kivételek újságírásra, tudományos és levéltári célra],), ([Infotv. 26–31. §], [a közérdekű adat megismerése, határidők, bírósági út],), ([MI-rendelet 5. cikk], [tiltott gyakorlatok, köztük az arcképek válogatás nélküli begyűjtése],), ([MI-rendelet 50. cikk], [a géppel előállított kép, hang és videó megjelölése],), ([Nbtv. 8\/A. és 39. §], [a szolgálatok nyílt forrású munkája],),), (36.11, 89.89,), egyben: true)

A teljes szövegek címe a forrásjegyzékben áll~#hiv(1, 2, 3, 4, 5, 8, 9).

#nagycim("Lenyomatok", [A harminchárom fejezet forrásszövegének SHA-256 lenyomata. Ugyanezt mutatják a hátsó előzék négyzetei.], jel: "H", ide: "fug-H")
#lenyomatok((("1", "570211aacc86139f49634a18ba0550c5695b798508d80855a47710cf468d6bb4"), ("2", "6ce3de257437ec15b9586a974dfb136cd98ab834ebbc376eb44fe69a8619aee5"), ("3", "5e99906ba8a73e385a785ed8f258227c347640b0bf781626d84d5d03464134f0"), ("4", "ff83e0d48118f8a14777592909784129cce20f0d016c04fe068a386ab3ae269b"), ("5", "559f5407f75109ee84890c008ccd8ae794cd5e5a57bda3b02acad45785d208cc"), ("6", "ada6259b36853c1d4e8b0be8e51c48a30c703ea856923e7ac4c372a908b60ddb"), ("7", "a3719f5ae55359cba1f14a8e1ac92177f1035d82ba499516cd6979eb3393091f"), ("8", "131091d53ec842ffb6d064afac3b4821735a6303deb1b6df2eeef3decf1ffb74"), ("9", "71a5d8f0982bcbedb2fc6e66fe9715b6ff8eef023da1dc0d26a878e198717480"), ("10", "1dc5f665d25562c2d328cd4144cd3dd7a3756b6b60f57cbc7a0d921d25a1f3b5"), ("11", "e55a2e34c79a53705a0d31650202db863101a9c68ea24d8b8830cb959b885d05"), ("12", "87365f5e372806d1fe2036bc595ee674cfb00b8292e4b736faedebe1c206e441"), ("13", "643f880777b0d3ce83f81eed6b72e974883391f6119402c6b775334a66d419cf"), ("14", "695e80df06db98a47c3ce9f07d0721c7f9697f53d0b6cfa0283ef5c1ab8af6c6"), ("15", "d3727829bfb57f304ebb900018eebe816e01e9709413822933b141f27fb94c07"), ("16", "0f2d0d7955d82fdac1ecf76cfb389ae53b8c5b5091ffc0c2fe780f912604221d"), ("17", "194b5f4fa3f9323e30eeeae1ac0cffc90d17614a9740d00fe5840ae8d1c523e8"), ("18", "ba05b0fc9f0de85b3dc88823543869fdd281752c37c4b18aecbce7d7ff2ac458"), ("19", "0b1cc40360e7a4d4d89b34847ca7c304afac6f328d843b5f71f72b5fa041c989"), ("20", "3bf98782257b50537ccd3e9a48774ad751d86b310f064b113286aadb4b0df3af"), ("21", "f0cce8a903879cb1a4b06fd93d15b40f1805c37109b2d5d545a1fad8e855456d"), ("22", "5cadd9c1a7c2b30ad2f06c25c77e032e2e3a7a9821fb0c6c3696cda0771955fb"), ("23", "ef312640a33378c1de94d3e1812c4bd2e18efdae170ae07b6a5c7191d6383b8a"), ("24", "03f35010c1bed74637b330b9b40ba3224582fbdd7588adb819f56ba91c6f1cb3"), ("25", "0ba21e3e7a3b2aa4294450f79a69132fb196e876b8a6b2ac519fdf1c63c49a4e"), ("26", "3d83ff652f0b6661fbc3caa87783fd3fb1a1b24a1b904c4759b113ac6453e477"), ("27", "cf6fa9541b03961c27b6792996f38822a092d1c18db931bcdccad0dbc1339221"), ("28", "1aed59082c62f3e68e998c2c9451e2c066296b94980b44117a5b70cf047a4bb6"), ("29", "79bdd1b6c23c1daabc735637414ba1ae35397ae32c4adf29a6461517aec63c48"), ("30", "92ceae84718997370e50afeff43ab187c3db062752fd14c364e89223a67dca86"), ("31", "0dbcf5108ea613746c10dd6eed78df06dff7990194c573719ab2e28e5fd90ddb"), ("32", "f16a9ac25b4df47a3a4157a1c15f733de35a71314d287976c039f6da352ee87e"), ("33", "f64aa31c19d7a14e5dd53d91960eb42854e801e38c3b5e59b5c7a8fe0afc8160")))

A számítás a fejezet szövegfájljára vonatkozik, úgy, ahogy a tördelés előtt állt. Akinek a forrásszöveg is megvan, a #kod("shasum -a 256") paranccsal ellenőrizheti, hogy egyetlen vessző sem változott.

#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "I", ide: "fug-I")
#block(above: 7mm, below: 3mm, sticky: true, fill: petrol, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Biztos])
#regi([1.1], [OSINT az, amit egy kérdés miatt, nyilvánosan elérhető forrásból gyűjtöttek, megrostáltak és átadtak.], ide: "tet-1")
#regi([1.2], [Nyílt az a forrás, amelyet bárki megfigyelhet, megvásárolhat vagy kikérhet jogosulatlan hozzáférés nélkül.], ide: "tet-1")
#regi([1.3], [A hírolvasás önmagában még nem OSINT.], ide: "tet-1")
#regi([2.1], [Moltkéhoz 1870. augusztus 24–25-⁠én sajtóhírek jutottak el Mac-Mahon seregéről, és a kanyart előkészítette, mielőtt a lovassága megerősítette volna.], ide: "tet-2")
#regi([2.2], [A BBC 1939-⁠től, az Egyesült Államok 1941-⁠től rendszeresen figyelte az idegen rádiókat.], ide: "tet-2")
#regi([2.3], [Berthold Jacob elrablása megelőzte a híres ranglista megjelenését.], ide: "tet-2")
#regi([3.1], [A Yale-en 1951-⁠ben 15 ember nyilvános nyomtatványokból készített 627 oldalas felmérést az amerikai haderőről.], ide: "tet-3")
#regi([3.2], [A 95 százalék Truman mondata; Kent becslése 90 volt, és a tanulmány pontosságára vonatkozott, nem a nyilvános adatok arányára.], ide: "tet-3")
#regi([3.3], [A „nyolcvan százalék” Vandenberg 1947-⁠es mondatában kívánság, nem mérés.], ide: "tet-3")
#regi([4.1], [Az Egyesült Államok 1995-⁠ben nyilvánossá tette az első kémműholdak képeit, 2008-⁠ban ingyenessé a Landsat archívumát.], ide: "tet-4")
#regi([4.2], [A Google Earth 2005-⁠ben jelent meg.], ide: "tet-4")
#regi([4.3], [A Bellingcat 2014. július 14-⁠én indult, három nappal az MH17 lelövése előtt.], ide: "tet-4")
#regi([5.1], [A nyilvánosan elérhető személyes adat is személyes adat, a kezeléséhez jogalap kell.], ide: "tet-5")
#regi([5.2], [Jelszó megkerülése akkor is bűncselekmény, ha könnyű volt.], ide: "tet-5")
#regi([5.3], [Magyarországon bárki kérhet közérdekű adatot, a válasz határideje 15 nap, egyszer meghosszabbítható.], ide: "tet-5")
#regi([5.4], [Az Európai Bíróság 2022-⁠ben érvénytelenítette a tényleges tulajdonosok adatainak általános nyilvánosságát.], ide: "tet-5")
#regi([6.1], [A 2013-⁠as bostoni merénylet után az internetes nyomozás Sunil Tripathit tévesen nevezte meg, ő egy hónappal korábban meghalt.], ide: "tet-6")
#regi([6.2], [A Nemzetközi Büntetőbíróság 2017-⁠ben közösségi oldalakon terjedő videókra is alapozott elfogatóparancsot.], ide: "tet-6")
#regi([6.3], [A Berkeley-jegyzőkönyv az áldozatok mellett a vizsgáló védelmét is előírja.], ide: "tet-6")
#regi([7.1], [A gyűjtés előtt leírt, eldönthető kérdés rövidíti a munkát, és láthatóvá teszi a hiányt.], ide: "tet-7")
#regi([7.2], [A megerősítési torzítás képzett embereket is érint.], ide: "tet-7")
#regi([8.1], [A Strava 2017-⁠es hőtérképén katonai létesítmények körvonala is felismerhető volt.], ide: "tet-8")
#regi([8.2], [Egy megnyitott oldal gazdája látja a látogató hálózati címét és az időpontot.], ide: "tet-8")
#regi([8.3], [A magánhálózat címet cserél, névtelenséget nem ad.], ide: "tet-8")
#regi([9.1], [A 2013-⁠as webcímek 38 százaléka tíz év múlva elérhetetlen volt.], ide: "tet-9")
#regi([9.2], [Az SHA-256 lenyomat egyetlen jel változására teljesen megváltozik, és azt igazolja, hogy a fájl azonos, nem azt, hogy igaz.], ide: "tet-9")
#regi([9.3], [Az archív oldalak elemei különböző időpontokból származhatnak.], ide: "tet-9")
#regi([10.1], [A forrás megbízhatósága és az állítás hitelessége két külön mérték.], ide: "tet-10")
#regi([10.2], [Azonos eredetű közlések nem erősítik egymást.], ide: "tet-10")
#regi([10.3], [A nigeri iratok hamisítványok voltak, az Atomenergia-ügynökség 2003 márciusában ezt jelentette a Biztonsági Tanácsnak.], ide: "tet-10")
#regi([10.4], [Curveball 2011-⁠ben elismerte, hogy hazudott.], ide: "tet-10")
#regi([11.1], [A nyilvános adatok nagy része űrlapok és katalógusok mögött van, ahová az általános keresők nem látnak be.], ide: "tet-11")
#regi([11.2], [A találatok sorrendje nem hitelességi sorrend.], ide: "tet-11")
#regi([11.3], [A dokumentált nulla találat is adat.], ide: "tet-11")
#regi([12.1], [A mindennel összeférő adat nem dönt a magyarázatok közt.], ide: "tet-12")
#regi([12.2], [Ritka jelenség keresésekor a jó szűrő riasztásainak többsége is téves lehet.], ide: "tet-12")
#regi([12.3], [Tetlock vizsgálatában 284 szakértő átlaga alig volt jobb a véletlennél.], ide: "tet-12")
#regi([12.4], [A rendszeres pontozás és visszajelzés javítja a becsléseket.], ide: "tet-12")
#regi([13.1], [Az 1951-⁠es becslés szerzői ugyanazt a kifejezést 20 és 80 százalék közti értékekkel azonosították.], ide: "tet-13")
#regi([13.2], [A mai amerikai szabvány hét fokozatot és hozzájuk rendelt százalékokat használ.], ide: "tet-13")
#regi([13.3], [A valószínűség és a bizonyosság két külön dolog.], ide: "tet-13")
#regi([14.1], [A cottingleyi tündérképek kivágott kartonfigurákat mutatnak, a készítőik 1983-⁠ban elismerték.], ide: "tet-14")
#regi([14.2], [A Grant tábornokot ábrázoló kép három felvétel montázsa.], ide: "tet-14")
#regi([14.3], [A képi lenyomat a kicsinyítést és világosítást tűri, a tükrözést nem.], ide: "tet-14")
#regi([14.4], [Az Exif-adat könnyen átírható.], ide: "tet-14")
#regi([15.1], [A látóhatár alakjából és nyilvános magassági adatokból a felvétel helye megbecsülhető; a könyv példáján az eltérés a hegy csúcsától 350 méter volt.], ide: "tet-15")
#regi([15.2], [Az Europol programjában 2026 szeptemberéig harmincöt áldozatot azonosítottak a nyilvánosság segítségével.], ide: "tet-15")
#regi([16.1], [Ismert helyen az árnyék iránya és hossza megadja a Nap állását, de ugyanaz az állás naponta és évente is ismétlődik.], ide: "tet-16")
#regi([16.2], [Adams képét 1941. november 1-⁠jére teszi a javított számítás.], ide: "tet-16")
#regi([16.3], [Fenton két képe közül az üres út a korábbi, ezt az elmozdult kövek mutatják.], ide: "tet-16")
#regi([17.1], [A Corona-program képeit 1995-⁠ben nyilvánossá tették.], ide: "tet-17")
#regi([17.2], [A Landsat 2008, a Sentinel 2014 óta ingyenes.], ide: "tet-17")
#regi([17.3], [Tízméteres képponton jármű nem azonosítható.], ide: "tet-17")
#regi([17.4], [A radar felhőn át és éjjel is lát.], ide: "tet-17")
#regi([18.1], [A háromszáz bruttó tonna fölötti, nemzetközi úton járó hajóknak kötelező az AIS.], ide: "tet-18")
#regi([18.2], [A jel kikapcsolható és hamisítható, mindkettőre van tudományosan leírt eset.], ide: "tet-18")
#regi([18.3], [Az IMO-szám a hajótesthez tartozik.], ide: "tet-18")
#regi([18.4], [Az ADS-B jele titkosítatlan.], ide: "tet-18")
#regi([19.1], [A panamai iratokból 214 488 cég adatait tették kereshetővé.], ide: "tet-19")
#regi([19.2], [A tulajdonosi láncon a részesedések szorzódnak, a párhuzamos utak összeadódnak.], ide: "tet-19")
#regi([19.3], [Több nagyságrendet átfogó adatokban az első jegyek gyakorisága közel áll a Benford-törvényhez.], ide: "tet-19")
#regi([20.1], [A wikipedia.org nevet 2001. január 13-⁠án jegyezték be. 2025. január 28. óta a nemzetközi végződések hiteles nyilvántartása az RDAP.], ide: "tet-20")
#regi([20.2], [A nyilvánosan megbízható tanúsítványok nyilvános naplóba kerülnek.], ide: "tet-20")
#regi([20.3], [A közös hálózati cím önmagában nem bizonyít kapcsolatot.], ide: "tet-20")
#regi([21.1], [Négy tér-idő pont egy másfél milliós adatbázisban az emberek 95 százalékát egyértelműen azonosította.], ide: "tet-21")
#regi([21.2], [A Twitteren a hamis hírek gyorsabban terjedtek az igazaknál, és ezt nem a robotok okozták.], ide: "tet-21")
#regi([21.3], [A hálózatban a legtöbb kapcsolat nem azonos a legnagyobb jelentőséggel.], ide: "tet-21")
#regi([22.1], [Egy 2022-⁠es vizsgálatban az emberek a gépi arcokat nem tudták megkülönböztetni a valódiaktól.], ide: "tet-22")
#regi([22.2], [A felismerő programok hibás tanácsa az embert is megtéveszti.], ide: "tet-22")
#regi([22.3], [A 2023-⁠as Pentagon-kép hamis volt, a helyi tűzoltóság cáfolta.], ide: "tet-22")
#regi([22.4], [Egy New York-i bíróság 2023-⁠ban kitalált ítéletekre hivatkozó ügyvédeket bírságolt meg.], ide: "tet-22")
#regi([23.1], [Az MH17-⁠et Buk rakéta lőtte le, az indítás helye egy szakadár ellenőrzés alatt álló mező volt.], ide: "tet-23")
#regi([23.2], [Az indító az orosz 53. légvédelmi rakétadandáré.], ide: "tet-23")
#regi([23.3], [A hágai bíróság 2022-⁠ben három embert távollétében elítélt.], ide: "tet-23")
#regi([23.4], [Az orosz csatornán bemutatott „műholdkép” hamisítvány volt.], ide: "tet-23")
#regi([24.1], [A felvétel a kameruni Zelevet közelében készült, a vizsgálat szerint 2015. március 20. és április 5. között.], ide: "tet-24")
#regi([24.2], [A kameruni kormány 2018 júliusában álhírnek nevezte, augusztusban hét katona őrizetbe vételét jelentette be. 2020-⁠ban öt katonát elítéltek, kettőt fölmentettek.], ide: "tet-24")
#regi([25.1], [A bejrúti robbanást a 12-⁠es raktárban tárolt ammónium-nitrát okozta.], ide: "tet-25")
#regi([25.2], [A Sheffieldi Egyetem kutatói videókból 0,5 kilotonna TNT-nek megfelelő értéket számoltak, 1,12-⁠es felső határral.], ide: "tet-25")
#regi([25.3], [A rakomány a Rhosus hajóról származott, és 2014 óta állt a raktárban.], ide: "tet-25")
#regi([26.1], [A Baidu nyilvános térképén hat ismert tábor közül ötnél üres csempe volt.], ide: "tet-26")
#regi([26.2], [A szerzők az ötmillió takart helyből ötvenezret vizsgáltak meg, és 268, 2017 után épült épületegyüttest írtak le.], ide: "tet-26")
#regi([26.3], [A munka 2021-⁠ben Pulitzer-díjat kapott.], ide: "tet-26")
#regi([27.1], [2022\. február 24-⁠én hajnalban a nyilvános forgalmi térkép torlódást mutatott Belgorod mellett, ott, ahol egy korábbi radarképen katonai járművek álltak.], ide: "tet-27")
#regi([27.2], [A Bucsában áprilisban talált testek egy részét már a március 11-⁠i és 19-⁠i műholdkép is mutatja, amikor a város orosz ellenőrzés alatt volt.], ide: "tet-27")
#regi([28.1], [John Snow a halottak nyilvános jegyzékéből és a kivételekből következtetett a Broad Street-i kútra.], ide: "tet-28")
#regi([28.2], [A SARS korai jele 2003. február 10-⁠én egy nyilvános levelezőlistán jelent meg.], ide: "tet-28")
#regi([28.3], [A kanadai riasztórendszer 2019 májusától 2020 augusztusáig nem adott ki riasztást.], ide: "tet-28")
#regi([28.4], [Haiti fővárosának használható térképét 2010-⁠ben önkéntesek rajzolták meg.], ide: "tet-28")
#regi([29.1], [Magyarországon a cégek alapadatai és éves beszámolói ingyen megnézhetők.], ide: "tet-29")
#regi([32.1], [A Loch Ness-i „sebész fényképe” a készítők egyikének vallomása szerint játék-tengeralattjáróra szerelt modell.], ide: "tet-32")
#regi([32.2], [A BBC 1944 nyarán felvételről adta a Big Ben harangszavát, a szárnyas bombák miatt.], ide: "tet-32")
#regi([32.3], [Egy 1973-⁠as kísérletben a több adat a fogadók magabiztosságát növelte, a pontosságukat nem.], ide: "tet-32")
#regi([32.4], [Az egyik legismertebb eszközlista 2018-⁠as webhelyeinek 44 százaléka 2026-⁠ra lekerült a listáról.], ide: "tet-32")
#regi([33.1], [A Kék golyó az Apollo–17 fedélzetén készült 1972. december 7-⁠én, a hivatalos szerzője a teljes legénység.], ide: "tet-33")
#regi([33.2], [A Twitter adataira épülő tanulmányok száma a 2023-⁠as áremelés után 13 százalékkal csökkent.], ide: "tet-33")
#regi([33.3], [Az unióban 2025 októbere óta jogszabály ad utat a hitelesített kutatóknak a legnagyobb oldalak adataihoz.], ide: "tet-33")
#block(above: 7mm, below: 3mm, sticky: true, fill: okker, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Valószínű])
#regi([1.4], [A munka nagyobbik része nem a gyűjtés, hanem az ellenőrzés.], ide: "tet-1")
#regi([2.4], [A gyászjelentések olvasása a második világháborúban több hadseregnél is bevett módszer volt.], ide: "tet-2")
#regi([3.4], [Rush és Todd nyílt jelekből helyesen következtetett a szovjet rendszer változásaira.], ide: "tet-3")
#regi([4.4], [A fordulatot nem egyetlen eszköz, hanem az olcsó kép, tárolás, keresés és együttműködés találkozása hozta.], ide: "tet-4")
#regi([5.5], [A nyilvános oldalak gépi letöltése önmagában többnyire nem bűncselekmény, de szerződésszegés lehet.], ide: "tet-5")
#regi([6.4], [A legtöbb közérdekű kérdéshez nem kell magánember neve.], ide: "tet-6")
#regi([7.3], [A legtöbb nagy kérdés három-öt, külön forrásból eldönthető részre bontható.], ide: "tet-7")
#regi([8.4], [A legtöbb kutató a saját bejelentkezett fiókjával vagy egy feltöltött fájllal árulja el magát.], ide: "tet-8")
#regi([9.4], [Vitatott tartalom gyorsabban tűnik el az átlagosnál.], ide: "tet-9")
#regi([10.5], [A tényellenőrök módszere, az oldalra olvasás, gyorsabb és pontosabb, mint az oldal belső jegyeinek vizsgálata.], ide: "tet-10")
#regi([11.4], [A helyi nyelvű keresés több független forrást ad, mint ugyanaz a kérdés magyarul vagy angolul.], ide: "tet-11")
#regi([12.5], [A versengő magyarázatok táblázata átláthatóbbá teszi a gondolatmenetet, a pontosságát nem bizonyosan növeli.], ide: "tet-12")
#regi([13.4], [A számszerű becslések pontozása idővel javítja a szerzőt.], ide: "tet-13")
#regi([14.5], [A félrevezető képek többsége valódi felvétel hamis felirattal.], ide: "tet-14")
#regi([15.3], [Három jól mérhető tereptárgyból a nézőpont egyértelműen számolható, ha nem esnek egy körre a nézővel.], ide: "tet-15")
#regi([16.4], [Monet képe 1872. november 13-⁠án reggel fél nyolc körüli látványt ábrázol.], ide: "tet-16")
#regi([17.5], [A nyilvános műholdképek többet változtattak a nyílt forrású munkán, mint bármelyik egyes program.], ide: "tet-17")
#regi([18.5], [A hamis hadihajó-nyomok mögött szándékos megtévesztés állt.], ide: "tet-18")
#regi([19.4], [A változások dátuma többet árul el egy cégről, mint egyetlen évi beszámoló.], ide: "tet-19")
#regi([20.4], [A közös mérőkód ugyanarra az üzemeltetőre vagy ügynökségre utal.], ide: "tet-20")
#regi([21.4], [Az aktivitás napi ritmusából az időzóna többnyire megbecsülhető.], ide: "tet-21")
#regi([22.5], [A hely, az idő és az első közlés vizsgálata tartósabb módszer, mint a képi hibák keresése.], ide: "tet-22")
#regi([23.5], [A nyilvános fényképek és videók gyors mentése nélkül a jármű útja nem lett volna ilyen pontosan leírható.], ide: "tet-23")
#regi([24.3], [A nemzetközi nyilvánosság nélkül nem lett volna eljárás.], ide: "tet-24")
#regi([25.4], [Az első, 1,0–1,5 kilotonnás becslést az elveszett képkockák vitték túl magasra.], ide: "tet-25")
#regi([26.4], [A leírt épületegyüttesek többsége fogva tartásra szolgált, amikor a cikk megjelent.], ide: "tet-26")
#regi([27.3], [A torlódást útzárnál rekedt civilek telefonjai okozták.], ide: "tet-27")
#regi([28.5], [A nyilvános jelek gyorsabban mutatják a járványt, mint a hivatalos jelentés.], ide: "tet-28")
#regi([29.2], [A hazai nyilvántartások többsége külön-külön jó, de egymással nincs összekötve, ezért a munka java a kézi összevetés.], ide: "tet-29")
#regi([32.5], [A szakma legendái sokáig élnek, mert van egy igaz felük.], ide: "tet-32")
#regi([33.4], [A nyílt forrású munka pontosságát eddig senki nem mérte meg rendszeresen.], ide: "tet-33")
#block(above: 7mm, below: 3mm, sticky: true, fill: cinober, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[Nyitott])
#regi([1.5], [Hová tartozik a kiszivárgott adat, ha már mindenki látja?], ide: "tet-1")
#regi([1.6], [Nyílt marad-⁠e a nyílt forrás, ha csak nagyon sok pénzért vehető meg?], ide: "tet-1")
#regi([2.5], [Mennyit ért volna Moltke a sajtóhírekkel lovasság nélkül?], ide: "tet-2")
#regi([2.6], [Hogyan kerültek a fedőnevek a rejtvénybe?], ide: "tet-2")
#regi([3.5], [A hírszerzés hány százaléka származik valóban nyílt forrásból?], ide: "tet-3")
#regi([3.6], [Meg lehet-⁠e ezt egyáltalán mérni?], ide: "tet-3")
#regi([4.5], [Megmarad-⁠e a nyitottság, ha a közösségi oldalak és a képszolgáltatók sorra bezárják vagy megdrágítják a hozzáférést?], ide: "tet-4")
#regi([5.6], [Hol húzódik a jogos érdek határa egy önkéntes vizsgálónál?], ide: "tet-5")
#regi([5.7], [Hogyan ítélik meg az új tilalmakat a bíróságok?], ide: "tet-5")
#regi([6.5], [Mikor erősebb a közérdek a magánéletnél, és ki döntheti el?], ide: "tet-6")
#regi([6.6], [Meddig maradhat fönn egy téves megnevezés, ha a cáfolatot kevesebben olvassák?], ide: "tet-6")
#regi([7.4], [Mennyit ér a megbízó kérdése, ha már tudja, milyen választ szeretne hallani?], ide: "tet-7")
#regi([8.5], [Mennyi nyom marad a keresőcégeknél, és meddig őrzik?], ide: "tet-8")
#regi([9.5], [Mit fogad el egy bíróság tíz év múlva a mai mentésekből?], ide: "tet-9")
#regi([9.6], [Ki őrzi az archívumot, ha az alapítvány megszűnik?], ide: "tet-9")
#regi([10.6], [Hogyan mérjük egy névtelen forrás múltját?], ide: "tet-10")
#regi([10.7], [Mennyit ér két független forrás, ha mindkettőnek ugyanaz az érdeke?], ide: "tet-10")
#regi([11.5], [Mi lesz a kereséssel, ha a keresők kész válaszokat adnak, és az oldalakat már senki nem nyitja meg?], ide: "tet-11")
#regi([12.6], [Mennyit ér egy módszer, amelyet mindenki tanít, de alig mért valaki?], ide: "tet-12")
#regi([13.5], [Hogyan értik a magyar olvasók a „valószínű” szót? Erre nem találtam mérést.], ide: "tet-13")
#regi([14.6], [Meg lehet-⁠e tartani a kép bizonyító erejét, ha az eredeti fájl nem kérhető el?], ide: "tet-14")
#regi([15.4], [Mekkora a tévedés, ha a kép vágott, és nem tudjuk, milyen lencsével készült?], ide: "tet-15")
#regi([16.5], [Miért kerültek a golyók az útra: a hatás kedvéért, vagy volt más oka is?], ide: "tet-16")
#regi([17.6], [Hol a határ a megfigyelés és a leleplezés között, amikor bárki napi képet kap bármelyik udvarról?], ide: "tet-17")
#regi([18.6], [Ki készítette a hamis nyomokat, és mi volt vele a célja?], ide: "tet-18")
#regi([19.5], [Hogyan lehet a visszaélést és a magánélet védelmét egyszerre szolgálni a tulajdonosi adatoknál?], ide: "tet-19")
#regi([20.5], [Mennyi marad a nyilvántartásokból, ha az adatvédelem tovább szigorodik?], ide: "tet-20")
#regi([21.5], [Hol kezdődik a megfigyelés, ha a nézőnek nincs hatalma, csak ideje?], ide: "tet-21")
#regi([22.6], [Hogyan bizonyítja valaki öt év múlva, hogy egy róla készült kép #emph[nem] valódi?], ide: "tet-22")
#regi([23.6], [Ki adta a parancsot az indításra, és mit hittek, mire lőnek?], ide: "tet-23")
#regi([24.4], [Ki adott parancsot, és hány hasonló eset maradt felvétel nélkül?], ide: "tet-24")
#regi([25.5], [Mi gyújtotta meg a raktárt, és kik felelősek azért, hogy hat évig ott maradt?], ide: "tet-25")
#regi([26.5], [Hány embert zártak be összesen? Nyilvános, ellenőrizhető adat erről nincs.], ide: "tet-26")
#regi([27.4], [Hogyan védhető meg a nyílt forrás a háborúban attól, hogy mindkét fél célzásra használja?], ide: "tet-27")
#regi([28.6], [Megelőzhető lett volna-⁠e valami 2020 elején, ha a kanadai rendszer működik?], ide: "tet-28")
#regi([29.3], [Mely nyilvántartások maradnak nyitva? Néhányat a kézirat zárásakor innen nem lehetett megnyitni, és nem tudom, hogy átmeneti hiba vagy szándék volt-⁠e.], ide: "tet-29")
#regi([32.6], [Van-⁠e kapcsolat a pizzaforgalom és a háborúk között?], ide: "tet-32")
#regi([32.7], [Ki fogja megszámolni az eseménytelen estéket?], ide: "tet-32")
#regi([33.5], [Ki nyomta meg a gombot?], ide: "tet-33")
#regi([33.6], [Mennyit téved a nyílt forrású munka?], ide: "tet-33")
#regi([33.7], [Mi lesz a szabályokból, ha a kép már nem tanú?], ide: "tet-33")
#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "J", ide: "fug-J")
#regi([1], [1995\. évi CXXV. törvény a nemzetbiztonsági szolgálatokról.], cimke: "f1")
#regi([2], [1999\. évi LXXVI. törvény a szerzői jogról.], cimke: "f2")
#regi([3], [2011\. évi CXII. törvény az információs önrendelkezési jogról és az információszabadságról.], cimke: "f3")
#regi([4], [2012\. évi C. törvény a Büntető Törvénykönyvről.], cimke: "f4")
#regi([5], [2013\. évi V. törvény a Polgári Törvénykönyvről.], cimke: "f5")
#regi([6], [Adams, C. és mtsai: #emph[Internet X.509 Public Key Infrastructure Time-Stamp Protocol (TSP).] RFC 3161, 2001.], cimke: "f6")
#regi([7], [American Civil Liberties Union: #emph[Williams v. City of Detroit.] Ügyleírás, 2024. #link("https://www.aclu.org/cases/williams-v-city-of-detroit-face-recognition-false-arrest")[https:\/​\/​www.aclu.org\/​cases\/​williams-v-city-of-detroit-face-recognition-false-arrest]], cimke: "f7")
#regi([8], [Az Európai Parlament és a Tanács (EU) 2016\/679 rendelete (általános adatvédelmi rendelet).], cimke: "f8")
#regi([9], [Az Európai Parlament és a Tanács (EU) 2024\/1689 rendelete (a mesterséges intelligenciáról szóló jogszabály).], cimke: "f9")
#regi([10], [Az Európai Unió Bírósága: WM és Sovim SA kontra Luxembourg Business Registers, C-37\/20. és C-601\/20. sz. egyesített ügyek, 2022. november 22.], cimke: "f10")
#regi([11], [BBC Africa Eye: #emph[Anatomy of a Killing.] 2018. szeptember 24.], cimke: "f11")
#regi([12], [BBC Monitoring: #emph[About us]; a szolgálat története 1939-⁠től. #link("https://monitoring.bbc.co.uk")[https:\/​\/​monitoring.bbc.co.uk]], cimke: "f12")
#regi([13], [Bellingcat: #emph[Origin of the Separatists’ Buk.] 2014. november 8.], cimke: "f13")
#regi([14], [Benford, F.: The Law of Anomalous Numbers. #emph[Proceedings of the American Philosophical Society], 78 (1938) 4, 551–572.], cimke: "f14")
#regi([15], [Berger, E.: The Mystery Behind Who Took the Blue Marble Photo. #emph[Outside], 2017. december 6.], cimke: "f15")
#regi([16], [Bergman, B.: #emph[Analysis Reveals False Vessel Tracks.] Global Fishing Watch – SkyTruth, 2021. július.], cimke: "f16")
#regi([17], [Brier, G. W.: Verification of Forecasts Expressed in Terms of Probability. #emph[Monthly Weather Review], 78 (1950) 1, 1–3.], cimke: "f17")
#regi([18], [Browne, M. – Botti, D. – Willis, H.: Satellite images show bodies lay in Bucha for weeks, despite Russian claims. #emph[The New York Times], 2022. április 4.], cimke: "f18")
#regi([19], [Cartmill, C.: Deadline. #emph[Astounding Science Fiction], 1944. március.], cimke: "f19")
#regi([20], [Coalition for Content Provenance and Authenticity: #emph[C2PA Technical Specification.] #link("https://c2pa.org")[https:\/​\/​c2pa.org]], cimke: "f20")
#regi([21], [Commission on the Roles and Capabilities of the United States Intelligence Community: #emph[Preparing for the 21st Century. An Appraisal of U.S. Intelligence.] Washington, 1996.], cimke: "f21")
#regi([22], [Conan Doyle, A.: Fairies Photographed. #emph[The Strand Magazine], 1920. december.], cimke: "f22")
#regi([23], [Conan Doyle, A.: The Adventure of Silver Blaze. #emph[The Strand Magazine], 1892. december.], cimke: "f23")
#regi([24], [Csizner Z.: Az OSINT határai. #emph[Nemzetbiztonsági Szemle], 7 (2019) 2, 19–31. #link("https://doi.org/10.32561/nsz.2019.2.2")[doi~10\.32561\/​nsz.2019.2.2]], cimke: "f24")
#regi([25], [de Montjoye, Y.-A. és mtsai: Unique in the Crowd: The privacy bounds of human mobility. #emph[Scientific Reports], 3 (2013) 1376. #link("https://doi.org/10.1038/srep01376")[doi~10\.1038\/​srep01376]], cimke: "f25")
#regi([26], [Dhami, M. K. – Belton, I. K. – Mandel, D. R.: The “analysis of competing hypotheses” in intelligence analysis. #emph[Applied Cognitive Psychology], 33 (2019) 6, 1080–1090. #link("https://doi.org/10.1002/acp.3550")[doi~10\.1002\/​acp.3550]], cimke: "f26")
#regi([27], [di Cicco, D.: Dating Ansel Adams’ #emph[Moonrise.] #emph[Sky & Telescope], 1991. november.], cimke: "f27")
#regi([28], [Dobák I.: OSINT – Gondolatok a kérdéskörhöz. #emph[Nemzetbiztonsági Szemle], 7 (2019) 2, 83–93. #link("https://doi.org/10.32561/nsz.2019.2.7")[doi~10\.32561\/​nsz.2019.2.7]], cimke: "f28")
#regi([29], [Donovan, W. J.: rádióbeszéd a hírszerzésről, 1946. augusztus 29. CIA Reading Room.], cimke: "f29")
#regi([30], [Dutch Safety Board: #emph[Crash of Malaysia Airlines flight MH17. Hrabove, Ukraine, 17 July 2014.] Hága, 2015. október 13.], cimke: "f30")
#regi([31], [Economics and Statistics Office: #emph[The Cayman Islands’ Compendium of Statistics 2024.] George Town, 2025. 1.03. és 12.08. táblázat.], cimke: "f31")
#regi([32], [ElBaradei, M.: #emph[The Status of Nuclear Inspections in Iraq: An Update.] Nemzetközi Atomenergia-ügynökség, 2003. március 7.], cimke: "f32")
#regi([33], [Emberi Jogok Európai Bírósága (nagykamara): Ukrajna és Hollandia kontra Oroszország, 2025. július 9.], cimke: "f33")
#regi([34], [European Centre for Algorithmic Transparency: #emph[FAQs: DSA data access for researchers.] 2025. július 3., frissítve: 2025. október 29.], cimke: "f34")
#regi([35], [European Space Agency – Copernicus: #emph[Sentinel-1] és #emph[Sentinel-2], küldetésleírás. #link("https://sentiwiki.copernicus.eu")[https:\/​\/​sentiwiki.copernicus.eu]], cimke: "f35")
#regi([36], [Europol: #emph[Stop Child Abuse – Trace an Object.] Közlemény, 2026. szeptember 18.], cimke: "f36")
#regi([37], [#emph[Executive Order 12951. Release of Imagery Acquired by Space-Based National Intelligence Reconnaissance Systems.] 1995. február 22.], cimke: "f37")
#regi([38], [Farid, H.: #emph[Photo Forensics.] Cambridge (Mass.), The MIT Press, 2016. #link("https://doi.org/10.7551/mitpress/10451.001.0001")[doi~10\.7551\/​mitpress\/​10451.001.0001]], cimke: "f38")
#regi([39], [Farr, T. G. és mtsai: The Shuttle Radar Topography Mission. #emph[Reviews of Geophysics], 45 (2007) 2. #link("https://doi.org/10.1029/2005rg000183")[doi~10\.1029\/​2005rg000183]], cimke: "f39")
#regi([40], [Fiorella, G. – Leroy, A.: #emph[Reconstruyendo las últimas horas de Óscar Pérez.] Bellingcat, a Forensic Architecture közreműködésével, 2018. május 13.], cimke: "f40")
#regi([41], [FIRST: #emph[Traffic Light Protocol (TLP). Standards Definitions and Usage Guidance.] Version 2.0, 2022. augusztus.], cimke: "f41")
#regi([42], [Fortepan: #emph[Rólunk.] #link("https://fortepan.hu/hu/about-us")[https:\/​\/​fortepan.hu\/​hu\/​about-us]], cimke: "f42")
#regi([43], [Freeman, L. C.: A Set of Measures of Centrality Based on Betweenness. #emph[Sociometry], 40 (1977) 1, 35–41. #link("https://doi.org/10.2307/3033543")[doi~10\.2307\/​3033543]], cimke: "f43")
#regi([44], [Gigerenzer, G. és mtsai: Helping Doctors and Patients Make Sense of Health Statistics. #emph[Psychological Science in the Public Interest], 8 (2007) 2, 53–96. #link("https://doi.org/10.1111/j.1539-6053.2008.00033.x")[doi~10\.1111\/​j.1539-6053.2008.00033.x]], cimke: "f44")
#regi([45], [Global Investigative Journalism Network: #emph[How They Did It: A Private Yacht, a Luxury Jet, and Hungary’s Governing Elite.] 2018.], cimke: "f45")
#regi([46], [Global Investigative Journalism Network: #emph[Interrogating China’s “Google Maps” to Investigate the Xinjiang Detention Centers.] 2020.], cimke: "f46")
#regi([47], [Global Public Health Intelligence Network (GPHIN) Independent Review Panel: #emph[Final Report.] Ottawa, 2021.], cimke: "f47")
#regi([48], [Granovetter, M. S.: The Strength of Weak Ties. #emph[American Journal of Sociology], 78 (1973) 6, 1360–1380. #link("https://doi.org/10.1086/225469")[doi~10\.1086\/​225469]], cimke: "f48")
#regi([49], [Groh, M. és mtsai: Deepfake detection by human crowds, machines, and machine-informed crowds. #emph[Proceedings of the National Academy of Sciences], 119 (2022) 1. #link("https://doi.org/10.1073/pnas.2110013119")[doi~10\.1073\/​pnas.2110013119]], cimke: "f49")
#regi([50], [Hajabácsné Dobos D.: Fekete rádiózás a Közel-Keleten 1941–1942 között. #emph[Nemzetbiztonsági Szemle], 6 (2018) 2.], cimke: "f50")
#regi([51], [Heuer, R. J.: #emph[Psychology of Intelligence Analysis.] Washington, CIA, Center for the Study of Intelligence, 1999.], cimke: "f51")
#regi([52], [Higgins, E.: #emph[We Are Bellingcat. An Intelligence Agency for the People.] London, Bloomsbury, 2021.], cimke: "f52")
#regi([53], [#emph[hiQ Labs, Inc. v. LinkedIn Corp.], 31 F.4th 1180 (9th Cir. 2022).], cimke: "f53")
#regi([54], [Holloway, D.: #emph[Stalin and the Bomb. The Soviet Union and Atomic Energy, 1939–1956.] New Haven, Yale University Press, 1994.], cimke: "f54")
#regi([55], [Holman, B.: #emph[A tall tale of Big Ben.] Airminded, 2019. január 16. #link("https://airminded.org/2019/01/16/a-tall-tale-of-big-ben/")[https:\/​\/​airminded.org\/​2019\/​01\/​16\/​a-tall-tale-of-big-ben\/]], cimke: "f55")
#regi([56], [Homan, Z. – Millar, R. – Tjeransen, J.: #emph[Pentagon Pizza Tracker Part I: The Problem of Pattern-Seeking.] EVIDENCE network, 2026. január 15.], cimke: "f56")
#regi([57], [Hooper, G.: #emph[The Campaign of Sedan.] London, George Bell and Sons, 1887. Project Gutenberg, 54823. sz.], cimke: "f57")
#regi([58], [Hulnick, A. S.: The Downside of Open Source Intelligence. #emph[International Journal of Intelligence and CounterIntelligence], 15 (2002) 4, 565–579. #link("https://doi.org/10.1080/08850600290101767")[doi~10\.1080\/​08850600290101767]], cimke: "f58")
#regi([59], [Human Rights Watch: #emph[Cameroon: Soldiers Get 10 Years for Murder of Civilians.] 2020. szeptember 23.], cimke: "f59")
#regi([60], [ICANN: #emph[Launching RDAP; Sunsetting WHOIS.] 2025. január 27.], cimke: "f60")
#regi([61], [International Consortium of Investigative Journalists: #emph[The Panama Papers]; #emph[Offshore Leaks Database.] #link("https://offshoreleaks.icij.org")[https:\/​\/​offshoreleaks.icij.org]], cimke: "f61")
#regi([62], [International Maritime Organization: #emph[SOLAS], V. fejezet, 19. szabály (az automatikus azonosító rendszerről).], cimke: "f62")
#regi([63], [Jacob, B.: #emph[Das neue deutsche Heer und seine Führer. Mit einer Rangliste des deutschen Heeres und Dienstaltersliste (nach dem Stande von Mitte August 1936).] Párizs, 1936.], cimke: "f63")
#regi([64], [Joint Investigation Team: #emph[Update in criminal investigation MH17 disaster.] 2016. szeptember 28. és 2018. május 24.], cimke: "f64")
#regi([65], [Kahneman, D. – Tversky, A.: On the psychology of prediction. #emph[Psychological Review], 80 (1973) 4, 237–251. #link("https://doi.org/10.1037/h0034747")[doi~10\.1037\/​h0034747]], cimke: "f65")
#regi([66], [Kee, E. – O’Brien, J. F. – Farid, H.: Exposing photo manipulation with inconsistent shadows. #emph[ACM Transactions on Graphics], 32 (2013) 3, 1–12. #link("https://doi.org/10.1145/2487228.2487236")[doi~10\.1145\/​2487228.2487236]], cimke: "f66")
#regi([67], [Kent, S.: Words of Estimative Probability. #emph[Studies in Intelligence], 8 (1964) 4, 49–65.], cimke: "f67")
#regi([68], [Kerr, D.: #emph[Meta shutters tool used to fight disinformation, despite outcry.] NPR, 2024. augusztus 14.], cimke: "f68")
#regi([69], [King, D.: #emph[The Commissar Vanishes. The Falsification of Photographs and Art in Stalin’s Russia.] New York, Metropolitan Books, 1997.], cimke: "f69")
#regi([70], [Klein, M. és mtsai: Scholarly Context Not Found: One in Five Articles Suffers from Reference Rot. #emph[PLOS ONE], 9 (2014) 12, e115253. #link("https://doi.org/10.1371/journal.pone.0115253")[doi~10\.1371\/​journal.pone.0115253]], cimke: "f70")
#regi([71], [Laurie, B. – Langley, A. – Kasper, E.: #emph[Certificate Transparency.] RFC 6962, 2013.], cimke: "f71")
#regi([72], [Library of Congress, Prints and Photographs Division: #emph[Solving a Civil War Photograph Mystery.]], cimke: "f72")
#regi([73], [Lyons, S.: #emph[Birth of a Legend.] NOVA Online, The Beast of Loch Ness. Boston, WGBH, 2000. #link("https://www.pbs.org/wgbh/nova/lochness/legend3.html")[https:\/​\/​www.pbs.org\/​wgbh\/​nova\/​lochness\/​legend3.html]], cimke: "f73")
#regi([74], [Madoff, L. C.: ProMED-mail: An Early Warning System for Emerging Diseases. #emph[Clinical Infectious Diseases], 39 (2004) 2, 227–232. #link("https://doi.org/10.1086/422003")[doi~10\.1086\/​422003]], cimke: "f74")
#regi([75], [Mandel, D. R. – Barnes, A.: Accuracy of forecasts in strategic intelligence. #emph[Proceedings of the National Academy of Sciences], 111 (2014) 30, 10984–10989. #link("https://doi.org/10.1073/pnas.1406138111")[doi~10\.1073\/​pnas.1406138111]], cimke: "f75")
#regi([76], [#emph[Mata v. Avianca, Inc.], 22-⁠cv-1461 (PKC), United States District Court, Southern District of New York, 2023. június 22.], cimke: "f76")
#regi([77], [Medina, M.: #emph[Inteligencia de fuente abierta.] Quick Guide 17. Basel Institute on Governance, 2020; spanyolul 2021.], cimke: "f77")
#regi([78], [Meeus, J.: #emph[Astronomical Algorithms.] 2. kiadás. Richmond, Willmann-Bell, 1998.], cimke: "f78")
#regi([79], [Mellers, B. és mtsai: Psychological Strategies for Winning a Geopolitical Forecasting Tournament. #emph[Psychological Science], 25 (2014) 5, 1106–1115. #link("https://doi.org/10.1177/0956797614524255")[doi~10\.1177\/​0956797614524255]], cimke: "f79")
#regi([80], [Menon, S. és mtsai: PULSE: Self-Supervised Photo Upsampling via Latent Space Exploration of Generative Models. #emph[2020 IEEE\/CVF Conference on Computer Vision and Pattern Recognition], 2434–2442. #link("https://doi.org/10.1109/cvpr42600.2020.00251")[doi~10\.1109\/​cvpr42600.2020.00251]], cimke: "f80")
#regi([81], [Mercado, S. C.: FBIS Against the Axis, 1941–1945. #emph[Studies in Intelligence], 2001. 11. sz.], cimke: "f81")
#regi([82], [Middlebury Institute of International Studies: #emph[Google Maps, Tracking the Invasion of Ukraine.] 2022. február.], cimke: "f82")
#regi([83], [Morris, E.: #emph[Believing Is Seeing. Observations on the Mysteries of Photography.] New York, Penguin Press, 2011.], cimke: "f83")
#regi([84], [Munro, R.: Crowdsourcing and the crisis-affected community. #emph[Information Retrieval], 16 (2013) 2, 210–266. #link("https://doi.org/10.1007/s10791-012-9203-2")[doi~10\.1007\/​s10791-012-9203-2]], cimke: "f84")
#regi([85], [Murtfeldt, R. és mtsai: #emph[RIP Twitter API: A eulogy to its vast research contributions.] arXiv:2404.07340, 2024, 2025. októberi változat.], cimke: "f85")
#regi([86], [NASA: #emph[Blue Marble – Image of the Earth from Apollo 17.] AS17-148-22727, 1972. december 7. #link("https://www.nasa.gov/image-article/blue-marble-image-of-earth-from-apollo-17/")[https:\/​\/​www.nasa.gov\/​image-article\/​blue-marble-image-of-earth-from-apollo-17\/]], cimke: "f86")
#regi([87], [#emph[National Defense Authorization Act for Fiscal Year 2006.] Public Law 109-163, 931. §, 2006. január 6.], cimke: "f87")
#regi([88], [National Institute of Standards and Technology: #emph[Secure Hash Standard (SHS).] FIPS PUB 180-4, 2015.], cimke: "f88")
#regi([89], [NATO: #emph[Open Source Intelligence Handbook.] Version 1.2, 2001. november.], cimke: "f89")
#regi([90], [Nemzetközi Büntetőbíróság: #emph[The Prosecutor v. Mahmoud Mustafa Busayf Al-Werfalli.] Elfogatóparancs, ICC-01\/11-01\/17-2, 2017. augusztus 15.], cimke: "f90")
#regi([91], [Newcomb, S.: Note on the Frequency of Use of the Different Digits in Natural Numbers. #emph[American Journal of Mathematics], 4 (1881) 39–40. #link("https://doi.org/10.2307/2369148")[doi~10\.2307\/​2369148]], cimke: "f91")
#regi([92], [Nickerson, R. S.: Confirmation Bias: A Ubiquitous Phenomenon in Many Guises. #emph[Review of General Psychology], 2 (1998) 2, 175–220. #link("https://doi.org/10.1037/1089-2680.2.2.175")[doi~10\.1037\/​1089-2680.2.2.175]], cimke: "f92")
#regi([93], [Nightingale, S. J. – Farid, H.: AI-synthesized faces are indistinguishable from real faces and more trustworthy. #emph[Proceedings of the National Academy of Sciences], 119 (2022) 8. #link("https://doi.org/10.1073/pnas.2120481119")[doi~10\.1073\/​pnas.2120481119]], cimke: "f93")
#regi([94], [Nordine, J.: #emph[OSINT Framework], a lista 2018. november 15-⁠i és 2026. októberi változata. #link("https://github.com/lockfale/OSINT-Framework")[https:\/​\/​github.com\/​lockfale\/​OSINT-Framework]], cimke: "f94")
#regi([95], [Nyeste P. – Szendrei F.: Nyílt forrású információszerzés a bűnüldözésben. #emph[Nemzetbiztonsági Szemle], 7 (2019) 2, 50–67. #link("https://doi.org/10.32561/nsz.2019.2.5")[doi~10\.32561\/​nsz.2019.2.5]], cimke: "f95")
#regi([96], [Office of the Director of National Intelligence – Central Intelligence Agency: #emph[The IC OSINT Strategy 2024–2026. The INT of First Resort.] 2024.], cimke: "f96")
#regi([97], [Office of the Director of National Intelligence: #emph[Intelligence Community Directive 203. Analytic Standards.] 2015. január 2.], cimke: "f97")
#regi([98], [OHCHR – Human Rights Center, UC Berkeley School of Law: #emph[Berkeley Protocol on Digital Open Source Investigations.] New York – Genf, ENSZ, 2022.], cimke: "f98")
#regi([99], [Olson, D. W.: #emph[Celestial Sleuth. Using Astronomy to Solve Mysteries in Art, History and Literature.] New York, Springer, 2014. #link("https://doi.org/10.1007/978-1-4614-8403-5")[doi~10\.1007\/​978-1-4614-8403-5]], cimke: "f99")
#regi([100], [Omand, D. – Bartlett, J. – Miller, C.: Introducing Social Media Intelligence (SOCMINT). #emph[Intelligence and National Security], 27 (2012) 6, 801–823. #link("https://doi.org/10.1080/02684527.2012.716965")[doi~10\.1080\/​02684527.2012.716965]], cimke: "f100")
#regi([101], [OpenAI: #emph[New AI classifier for indicating AI-written text.] 2023. január 31., a visszavonásról szóló kiegészítéssel: 2023. július 20.], cimke: "f101")
#regi([102], [Park, J. és mtsai: Illuminating dark fishing fleets in North Korea. #emph[Science Advances], 6 (2020) 30, eabb1197. #link("https://doi.org/10.1126/sciadv.abb1197")[doi~10\.1126\/​sciadv.abb1197]], cimke: "f102")
#regi([103], [Pentagon pizza monitor predicted ‘busy night’ ahead of Israel’s attack on Iran. #emph[The Guardian], 2025. június 13.], cimke: "f103")
#regi([104], [Pew Research Center: #emph[When Online Content Disappears.] 2024. május 17.], cimke: "f104")
#regi([105], [Poynter: #emph[How the BBC verified that video of a grisly murder in Cameroon, step by step.] 2018. szeptember 25.], cimke: "f105")
#regi([106], [Rajagopalan, M. – Killing, A. – Buschek, C.: #emph[China Secretly Built A Vast New Infrastructure To Imprison Muslims.] BuzzFeed News, 2020. augusztus 27.], cimke: "f106")
#regi([107], [Rechtbank Den Haag: ítéletek az MH17-⁠perben, 2022. november 17.], cimke: "f107")
#regi([108], [Rigby, S. E. és mtsai: Preliminary yield estimation of the 2020 Beirut explosion using video footage from social media. #emph[Shock Waves], 30 (2020) 671–675. #link("https://doi.org/10.1007/s00193-020-00970-⁠z")[doi~10\.1007\/​s00193-020-00970-⁠z]], cimke: "f108")
#regi([109], [Snow, J.: #emph[On the Mode of Communication of Cholera.] 2. kiadás. London, John Churchill, 1855.], cimke: "f109")
#regi([110], [Soden, R. – Palen, L.: From Crowdsourced Mapping to Community Mapping: The Post-earthquake Work of OpenStreetMap Haiti. #emph[COOP 2014.] Springer, 311–326. #link("https://doi.org/10.1007/978-3-319-06498-7_19")[doi~10\.1007\/​978-3-319-06498-7\_19]], cimke: "f110")
#regi([111], [Solti I.: Az OSINT információgyűjtő eszközeiről. #emph[Nemzetbiztonsági Szemle], 7 (2019) 2, 3–18. #link("https://doi.org/10.32561/nsz.2019.2.1")[doi~10\.32561\/​nsz.2019.2.1]], cimke: "f111")
#regi([112], [Starbird, K. és mtsai: Rumors, False Flags, and Digital Vigilantes: Misinformation on Twitter after the 2013 Boston Marathon Bombing. #emph[iConference 2014 Proceedings.] #link("https://doi.org/10.9776/14308")[doi~10\.9776\/​14308]], cimke: "f112")
#regi([113], [Strava Global Heatmap, 2017. november; Nathan Ruser elemzése, 2018. január.], cimke: "f113")
#regi([114], [Sweeney, L.: k-Anonymity: A Model for Protecting Privacy. #emph[International Journal of Uncertainty, Fuzziness and Knowledge-Based Systems], 10 (2002) 5, 557–570. #link("https://doi.org/10.1142/s0218488502001648")[doi~10\.1142\/​s0218488502001648]], cimke: "f114")
#regi([115], [Szabó K.: Az OSINT – Gondolatok a tevékenységről és az alkalmazás közegéről. #emph[Nemzetbiztonsági Szemle], 7 (2019) 2, 68–82. #link("https://doi.org/10.32561/nsz.2019.2.6")[doi~10\.32561\/​nsz.2019.2.6]], cimke: "f115")
#regi([116], [Tetlock, P. E.: #emph[Expert Political Judgment. How Good Is It? How Can We Know?] Princeton University Press, 2005.], cimke: "f116")
#regi([117], [Texas State University: #emph[Olson: Monet’s Impression, Sunrise.] Közlemény Donald W. Olson számításáról, 2014.], cimke: "f117")
#regi([118], [The Commission on the Intelligence Capabilities of the United States Regarding Weapons of Mass Destruction: #emph[Report to the President of the United States.] Washington, 2005.], cimke: "f118")
#regi([119], [The Public Domain Review: #emph[Roger Fenton’s Valley of the Shadow of Death.]], cimke: "f119")
#regi([120], [The Pulitzer Prizes: #emph[International Reporting, 2021.]], cimke: "f120")
#regi([121], [#emph[The Yale Report.] Studies in Intelligence. Washington, CIA, Center for the Study of Intelligence. #link("https://www.cia.gov/resources/csi/static/The-Yale-Report.pdf")[https:\/​\/​www.cia.gov\/​resources\/​csi\/​static\/​The-Yale-Report.pdf]], cimke: "f121")
#regi([122], [Todd, E.: #emph[La chute finale. Essai sur la décomposition de la sphère soviétique.] Párizs, Robert Laffont, 1976.], cimke: "f122")
#regi([123], [U.S. Geological Survey, EROS Archive: #emph[Declassified Satellite Imagery]; #emph[Landsat Missions.] #link("https://www.usgs.gov/landsat-missions")[https:\/​\/​www.usgs.gov\/​landsat-missions]], cimke: "f123")
#regi([124], [US Government: #emph[A Tradecraft Primer. Structured Analytic Techniques for Improving Intelligence Analysis.] 2009. március.], cimke: "f124")
#regi([125], [Vandenberg, H. S.: nyilatkozat a szenátus fegyveres erők bizottsága előtt, 1947. május 1. CIA Reading Room.], cimke: "f125")
#regi([126], [Vera and Donald Blinken Open Society Archives (Budapest): HU OSA 300-40-8, a Szabad Európa Rádió magyar figyelőosztályának anyaga, 1951–1993. #link("https://www.osaarchivum.org")[https:\/​\/​www.osaarchivum.org]], cimke: "f126")
#regi([127], [Vosoughi, S. – Roy, D. – Aral, S.: The spread of true and false news online. #emph[Science], 359 (2018) 6380, 1146–1151. #link("https://doi.org/10.1126/science.aap9559")[doi~10\.1126\/​science.aap9559]], cimke: "f127")
#regi([128], [Williams, H. J. – Blum, I.: #emph[Defining Second Generation Open Source Intelligence (OSINT) for the Defense Enterprise.] Santa Monica, RAND Corporation, 2018. RR-1964-OSD.], cimke: "f128")
#regi([129], [Wineburg, S. – McGrew, S.: Lateral Reading and the Nature of Expertise. #emph[Teachers College Record], 121 (2019) 11, 1–40. #link("https://doi.org/10.1177/016146811912101102")[doi~10\.1177\/​016146811912101102]], cimke: "f129")
#regi([130], [Wohlstetter, R.: #emph[Pearl Harbor. Warning and Decision.] Stanford University Press, 1962.], cimke: "f130")
#regi([131], [Woodcock, C. E. és mtsai: Free Access to Landsat Imagery. #emph[Science], 320 (2008) 1011. #link("https://doi.org/10.1126/science.320.5879.1011a")[doi~10\.1126\/​science.320.5879.1011a]], cimke: "f131")
#regi([132], [Wulder, M. A. és mtsai: Opening the archive: How free data has enabled the science and monitoring promise of Landsat. #emph[Remote Sensing of Environment], 122 (2012) 2–10. #link("https://doi.org/10.1016/j.rse.2012.01.010")[doi~10\.1016\/​j.rse.2012.01.010]], cimke: "f132")
#regi([133], [Zara, N.: #emph[Open Source Intelligence (OSINT) and Human Rights in Latin America.] Artículo de investigación 57b. Buenos Aires, CELE, Universidad de Palermo, 2023.], cimke: "f133")
#regi([134], [Zittrain, J. – Albert, K. – Lessig, L.: Perma: Scoping and Addressing the Problem of Link and Reference Rot in Legal Citations. #emph[Legal Information Management], 14 (2014) 2, 88–99. #link("https://doi.org/10.1017/s1472669614000255")[doi~10\.1017\/​s1472669614000255]], cimke: "f134")
#regi([135], [Zook, M. és mtsai: Volunteered Geographic Information and Crowdsourcing Disaster Relief: A Case Study of the Haitian Earthquake. #emph[World Medical & Health Policy], 2 (2010) 2, 7–33. #link("https://doi.org/10.2202/1948-4682.1069")[doi~10\.2202\/​1948-4682.1069]], cimke: "f135")
== Amit még érdemes elolvasni
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Block, L.: The long history of OSINT. #emph[Journal of Intelligence History], 23 (2024) 2, 95–109. #link("https://doi.org/10.1080/16161262.2023.2224091")[doi~10\.1080\/​16161262.2023.2224091] A mesterség története, jóval a betűszó születése előttről.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Pastor-Galindo, J. és mtsai: The Not Yet Exploited Goldmine of OSINT: Opportunities, Open Challenges and Future Trends. #emph[IEEE Access], 8 (2020), 10282–10304. #link("https://doi.org/10.1109/access.2020.2965257")[doi~10\.1109\/​access.2020.2965257]. Informatikai áttekintés, szabadon olvasható.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Dubberley, S. – Koenig, A. – Murray, D. (szerk.): #emph[Digital Witness. Using Open Source Information for Human Rights Investigation, Documentation, and Accountability.] Oxford University Press, 2020. Az emberi jogi vizsgálatok kézikönyve, módszerrel és lélektannal.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Eldridge, C. – Hobbs, C. – Moran, M.: Fusing algorithms and analysts: open-source intelligence in the age of ‘Big Data’. #emph[Intelligence and National Security], 33 (2018) 3, 391–406. Mit bízzunk a gépre, és mit ne.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Whitesmith, M.: #emph[Cognitive Bias in Intelligence Analysis. Testing the Analysis of Competing Hypotheses Method.] Edinburgh University Press, 2020. Kísérletben vizsgálja a 12. fejezet módszerét.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Dewey, J. M.: The TNT and ANFO equivalences of the Beirut explosion. #emph[Shock Waves], 31 (2021), 95–99. A 25. fejezet számításának folytatása egy másik kutatótól.])))
#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, [Freifeld, C. C. és mtsai: HealthMap: Global Infectious Disease Monitoring through Automated Classification and Visualization of Internet Media Reports. #emph[Journal of the American Medical Informatics Association], 15 (2008) 2, 150–157. #link("https://doi.org/10.1197/jamia.m2544")[doi~10\.1197\/​jamia.m2544]. A járványfigyelés gépi folytatása a 28. fejezet után.])))
#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "K", ide: "fug-K")
#regi([1.2], [#link("https://commons.wikimedia.org/wiki/File:Athens_newspaper_kiosk.jpg")[#emph[Athens newspaper kiosk]], athenswalk, CC0, közkincsnek ajánlva.], ide: "kep-1.2")
#regi([1.3], [#link("https://commons.wikimedia.org/wiki/File:Card_Division_of_the_Library_of_Congress_3c18631u_original.jpg")[#emph[Card Division of the Library of Congress 3c18631u original]], ismeretlen szerző, közkincs.], ide: "kep-1.3")
#regi([2.2], [#link("https://commons.wikimedia.org/wiki/File:Helmuth_von_Moltke_drawing.jpg")[#emph[Helmuth von Moltke drawing]], E. Ollier, közkincs.], ide: "kep-2.2")
#regi([2.3], [#link("https://commons.wikimedia.org/wiki/File:Maj_Gen_William_J_%27Wild_Bill%27_Donovan,_Director,_OSS_and_Colonel_William_Harding_Jackson_(ca_1945).jpg")[#emph[Maj Gen William J ‘Wild Bill’ Donovan, Director, OSS and Colonel William Harding Jackson (ca 1945)]], US Army Signal Corps, közkincs.], ide: "kep-2.3")
#regi([2.4], [#link("https://commons.wikimedia.org/wiki/File:CavershamPark.jpg")[#emph[CavershamPark]], Yablochko, CC0, közkincsnek ajánlva.], ide: "kep-2.4")
#regi([2.5], [#link("https://commons.wikimedia.org/wiki/File:Indoor_shot_of_Pori_short_wave_station,_1954.jpg")[#emph[Indoor shot of Pori short wave station, 1954]], Yle Arkisto, közkincs.], ide: "kep-2.5")
#regi([2.6], [#link("https://commons.wikimedia.org/wiki/File:HMS_Belfast_-_Huff_Duff.jpg")[#emph[HMS Belfast - Huff Duff]], Rémi Kaupp, CC BY-SA 3.0.], ide: "kep-2.6")
#regi([2.7], [#link("https://commons.wikimedia.org/wiki/File:Normandy_Invasion,_June_1944_-_80-G-231250.jpg")[#emph[Normandy Invasion, June 1944 - 80-G-231250]], ismeretlen szerző, közkincs.], ide: "kep-2.7")
#regi([3.2], [#link("https://commons.wikimedia.org/wiki/File:HarryTruman.jpg")[#emph[HarryTruman]], Greta Kempton, közkincs.], ide: "kep-3.2")
#regi([3.3], [#link("https://commons.wikimedia.org/wiki/File:Moskau_1957_-_Lenin-Stalin-Mausoleum.jpg")[#emph[Moskau 1957 - Lenin-Stalin-Mausoleum]], Manfred&Barbara Aulbach, CC BY-SA 3.0.], ide: "kep-3.3")
#regi([3.4], [#link("https://commons.wikimedia.org/wiki/File:Biblis_RFE_RL_01.jpg")[#emph[Biblis RFE RL 01]], Kuebi, CC BY-SA 3.0.], ide: "kep-3.4")
#regi([3.5], [#link("https://commons.wikimedia.org/wiki/File:Adlai_Stevenson_shows_missiles_to_UN_Security_Council_with_David_Parker_standing.jpg")[#emph[Adlai Stevenson shows missiles to UN Security Council with David Parker standing]], az amerikai kormány ismeretlen fényképésze, közkincs.], ide: "kep-3.5")
#regi([4.2], [#link("https://commons.wikimedia.org/wiki/File:The_world%E2%80%99s_first_web_server,_exhibited_at_CERN_in_Geneva._DSC03299.jpg")[#emph[The world’s first web server, exhibited at CERN in Geneva. DSC03299]], Peter Arnold, CC BY-SA 4.0.], ide: "kep-4.2")
#regi([4.3], [#link("https://commons.wikimedia.org/wiki/File:Eliot_Higgins,_Alina_Polyakova_(19310258089).jpg")[#emph[Eliot Higgins, Alina Polyakova (19310258089)]], Heinrich-Böll-Stiftung, CC BY-SA 2.0.], ide: "kep-4.3")
#regi([5.2], [#link("https://commons.wikimedia.org/wiki/File:Courtroom_European_Court_of_Human_Rights_01.JPG")[#emph[Courtroom European Court of Human Rights 01]], Adrian Grycuk, CC BY-SA 3.0 pl.], ide: "kep-5.2")
#regi([5.3], [#link("https://commons.wikimedia.org/wiki/File:Sign,_Police_Facial_Recognition_checkpoint,_Charing_Cross_Station,_the_Strand,_Westminster,_2026-04-27.jpg")[#emph[Sign, Police Facial Recognition checkpoint, Charing Cross Station, the Strand, Westminster, 2026-04-27]], gruntzooki, CC BY-SA 4.0.], ide: "kep-5.3")
#regi([6.1], [#link("https://commons.wikimedia.org/wiki/File:Boston_Marathon_Bombing_Memorial_(9249416704)_(1).jpg")[#emph[Boston Marathon Bombing Memorial (9249416704) (1)]], Sarah Nichols, CC BY-SA 2.0.], ide: "kep-6.1")
#regi([8.2], [#link("https://commons.wikimedia.org/wiki/File:Three_Surveillance_cameras.jpg")[#emph[Three Surveillance cameras]], Hustvedt, CC BY-SA 3.0.], ide: "kep-8.2")
#regi([9.3], [#link("https://commons.wikimedia.org/wiki/File:Microfiche_reader.jpeg")[#emph[Microfiche reader]], Hym3242, CC BY 4.0.], ide: "kep-9.3")
#regi([9.4], [#link("https://commons.wikimedia.org/wiki/File:Internet_Archive_servers_5034_-_Jason_Scott.jpg")[#emph[Internet Archive servers 5034 - Jason Scott]], Jason "Textfiles" Scott, CC BY 2.0.], ide: "kep-9.4")
#regi([10.1], [#link("https://commons.wikimedia.org/wiki/File:Dewey_Defeats_Truman.jpg")[#emph[Dewey Defeats Truman]], Byron H. Rollins, közkincs.], ide: "kep-10.1")
#regi([10.3], [#link("https://commons.wikimedia.org/wiki/File:19120416_The_Vessel_Unsinkable_-_Titanic_-_Manchester_Guardian_quoting_Int%27l_Mercantile_Marine_Co.jpg")[#emph[19120416 The Vessel Unsinkable - Titanic - Manchester Guardian quoting Int’l Mercantile Marine Co]], The Manchester Guardian, 1912. április 16., közkincs.], ide: "kep-10.3")
#regi([11.2], [#link("https://commons.wikimedia.org/wiki/File:British_Museum_Reading_Room_Panorama_Feb_2006.jpg")[#emph[British Museum Reading Room Panorama Feb 2006]], Diliff, CC BY 2.5.], ide: "kep-11.2")
#regi([12.1], [#link("https://commons.wikimedia.org/wiki/File:The_Adventure_of_Silver_Blaze_01.jpg")[#emph[The Adventure of Silver Blaze 01]], Sidney Paget (1860-1908), közkincs.], ide: "kep-12.1")
#regi([12.4], [#link("https://commons.wikimedia.org/wiki/File:Philip_Tetlock_at_World_Economic_Forum.jpg")[#emph[Philip Tetlock at World Economic Forum]], World Economic Forum, CC BY 3.0.], ide: "kep-12.4")
#regi([14.1], [#link("https://commons.wikimedia.org/wiki/File:Cottingley_Fairies,_page_463,_The_Strand_Magazine_-_1920_-_Vol.Jul-Dec.jpg")[#emph[Cottingley Fairies, page 463, The Strand Magazine - 1920 - Vol.Jul-Dec]], Arthur Conan Doyle, közkincs.], ide: "kep-14.1")
#regi([14.2], [#link("https://commons.wikimedia.org/wiki/File:Nikolai_Yezhov_with_Stalin_and_Molotov_along_the_Volga%E2%80%93Don_Canal,_original.jpg")[#emph[Nikolai Yezhov with Stalin and Molotov along the Volga–Don Canal, original]], ismeretlen szerző, közkincs.], ide: "kep-14.2")
#regi([14.3], [#link("https://commons.wikimedia.org/wiki/File:Stalin_and_Molotov_along_the_Volga%E2%80%93Don_Canal,_Nikolai_Yezhov_removed.jpg")[#emph[Stalin and Molotov along the Volga–Don Canal, Nikolai Yezhov removed]], ismeretlen szerző, közkincs.], ide: "kep-14.3")
#regi([14.4], [#link("https://commons.wikimedia.org/wiki/File:Ulysses_S._Grant_at_City_Point.jpg")[#emph[Ulysses S. Grant at City Point]], L. C. Handy, közkincs.], ide: "kep-14.4")
#regi([14.5], [#link("https://commons.wikimedia.org/wiki/File:2022-03_Budapest_-_Millennium_Monument_(10).jpg")[#emph[2022-03 Budapest - Millennium Monument (10)]], Marek Mróz, CC BY-SA 4.0.], ide: "kep-14.5")
#regi([15.1], [#link("https://commons.wikimedia.org/wiki/File:Tapolcai-medence_Halaprol.jpg")[#emph[Tapolcai-medence Halaprol]], Korbély Barnabás, CC BY-SA 4.0.], ide: "kep-15.1")
#regi([15.4], [#link("https://commons.wikimedia.org/wiki/File:Badacsony_mountain_from_Balatonm%C3%A1riaf%C3%BCrd%C5%91,_Hungary.jpg")[#emph[Badacsony mountain from Balatonmáriafürdő, Hungary]], Tomas Orth, CC BY-SA 3.0.], ide: "kep-15.4")
#regi([15.5], [#link("https://commons.wikimedia.org/wiki/File:Panor%C3%A1ma_a_T%C3%B3ti-hegyr%C5%91l_(571065210).jpg")[#emph[Panoráma a Tóti-hegyről (571065210)]], Gabor Tokai, CC BY-SA 2.0.], ide: "kep-15.5")
#regi([16.3], [#link("https://commons.wikimedia.org/wiki/File:ROE-2012-05-07-0010.jpg")[#emph[ROE-2012-05-07-0010]], Analemmatic, CC BY-SA 4.0.], ide: "kep-16.3")
#regi([16.4], [#link("https://commons.wikimedia.org/wiki/File:Precision_sundial_in_B%C3%BCtgenbach-Belgium.jpg")[#emph[Precision sundial in Bütgenbach-Belgium]], Hoffmann Albin, www.precisionsundials.eu, CC BY-SA 3.0.], ide: "kep-16.4")
#regi([16.5], [#link("https://commons.wikimedia.org/wiki/File:Monet_-_Impression,_Sunrise.jpg")[#emph[Monet - Impression, Sunrise]], Claude Monet, közkincs.], ide: "kep-16.5")
#regi([16.7], [#link("https://commons.wikimedia.org/wiki/File:Valley_of_the_Shadow_of_Death,_2.jpg")[#emph[Valley of the Shadow of Death, 2]], Roger Fenton, közkincs.], ide: "kep-16.7")
#regi([16.8], [#link("https://commons.wikimedia.org/wiki/File:Valley_of_the_shadow_of_death.jpg")[#emph[Valley of the shadow of death]], Roger Fenton, közkincs.], ide: "kep-16.8")
#regi([16.9], [#link("https://commons.wikimedia.org/wiki/File:Lanc_hid_-_Budapest_3_Febr_1946_Foto_Takkk_Hungary.jpg")[#emph[Lanc hid - Budapest 3 Febr 1946 Foto Takkk Hungary]], id. Takács István, közkincs.], ide: "kep-16.9")
#regi([17.1], [#link("https://commons.wikimedia.org/wiki/File:Fairchild_C-119J_Flying_Boxcar_recovers_CORONA_Capsule_1960_USAF_040314-O-9999R-001.jpg")[#emph[Fairchild C-119J Flying Boxcar recovers CORONA Capsule 1960 USAF 040314-O-9999R-001]], az Egyesült Államok légiereje, közkincs.], ide: "kep-17.1")
#regi([17.2], [#link("https://commons.wikimedia.org/wiki/File:Honor%C3%A9_Daumier,_Nadar_%C3%A9levant_la_Photographie_%C3%A0_la_hauteur_de_l%27Art,_1862,_NGA_42966.jpg")[#emph[Honoré Daumier, Nadar élevant la Photographie à la hauteur de l’Art, 1862, NGA 42966]], Honoré Daumier \/ Adam Cuerden, CC0, közkincsnek ajánlva.], ide: "kep-17.2")
#regi([17.3], [#link("https://commons.wikimedia.org/wiki/File:Pigeon_Camera_-_Flickr_-_The_Central_Intelligence_Agency.jpg")[#emph[Pigeon Camera - Flickr - The Central Intelligence Agency]], The Central Intelligence Agency, közkincs.], ide: "kep-17.3")
#regi([17.4], [#link("https://commons.wikimedia.org/wiki/File:Photo_interpretation.jpg")[#emph[Photo interpretation]], USAF, közkincs.], ide: "kep-17.4")
#regi([17.5], [#link("https://commons.wikimedia.org/wiki/File:First_satellite_photo_-_Explorer_VI.jpg")[#emph[First satellite photo - Explorer VI]], NASA, Explorer VI satellite, közkincs.], ide: "kep-17.5")
#regi([17.7], [#link("https://commons.wikimedia.org/wiki/File:Vojvodina,_Serbia_ESA375680.jpg")[#emph[Vojvodina, Serbia ESA375680]], ESA \/ Copernicus Sentinel-2A, CC BY-SA 3.0 igo.], ide: "kep-17.7")
#regi([17.8], [#link("https://commons.wikimedia.org/wiki/File:La_Palma_lava_flows_into_the_sea_(51564701938).jpg")[#emph[La Palma lava flows into the sea (51564701938)]], European Space Agency, CC BY-SA 2.0.], ide: "kep-17.8")
#regi([17.9], [#link("https://commons.wikimedia.org/wiki/File:25cm_resolution_SAR_image_of_downtown_Cleveland,_Ohio.jpg")[#emph[25cm resolution SAR image of downtown Cleveland, Ohio]], Umbra Lab, Inc, CC BY-SA 4.0.], ide: "kep-17.9")
#regi([18.1], [#link("https://commons.wikimedia.org/wiki/File:2021_Suez_Canal_Obstruction_by_Sentinel-2,_2021-03-29_(Part_1).jpg")[#emph[2021 Suez Canal Obstruction by Sentinel-2, 2021-03-29 (Part 1)]], Copernicus Sentinel-2, ESA, CC BY-SA 3.0 igo.], ide: "kep-18.1")
#regi([18.2], [#link("https://commons.wikimedia.org/wiki/File:Ever_Given_in_Suez_Canal_viewed_from_ISS.jpg")[#emph[Ever Given in Suez Canal viewed from ISS]], NASA JSC ISS image library, közkincs.], ide: "kep-18.2")
#regi([18.4], [#link("https://commons.wikimedia.org/wiki/File:Ships_AIS_display_with_lists_of_nearby_vessels.jpg")[#emph[Ships AIS display with lists of nearby vessels]], Ulf Larsen, CC BY-SA 3.0.], ide: "kep-18.4")
#regi([18.6], [#link("https://commons.wikimedia.org/wiki/File:AirTraffic-8.jpg")[#emph[AirTraffic-8]], az Egyesült Államok kormánya, közkincs.], ide: "kep-18.6")
#regi([19.1], [#link("https://commons.wikimedia.org/wiki/File:Grand_Cayman,_Cayman_Islands.jpg")[#emph[Grand Cayman, Cayman Islands]], Axelspace Corporation, CC BY-SA 4.0.], ide: "kep-19.1")
#regi([19.3], [#link("https://commons.wikimedia.org/wiki/File:HMRC_offshore_evasion_poster_February_2014.jpg")[#emph[HMRC offshore evasion poster February 2014]], H.M. Revenue & Customs, CC BY 2.0.], ide: "kep-19.3")
#regi([20.2], [#link("https://commons.wikimedia.org/wiki/File:Wikimedia_Foundation_Servers-8055_35.jpg")[#emph[Wikimedia Foundation Servers-8055 35]], Victor Grigas, CC BY-SA 3.0.], ide: "kep-20.2")
#regi([20.3], [#link("https://commons.wikimedia.org/wiki/File:Internet_map_1024.jpg")[#emph[Internet map 1024]], The Opte Project, CC BY 2.5.], ide: "kep-20.3")
#regi([20.4], [#link("https://commons.wikimedia.org/wiki/File:Telstra_submarine_cable_warning_sign_at_Brisbane_Water.jpg")[#emph[Telstra submarine cable warning sign at Brisbane Water]], JaredMcKenzie, CC0, közkincsnek ajánlva.], ide: "kep-20.4")
#regi([21.1], [#link("https://commons.wikimedia.org/wiki/File:Hand_held_phones.JPG")[#emph[Hand held phones]], Ed Poor at English Wikipedia, CC BY-SA 3.0.], ide: "kep-21.1")
#regi([22.1], [#link("https://commons.wikimedia.org/wiki/File:Woman_1.jpg")[#emph[Woman 1]], Owlsmcgee, közkincs.], ide: "kep-22.1")
#regi([23.1], [#link("https://commons.wikimedia.org/wiki/File:Amsterdam_Airport-_Flight_MH17_Memorial_(14675744526).jpg")[#emph[Amsterdam Airport- Flight MH17 Memorial (14675744526)]], Roman Boed, CC BY 2.0.], ide: "kep-23.1")
#regi([23.2], [#link("https://commons.wikimedia.org/wiki/File:Buk-M1-2_air_defence_system_in_2010.jpg")[#emph[Buk-M1-2 air defence system in 2010]], Vitaly V. Kuzmin, CC BY-SA 4.0.], ide: "kep-23.2")
#regi([23.4], [#link("https://commons.wikimedia.org/wiki/File:Conseil_Tenu_par_les_Rats_(109010667).jpg")[#emph[Conseil Tenu par les Rats (109010667)]], Gustave Doré, közkincs.], ide: "kep-23.4")
#regi([23.5], [#link("https://commons.wikimedia.org/wiki/File:Investigation_of_the_crash_site_of_MH-17.jpg")[#emph[Investigation of the crash site of MH-17]], Ministerie van Defensie, CC BY-SA 4.0.], ide: "kep-23.5")
#regi([24.1], [#link("https://commons.wikimedia.org/wiki/File:Mont_Mandara_05.jpg")[#emph[Mont Mandara 05]], BANGA E. SADRACK, CC BY-SA 4.0.], ide: "kep-24.1")
#regi([24.2], [#link("https://commons.wikimedia.org/wiki/File:Mont_Mandara_01.jpg")[#emph[Mont Mandara 01]], BANGA E. SADRACK, CC BY-SA 4.0.], ide: "kep-24.2")
#regi([25.1], [#link("https://commons.wikimedia.org/wiki/File:Port_of_Beirut_15-8-2020.jpg")[#emph[Port of Beirut 15-8-2020]], HJP11, CC BY-SA 4.0.], ide: "kep-25.1")
#regi([25.3], [#link("https://commons.wikimedia.org/wiki/File:MV_Rhosus_Beirut.jpg")[#emph[MV Rhosus Beirut]], HJP11, CC BY-SA 4.0.], ide: "kep-25.3")
#regi([26.1], [#link("https://commons.wikimedia.org/wiki/File:Kashgar_(23968353536).jpg")[#emph[Kashgar (23968353536)]], Laika ac, CC BY-SA 2.0.], ide: "kep-26.1")
#regi([26.3], [#link("https://commons.wikimedia.org/wiki/File:Xinjiang_Internment_Map,_US-Aus_Gov_Assessment.jpg")[#emph[Xinjiang Internment Map, US-Aus Gov Assessment]], National Geospatial-Intelligence Agency, az Australian Strategic Policy Institute adataival, közkincs.], ide: "kep-26.3")
#regi([27.1], [#link("https://commons.wikimedia.org/wiki/File:Bucha_main_street,_2022-04-06_(0804).jpg")[#emph[Bucha main street, 2022-04-06 (0804)]], Ukrinform TV \/ Ukrainian Armed Forces, CC BY 3.0.], ide: "kep-27.1")
#regi([28.1], [#link("https://commons.wikimedia.org/wiki/File:Snow-cholera-map-1.jpg")[#emph[Snow-cholera-map-1]], John Snow, közkincs.], ide: "kep-28.1")
#regi([28.3], [#link("https://commons.wikimedia.org/wiki/File:Pump_Handle_-_John_Snow_2.jpg")[#emph[Pump Handle - John Snow 2]], Jamzze, CC BY-SA 4.0.], ide: "kep-28.3")
#regi([28.4], [#link("https://commons.wikimedia.org/wiki/File:Haiti_earthquake_damage_overhead.jpg")[#emph[Haiti earthquake damage overhead]], Sondra-Kay Kneen, U.S. Coast Guard, közkincs.], ide: "kep-28.4")
#regi([28.5], [#link("https://commons.wikimedia.org/wiki/File:2010_Haiti_Quake_Aftershock_Damage_Satellite_Image.jpg")[#emph[2010 Haiti Quake Aftershock Damage Satellite Image]], NASA\/GSFC\/METI\/ERSDAC\/JAROS, and U.S.\/Japan ASTER Science Team, közkincs.], ide: "kep-28.5")
#regi([29.1], [#link("https://commons.wikimedia.org/wiki/File:MTI_%C3%A9p%C3%BClete_a_Naphegyen_(Budapest).jpg")[#emph[MTI épülete a Naphegyen (Budapest)]], Szabo Tamas, CC BY-SA 3.0.], ide: "kep-29.1")
#regi([29.2], [#link("https://commons.wikimedia.org/wiki/File:Budapest,_a_Magyar_R%C3%A1di%C3%B3_%C3%BAj_6-os_st%C3%BAdi%C3%B3j%C3%A1nak_akusztikai_pr%C3%B3b%C3%A1ja._Fortepan_56575.jpg")[#emph[Budapest, a Magyar Rádió új 6-os stúdiójának akusztikai próbája. Fortepan 56575]], Fortepan \/ Rádió és Televízió Újság, CC BY-SA 3.0.], ide: "kep-29.2")
#regi([29.3], [#link("https://commons.wikimedia.org/wiki/File:A_Magyar_R%C3%A1di%C3%B3_k%C3%B6zvetit%C5%91kocsija,_k%C3%A9sz%C3%BCl_a_vas%C3%A1rnap_d%C3%A9lut%C3%A1ni_T%C3%A1skar%C3%A1di%C3%B3_c%C3%ADm%C5%B1_m%C5%B1sor,_mikrofonnal_Fey%C3%A9r_Zolt%C3%A1n_szerkeszt%C5%91-riporter._Fortepan_89001.jpg")[#emph[A Magyar Rádió közvetitőkocsija, készül a vasárnap délutáni Táskarádió című műsor, mikrofonnal Feyér Zoltán szerkesztő-riporter. Fortepan 89001]], Fortepan \/ Urbán Tamás, CC BY-SA 3.0.], ide: "kep-29.3")
#regi([29.4], [#link("https://commons.wikimedia.org/wiki/File:Orsz%C3%A1gos_Sz%C3%A9ch%C3%A9nyi_K%C3%B6nyvt%C3%A1r.jpg")[#emph[Országos Széchényi Könyvtár]], Gothika, CC BY-SA 3.0.], ide: "kep-29.4")
#regi([29.5], [#link("https://commons.wikimedia.org/wiki/File:Budapest_State_archiv_3.jpg")[#emph[Budapest State archiv 3]], Karelj, közkincs.], ide: "kep-29.5")
#regi([31.2], [#link("https://commons.wikimedia.org/wiki/File:Csob%C3%A1nc_v%C3%A1ra,_l%C3%A9gi_felv%C3%A9tel.jpg")[#emph[Csobánc vára, légi felvétel]], Civertan, CC BY-SA 4.0.], ide: "kep-31.2")
#regi([32.1], [#link("https://commons.wikimedia.org/wiki/File:Loch_Ness_Monster_Surgeon%27s_photograph.jpg")[#emph[Loch Ness Monster Surgeon’s photograph]], M. A. Wetherell, közkincs.], ide: "kep-32.1")
#regi([33.1], [#link("https://commons.wikimedia.org/wiki/File:The_Blue_Marble,_AS17-148-22727.jpg")[#emph[The Blue Marble, AS17-148-22727]], az Apollo–17 személyzete, NASA, közkincs.], ide: "kep-33.1")
#tabla([Az ábrák adatai], ([ábra], [adat], [forrás és licenc],), (([2\.1, 18.5, 23.3], [határok, folyók, városok], [Natural Earth, közkincs],), ([15\.2, 15.3, a részek és a fejezetek domborzata, első előzék], [a felszín magassága], [NASA és USGS, SRTM, közkincs],), ([9\.1, 11.1, 20.1], [nyilvántartási adatok, találatszámok], [saját lekérdezés, 2026. december 28.],), ([18\.5], [repülőgépek helye], [adsb.lol, ODbL 1.0],), ([19\.4], [lakott helyek népessége], [GeoNames, CC BY 4.0],), ([21\.3, 30.3], [óránkénti oldalletöltések, 2026. december 7–21.], [Wikimedia Alapítvány, CC0],), ([25\.2], [a lökéshullám képlete, mért pontok], [Rigby és mtsai 2020, CC BY 4.0],), ([28\.2], [halálesetek, kutak, utcák], [Snow térképéről digitalizálta R. Dodson, NCGIA, 1992; HistData-gyűjtemény],),), (41.80, 35.48, 48.72,), egyben: true)

== Licencek
CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org\/licenses.
#nagycim("Név- és tárgymutató", none, jel: "L", ide: "fug-L")
#mutato(([ACH, versengő magyarázatok #link((page: 65, x: 0pt, y: 0pt))[65], #link((page: 68, x: 0pt, y: 0pt))[68], #link((page: 185, x: 0pt, y: 0pt))[185–186], #link((page: 194, x: 0pt, y: 0pt))[194]], [Adams, Ansel #link((page: 85, x: 0pt, y: 0pt))[85], #link((page: 92, x: 0pt, y: 0pt))[92]], [Admiralty-kód #link((page: 56, x: 0pt, y: 0pt))[56], #link((page: 196, x: 0pt, y: 0pt))[196]], [ADS-B #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 186, x: 0pt, y: 0pt))[186]], [AIS #link((page: 101, x: 0pt, y: 0pt))[101–103], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 186, x: 0pt, y: 0pt))[186]], [Aláírt kép (C2PA) #link((page: 186, x: 0pt, y: 0pt))[186], #link((page: 191, x: 0pt, y: 0pt))[191]], [Alapgyakoriság #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 183, x: 0pt, y: 0pt))[183]], [Al-Werfalli, Mahmúd #link((page: 40, x: 0pt, y: 0pt))[40]], [Arcfelismerés #link((page: 34, x: 0pt, y: 0pt))[34–35], #link((page: 39, x: 0pt, y: 0pt))[39], #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 174, x: 0pt, y: 0pt))[174]], [Argentína #link((page: 119, x: 0pt, y: 0pt))[119]], [Árnyék #link((page: 11, x: 0pt, y: 0pt))[11], #link((page: 78, x: 0pt, y: 0pt))[78], #link((page: 85, x: 0pt, y: 0pt))[85–87], #link((page: 90, x: 0pt, y: 0pt))[90–92], #link((page: 94, x: 0pt, y: 0pt))[94], #link((page: 98, x: 0pt, y: 0pt))[98–99], #link((page: 126, x: 0pt, y: 0pt))[126], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 134, x: 0pt, y: 0pt))[134], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 160, x: 0pt, y: 0pt))[160–161], #link((page: 165, x: 0pt, y: 0pt))[165–167], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 189, x: 0pt, y: 0pt))[189]], [Átlátszó #link((page: 157, x: 0pt, y: 0pt))[157]], [Badacsony #link((page: 83, x: 0pt, y: 0pt))[83], #link((page: 165, x: 0pt, y: 0pt))[165]], [Bejrút #link((page: 60, x: 0pt, y: 0pt))[60], #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 136, x: 0pt, y: 0pt))[136–139], #link((page: 178, x: 0pt, y: 0pt))[178]], [Belgorod #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 182, x: 0pt, y: 0pt))[182]], [Bellingcat #link((page: 29, x: 0pt, y: 0pt))[29–31], #link((page: 128, x: 0pt, y: 0pt))[128], #link((page: 181, x: 0pt, y: 0pt))[181]], [Benford-törvény #link((page: 109, x: 0pt, y: 0pt))[109–110]], [Berkeley-jegyzőkönyv #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 50, x: 0pt, y: 0pt))[50]], [Big Ben #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 180, x: 0pt, y: 0pt))[180]], [Boston #link((page: 174, x: 0pt, y: 0pt))[174], #link((page: 181, x: 0pt, y: 0pt))[181]], [Brier-pont #link((page: 71, x: 0pt, y: 0pt))[71], #link((page: 183, x: 0pt, y: 0pt))[183]], [Bucsa #link((page: 145, x: 0pt, y: 0pt))[145], #link((page: 147, x: 0pt, y: 0pt))[147]], [Caracas #link((page: 139, x: 0pt, y: 0pt))[139]], [Cartmill, Cleve #link((page: 19, x: 0pt, y: 0pt))[19]], [Caversham #link((page: 17, x: 0pt, y: 0pt))[17–18]], [Cégjegyzék #link((page: 14, x: 0pt, y: 0pt))[14], #link((page: 61, x: 0pt, y: 0pt))[61–62], #link((page: 107, x: 0pt, y: 0pt))[107–110], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 190, x: 0pt, y: 0pt))[190]], [Corona #link((page: 93, x: 0pt, y: 0pt))[93], #link((page: 99, x: 0pt, y: 0pt))[99], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 189, x: 0pt, y: 0pt))[189]], [Cottingley #link((page: 74, x: 0pt, y: 0pt))[74], #link((page: 123, x: 0pt, y: 0pt))[123]], [Csempe #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 140, x: 0pt, y: 0pt))[140–143], #link((page: 182, x: 0pt, y: 0pt))[182–183]], [Csobánc #link((page: 165, x: 0pt, y: 0pt))[165–166]], [Dawe, Leonard #link((page: 20, x: 0pt, y: 0pt))[20]], [Dewey, Thomas #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 180, x: 0pt, y: 0pt))[180]], [Doktrína #link((page: 9, x: 0pt, y: 0pt))[9]], [Domborzat #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 132, x: 0pt, y: 0pt))[132], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 187, x: 0pt, y: 0pt))[187]], [Donovan, William #link((page: 17, x: 0pt, y: 0pt))[17]], [Drón #link((page: 32, x: 0pt, y: 0pt))[32], #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 197, x: 0pt, y: 0pt))[197]], [Exif #link((page: 77, x: 0pt, y: 0pt))[77–78], #link((page: 186, x: 0pt, y: 0pt))[186]], [Explorer VI #link((page: 95, x: 0pt, y: 0pt))[95], #link((page: 181, x: 0pt, y: 0pt))[181]], [Farid, Hany #link((page: 78, x: 0pt, y: 0pt))[78], #link((page: 121, x: 0pt, y: 0pt))[121]], [FBIS #link((page: 186, x: 0pt, y: 0pt))[186]], [Felhő #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 95, x: 0pt, y: 0pt))[95–96], #link((page: 98, x: 0pt, y: 0pt))[98–99], #link((page: 113, x: 0pt, y: 0pt))[113], #link((page: 130, x: 0pt, y: 0pt))[130], #link((page: 136, x: 0pt, y: 0pt))[136], #link((page: 138, x: 0pt, y: 0pt))[138], #link((page: 184, x: 0pt, y: 0pt))[184]], [Fenton, Roger #link((page: 88, x: 0pt, y: 0pt))[88], #link((page: 90, x: 0pt, y: 0pt))[90], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 180, x: 0pt, y: 0pt))[180]], [Fentrol #link((page: 156, x: 0pt, y: 0pt))[156–157], #link((page: 189, x: 0pt, y: 0pt))[189]], [Fljorov, Georgij #link((page: 19, x: 0pt, y: 0pt))[19]], [Fortepan #link((page: 157, x: 0pt, y: 0pt))[157], #link((page: 181, x: 0pt, y: 0pt))[181]], [Galambfényképezés #link((page: 94, x: 0pt, y: 0pt))[94–95]], [GDPR #link((page: 34, x: 0pt, y: 0pt))[34–35], #link((page: 111, x: 0pt, y: 0pt))[111], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 186, x: 0pt, y: 0pt))[186], #link((page: 198, x: 0pt, y: 0pt))[198]], [Google Earth #link((page: 27, x: 0pt, y: 0pt))[27], #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 181, x: 0pt, y: 0pt))[181]], [Grant, Ulysses #link((page: 75, x: 0pt, y: 0pt))[75–76], #link((page: 78, x: 0pt, y: 0pt))[78]], [Haiti #link((page: 151, x: 0pt, y: 0pt))[151], #link((page: 153, x: 0pt, y: 0pt))[153]], [Heuer, Richards #link((page: 65, x: 0pt, y: 0pt))[65]], [Higgins, Eliot #link((page: 29, x: 0pt, y: 0pt))[29–30]], [Hszincsiang #link((page: 140, x: 0pt, y: 0pt))[140]], [Hulnick, Arthur #link((page: 14, x: 0pt, y: 0pt))[14]], [Időbélyeg #link((page: 51, x: 0pt, y: 0pt))[51], #link((page: 183, x: 0pt, y: 0pt))[183]], [IMO-szám #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 103, x: 0pt, y: 0pt))[103], #link((page: 105, x: 0pt, y: 0pt))[105], #link((page: 186, x: 0pt, y: 0pt))[186]], [Iránymérő #link((page: 19, x: 0pt, y: 0pt))[19]], [Jacob, Berthold #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 17, x: 0pt, y: 0pt))[17], #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 180, x: 0pt, y: 0pt))[180]], [Jezsov, Nyikolaj #link((page: 75, x: 0pt, y: 0pt))[75]], [Kamerun, Zelevet #link((page: 125, x: 0pt, y: 0pt))[125], #link((page: 132, x: 0pt, y: 0pt))[132–135]], [Kék golyó (Blue Marble) #link((page: 176, x: 0pt, y: 0pt))[176], #link((page: 179, x: 0pt, y: 0pt))[179], #link((page: 181, x: 0pt, y: 0pt))[181]], [Kent, Sherman #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 69, x: 0pt, y: 0pt))[69–70], #link((page: 181, x: 0pt, y: 0pt))[181]], [Képkereső #link((page: 76, x: 0pt, y: 0pt))[76], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 191, x: 0pt, y: 0pt))[191]], [Kérdésfa #link((page: 44, x: 0pt, y: 0pt))[44], #link((page: 184, x: 0pt, y: 0pt))[184]], [Kolera #link((page: 148, x: 0pt, y: 0pt))[148], #link((page: 180, x: 0pt, y: 0pt))[180]], [Közérdekű adat #link((page: 13, x: 0pt, y: 0pt))[13], #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 156, x: 0pt, y: 0pt))[156–158], #link((page: 169, x: 0pt, y: 0pt))[169], #link((page: 184, x: 0pt, y: 0pt))[184], #link((page: 188, x: 0pt, y: 0pt))[188], #link((page: 198, x: 0pt, y: 0pt))[198]], [Köztesség #link((page: 184, x: 0pt, y: 0pt))[184]], [Lánchíd #link((page: 91, x: 0pt, y: 0pt))[91]], [Landsat #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 96, x: 0pt, y: 0pt))[96–97], #link((page: 99, x: 0pt, y: 0pt))[99], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 189, x: 0pt, y: 0pt))[189]], [Lenyomat #link((page: 50, x: 0pt, y: 0pt))[50–54], #link((page: 76, x: 0pt, y: 0pt))[76–78], #link((page: 117, x: 0pt, y: 0pt))[117], #link((page: 122, x: 0pt, y: 0pt))[122], #link((page: 161, x: 0pt, y: 0pt))[161], #link((page: 168, x: 0pt, y: 0pt))[168], #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 183, x: 0pt, y: 0pt))[183–184], #link((page: 187, x: 0pt, y: 0pt))[187], #link((page: 193, x: 0pt, y: 0pt))[193], #link((page: 199, x: 0pt, y: 0pt))[199]], [Lewis, Jeffrey #link((page: 144, x: 0pt, y: 0pt))[144]], [Loch Ness-i szörny #link((page: 171, x: 0pt, y: 0pt))[171], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 180, x: 0pt, y: 0pt))[180]], [Lóversenyfogadók #link((page: 173, x: 0pt, y: 0pt))[173]], [Mac-Mahon #link((page: 15, x: 0pt, y: 0pt))[15], #link((page: 20, x: 0pt, y: 0pt))[20]], [Mentés #link((page: 40, x: 0pt, y: 0pt))[40], #link((page: 43, x: 0pt, y: 0pt))[43], #link((page: 50, x: 0pt, y: 0pt))[50], #link((page: 52, x: 0pt, y: 0pt))[52–54], #link((page: 100, x: 0pt, y: 0pt))[100], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 138, x: 0pt, y: 0pt))[138], #link((page: 183, x: 0pt, y: 0pt))[183], #link((page: 191, x: 0pt, y: 0pt))[191], #link((page: 193, x: 0pt, y: 0pt))[193]], [Metaadat #link((page: 184, x: 0pt, y: 0pt))[184]], [Meteorológia #link((page: 62, x: 0pt, y: 0pt))[62], #link((page: 71, x: 0pt, y: 0pt))[71], #link((page: 87, x: 0pt, y: 0pt))[87], #link((page: 91, x: 0pt, y: 0pt))[91–92], #link((page: 146, x: 0pt, y: 0pt))[146], #link((page: 156, x: 0pt, y: 0pt))[156], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 189, x: 0pt, y: 0pt))[189–190]], [MH17 #link((page: 31, x: 0pt, y: 0pt))[31], #link((page: 125, x: 0pt, y: 0pt))[125–127], #link((page: 129, x: 0pt, y: 0pt))[129], #link((page: 131, x: 0pt, y: 0pt))[131], #link((page: 137, x: 0pt, y: 0pt))[137], #link((page: 181, x: 0pt, y: 0pt))[181–182], #link((page: 186, x: 0pt, y: 0pt))[186]], [Mikrofilm #link((page: 53, x: 0pt, y: 0pt))[53]], [Moltke, Helmuth von #link((page: 15, x: 0pt, y: 0pt))[15–16], #link((page: 20, x: 0pt, y: 0pt))[20], #link((page: 180, x: 0pt, y: 0pt))[180]], [Monet, Claude #link((page: 87, x: 0pt, y: 0pt))[87], #link((page: 89, x: 0pt, y: 0pt))[89], #link((page: 92, x: 0pt, y: 0pt))[92], #link((page: 180, x: 0pt, y: 0pt))[180]], [Moonrise #link((page: 85, x: 0pt, y: 0pt))[85]], [MTI, Távirati Iroda #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 154, x: 0pt, y: 0pt))[154], #link((page: 180, x: 0pt, y: 0pt))[180]], [Nadar #link((page: 94, x: 0pt, y: 0pt))[94]], [NATO #link((page: 11, x: 0pt, y: 0pt))[11–12], #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 181, x: 0pt, y: 0pt))[181]], [Névrendszer (DNS) #link((page: 111, x: 0pt, y: 0pt))[111], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 186, x: 0pt, y: 0pt))[186]], [Newcomb, Simon #link((page: 109, x: 0pt, y: 0pt))[109], #link((page: 180, x: 0pt, y: 0pt))[180]], [Niger #link((page: 57, x: 0pt, y: 0pt))[57]], [Oldalra olvasás #link((page: 59, x: 0pt, y: 0pt))[59], #link((page: 184, x: 0pt, y: 0pt))[184]], [Olson, Donald #link((page: 87, x: 0pt, y: 0pt))[87–88]], [OpenStreetMap #link((page: 151, x: 0pt, y: 0pt))[151], #link((page: 187, x: 0pt, y: 0pt))[187]], [Orvosok levelezőlistája (ProMED) #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 181, x: 0pt, y: 0pt))[181]], [OSA Archívum #link((page: 24, x: 0pt, y: 0pt))[24], #link((page: 155, x: 0pt, y: 0pt))[155], #link((page: 189, x: 0pt, y: 0pt))[189]], [Panamai iratok #link((page: 106, x: 0pt, y: 0pt))[106], #link((page: 110, x: 0pt, y: 0pt))[110], #link((page: 172, x: 0pt, y: 0pt))[172], #link((page: 181, x: 0pt, y: 0pt))[181]], [Pearl Harbor #link((page: 18, x: 0pt, y: 0pt))[18], #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 151, x: 0pt, y: 0pt))[151]], [Pentagon #link((page: 122, x: 0pt, y: 0pt))[122], #link((page: 124, x: 0pt, y: 0pt))[124], #link((page: 175, x: 0pt, y: 0pt))[175], #link((page: 182, x: 0pt, y: 0pt))[182]], [Pizza #link((page: 175, x: 0pt, y: 0pt))[175]], [Polgári Törvénykönyv #link((page: 35, x: 0pt, y: 0pt))[35], #link((page: 197, x: 0pt, y: 0pt))[197]], [Radarműhold #link((page: 28, x: 0pt, y: 0pt))[28], #link((page: 80, x: 0pt, y: 0pt))[80], #link((page: 96, x: 0pt, y: 0pt))[96], #link((page: 98, x: 0pt, y: 0pt))[98–99], #link((page: 102, x: 0pt, y: 0pt))[102], #link((page: 104, x: 0pt, y: 0pt))[104], #link((page: 144, x: 0pt, y: 0pt))[144], #link((page: 147, x: 0pt, y: 0pt))[147], #link((page: 181, x: 0pt, y: 0pt))[181], #link((page: 184, x: 0pt, y: 0pt))[184], #link((page: 187, x: 0pt, y: 0pt))[187]], [Rádiófigyelés #link((page: 19, x: 0pt, y: 0pt))[19], #link((page: 30, x: 0pt, y: 0pt))[30], #link((page: 154, x: 0pt, y: 0pt))[154], #link((page: 180, x: 0pt, y: 0pt))[180], #link((page: 186, x: 0pt, y: 0pt))[186]], [Rhosus #link((page: 138, x: 0pt, y: 0pt))[138–139]], [Ruser, Nathan #link((page: 46, x: 0pt, y: 0pt))[46]], [SARS #link((page: 150, x: 0pt, y: 0pt))[150], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 178, x: 0pt, y: 0pt))[178]], [Schmitt, Harrison #link((page: 177, x: 0pt, y: 0pt))[177]], [Sedan #link((page: 15, x: 0pt, y: 0pt))[15]], [Sentinel #link((page: 96, x: 0pt, y: 0pt))[96–97], #link((page: 99, x: 0pt, y: 0pt))[99], #link((page: 189, x: 0pt, y: 0pt))[189]], [SHA-256 #link((page: 51, x: 0pt, y: 0pt))[51], #link((page: 54, x: 0pt, y: 0pt))[54], #link((page: 161, x: 0pt, y: 0pt))[161], #link((page: 170, x: 0pt, y: 0pt))[170], #link((page: 187, x: 0pt, y: 0pt))[187], #link((page: 193, x: 0pt, y: 0pt))[193], #link((page: 199, x: 0pt, y: 0pt))[199]], [Sherlock Holmes #link((page: 64, x: 0pt, y: 0pt))[64], #link((page: 74, x: 0pt, y: 0pt))[74]], [Snow, John #link((page: 148, x: 0pt, y: 0pt))[148–149], #link((page: 153, x: 0pt, y: 0pt))[153], #link((page: 180, x: 0pt, y: 0pt))[180]], [SOCMINT #link((page: 187, x: 0pt, y: 0pt))[187]], [SRTM #link((page: 187, x: 0pt, y: 0pt))[187]], [Stevenson, Adlai #link((page: 25, x: 0pt, y: 0pt))[25]], [Strava #link((page: 46, x: 0pt, y: 0pt))[46], #link((page: 49, x: 0pt, y: 0pt))[49], #link((page: 181, x: 0pt, y: 0pt))[181]], [Sweeney, Latanya #link((page: 117, x: 0pt, y: 0pt))[117]], [Szabad Európa Rádió #link((page: 24, x: 0pt, y: 0pt))[24–25]], [Szankció #link((page: 101, x: 0pt, y: 0pt))[101], #link((page: 190, x: 0pt, y: 0pt))[190]], [Szuezi-csatorna #link((page: 100, x: 0pt, y: 0pt))[100]], [Takarás #link((page: 81, x: 0pt, y: 0pt))[81], #link((page: 84, x: 0pt, y: 0pt))[84], #link((page: 140, x: 0pt, y: 0pt))[140–141], #link((page: 185, x: 0pt, y: 0pt))[185]], [Tanúsítványnapló #link((page: 112, x: 0pt, y: 0pt))[112–113], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 185, x: 0pt, y: 0pt))[185], #link((page: 191, x: 0pt, y: 0pt))[191]], [Tapolcai-medence #link((page: 79, x: 0pt, y: 0pt))[79], #link((page: 165, x: 0pt, y: 0pt))[165]], [Tényleges tulajdonos #link((page: 36, x: 0pt, y: 0pt))[36], #link((page: 107, x: 0pt, y: 0pt))[107–108], #link((page: 185, x: 0pt, y: 0pt))[185]], [Tetlock, Philip #link((page: 66, x: 0pt, y: 0pt))[66–68]], [Titanic #link((page: 55, x: 0pt, y: 0pt))[55], #link((page: 57, x: 0pt, y: 0pt))[57]], [TLP, közlekedési lámpa #link((page: 48, x: 0pt, y: 0pt))[48–49], #link((page: 187, x: 0pt, y: 0pt))[187]], [Todd, Emmanuel #link((page: 23, x: 0pt, y: 0pt))[23–24], #link((page: 26, x: 0pt, y: 0pt))[26]], [Tripathi, Sunil #link((page: 37, x: 0pt, y: 0pt))[37], #link((page: 40, x: 0pt, y: 0pt))[40]], [Truman, Harry S. #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 23, x: 0pt, y: 0pt))[23], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 55, x: 0pt, y: 0pt))[55–56], #link((page: 180, x: 0pt, y: 0pt))[180]], [Tündérképek #link((page: 74, x: 0pt, y: 0pt))[74–75], #link((page: 78, x: 0pt, y: 0pt))[78], #link((page: 123, x: 0pt, y: 0pt))[123], #link((page: 173, x: 0pt, y: 0pt))[173], #link((page: 180, x: 0pt, y: 0pt))[180]], [Twitter #link((page: 119, x: 0pt, y: 0pt))[119–120], #link((page: 177, x: 0pt, y: 0pt))[177], #link((page: 179, x: 0pt, y: 0pt))[179]], [Vandenberg, Hoyt #link((page: 22, x: 0pt, y: 0pt))[22], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 180, x: 0pt, y: 0pt))[180]], [Visszhang #link((page: 9, x: 0pt, y: 0pt))[9], #link((page: 57, x: 0pt, y: 0pt))[57–58], #link((page: 162, x: 0pt, y: 0pt))[162], #link((page: 168, x: 0pt, y: 0pt))[168], #link((page: 185, x: 0pt, y: 0pt))[185]], [Wayback Machine #link((page: 52, x: 0pt, y: 0pt))[52]], [Webarchívum #link((page: 53, x: 0pt, y: 0pt))[53–54], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 191, x: 0pt, y: 0pt))[191]], [WHOIS, RDAP #link((page: 111, x: 0pt, y: 0pt))[111], #link((page: 115, x: 0pt, y: 0pt))[115], #link((page: 182, x: 0pt, y: 0pt))[182], #link((page: 187, x: 0pt, y: 0pt))[187]], [Wikipédia #link((page: 50, x: 0pt, y: 0pt))[50], #link((page: 60, x: 0pt, y: 0pt))[60–61], #link((page: 118, x: 0pt, y: 0pt))[118], #link((page: 163, x: 0pt, y: 0pt))[163], #link((page: 169, x: 0pt, y: 0pt))[169]], [Williams, Robert #link((page: 174, x: 0pt, y: 0pt))[174]], [Wohlstetter, Roberta #link((page: 66, x: 0pt, y: 0pt))[66]], [Yale #link((page: 21, x: 0pt, y: 0pt))[21], #link((page: 26, x: 0pt, y: 0pt))[26], #link((page: 172, x: 0pt, y: 0pt))[172], #link((page: 180, x: 0pt, y: 0pt))[180]], [Zajló adat, zaj #link((page: 66, x: 0pt, y: 0pt))[66], #link((page: 151, x: 0pt, y: 0pt))[151]], [Zaklatás #link((page: 118, x: 0pt, y: 0pt))[118], #link((page: 197, x: 0pt, y: 0pt))[197]],))
#pagebreak()
#csendes
#v(1fr)
#align(center)[#kor(0, petrol, d: 5mm) #h(3mm) #kor(1, arany, d: 5mm) #h(3mm) #kor(2, cinober, d: 5mm)
#v(2mm)
#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. Az ellenőrzés nem.]]
#v(1fr)