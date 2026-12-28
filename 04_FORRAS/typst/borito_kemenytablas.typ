#set page(width: 408.0mm, height: 282mm, margin: 0mm, fill: rgb("#1c2430"))
#set document(title: "Az OSINT könyve, borító", author: "Lizicska Péter Pál")
#set text(font: "Overpass", lang: "hu", fill: rgb("#fbfaf6"), hyphenate: false)
#set par(justify: false)
#place(top + left, dx: 214.0mm, box(width: 194mm, height: 282mm, clip: true, image("/01_BORITO_ELOZEK/boritokep_behajtassal.jpg", width: 194mm, height: 282mm)))
#place(top + left, dx: 214.0mm, rect(width: 194mm, height: 121mm, fill: gradient.linear((rgb("#1c2430f6"), 0%), (rgb("#1c2430e2"), 66%), (rgb("#1c2430b4"), 88%), (rgb("#1c243000"), 100%), angle: 90deg)))
#place(top + left, dx: 214.0mm, dy: 18mm, image("/01_BORITO_ELOZEK/borito_meres.svg", width: 176mm))
#place(top + left, dx: 238.0mm, dy: 33mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 238.0mm, dy: 47mm, par(leading: 5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 60pt, weight: 800)[Az OSINT\ könyve]))
#place(top + left, dx: 238.0mm, dy: 95mm, par(leading: 2.6mm, text(size: 15pt, weight: 500)[Hogyan lesz nyilvános adatból \ igazolható tudás]))
#place(top + left, dx: 36mm, dy: 42mm, block(width: 130mm)[
  #text(size: 21pt, weight: 800, fill: rgb("#bd8a14").lighten(25%))[Mindenki láthatja. \ De ki nézi meg?]
  #v(5mm)
  #set text(font: "Literata", size: 11pt)
  #set par(leading: 0.74em, spacing: 1.2em)
  Egy hegygerinc, két épület, egy árnyék. Ennyi látszott abból a kameruni felvételből, amelyet bárki megnézhetett, a helyét mégsem tudta senki. Aki a gerincet a térképhez mérte, az árnyékot a Nap járásához, megtalálta a helyet, és jó két hétre szűkítette a dátumot.

Ez a könyv arról szól, hogyan lesz nyilvános adatból igazolható tudás: a százötven évvel ezelőtti napilapoktól a műholdképekig, a hajók jeladóitól a cégjegyzékig. Megmutatja, mit szabad, mit nem, hogyan kell menteni, mérni, kételkedni, és leírni azt is, amit nem tudunk.

Harminchárom fejezet, a végükön számozott tételek: mi biztos, mi valószínű, mi nyitott. Külön rész szól valódi esetekről, a magyar nyílt forrásokról, tizenkét megoldható feladatról és húsz makacs tévhitről.
])
#place(top + left, dx: 36mm, dy: 202mm, text(size: 11pt, weight: 500)[A címlapon a torony 36 méter magas, az árnyéka 72,9. \ Hány óra van?])
#place(top + left, dx: 36mm, dy: 219mm, image("/01_BORITO_ELOZEK/sav.svg", width: 130mm))
#place(top + left, dx: 36mm, dy: 242mm, text(size: 10pt)[Forráskritika #h(3mm) Helymeghatározás #h(3mm) Elemzés #h(3mm) Minősítés: doktrína])
#place(top + left, dx: 194mm, dy: 0mm, box(width: 20.0mm, height: 282mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 212mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[Az OSINT könyve] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
