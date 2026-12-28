"""Borítók (puha, keménytáblás), előzékek, részelválasztó és fejezetsávok. borito.py [oldalszám]"""

import io
import math
import os
import sys

import numpy as np
import typst
from PIL import Image

import ter
from domborzat import ablak, helyek, rajzol
from elemzo import ALCIM, CIM, RESZEK, SZERZO, lenyomatok
from nap import arnyek, fejezetjel
from svg import ARANY, CINOBER, HCINOBER, HPETROL, PAPIR, PETROL, TINTA, S

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
KI = GY + "/01_BORITO_ELOZEK"
PAPIRVASTAG = 0.12  # mm egy lapra, 115 g-os matt műnyomó
NF = 33
RSZIN = ["#0f6468", "#a63a15", "#5a4a9c", "#80600f", "#1c2430"]
HAT = [
    "Egy hegygerinc, két épület, egy árnyék. Ennyi látszott abból a kameruni felvételből, amelyet bárki megnézhetett, a helyét mégsem tudta senki. Aki a gerincet a térképhez mérte, az árnyékot a Nap járásához, megtalálta a helyet, és jó két hétre szűkítette a dátumot.",
    "Ez a könyv arról szól, hogyan lesz nyilvános adatból igazolható tudás: a százötven évvel ezelőtti napilapoktól a műholdképekig, a hajók jeladóitól a cégjegyzékig. Megmutatja, mit szabad, mit nem, hogyan kell menteni, mérni, kételkedni, és leírni azt is, amit nem tudunk.",
    "Harminchárom fejezet, a végükön számozott tételek: mi biztos, mi valószínű, mi nyitott. Külön rész szól valódi esetekről, a magyar nyílt forrásokról, tizenkét megoldható feladatról és húsz makacs tévhitről.",
]


def hej(P):
    """Konvex burok."""
    P = sorted(set(P))
    if len(P) < 3:
        return P

    def fel(L):
        ki = []
        for p in L:
            while len(ki) > 1 and (ki[-1][0] - ki[-2][0]) * (p[1] - ki[-2][1]) - (ki[-1][1] - ki[-2][1]) * (p[0] - ki[-2][0]) <= 0:
                ki.pop()
            ki.append(p)
        return ki[:-1]

    return fel(P) + fel(P[::-1])


def torony(s, x, y, i, a=3.6, h=3.7, hegy=5.0, arny="#0b0f15", op=0.62, teto=PAPIR):
    """Felülnézeti torony a fejezet órájának számított árnyékával; észak fölfelé."""
    _, az, mag = fejezetjel(i, NF)
    ex, ny = arnyek(az, mag)
    q = a / 2
    alap = [(-q, -q), (q, -q), (q, q), (-q, q)]
    P = hej(alap + [(u + ex * h, v - ny * h) for u, v in alap] + [(ex * hegy, -ny * hegy)])
    s.poly([(x + u, y + v) for u, v in P], arny, op=op)
    r = math.radians(az)
    for (u, v), (w, z), irany in ((alap[0], alap[1], 0), (alap[1], alap[2], 90), (alap[2], alap[3], 180), (alap[3], alap[0], 270)):
        feny = max(0, math.cos(r - math.radians(irany)))
        s.poly([(x + u, y + v), (x + w, y + z), (x, y)], teto, op=round(0.52 + 0.48 * feny, 2))


def savok():
    os.makedirs(KI + "/sav", exist_ok=True)
    H = helyek(NF)
    for i in range(1, NF + 1):
        r = max(k for k, x in enumerate(RESZEK) if x[2] <= i)
        s = S(176, 58, RSZIN[r])
        s.kivag(0, 0, 176, 58)
        z = ablak(H[i - 1][1], H[i - 1][2], 8.8, 2.9, 1, 4)
        rajzol(s, z, 0, 0, 176, 58, 10, 106, op=0.26, lw=0.16, foop=0.4)
        torony(s, 118, 31, i)
        s.vege()
        s.ment(f"{KI}/sav/fej_{i:02d}.svg")


def minta():
    s = S(176, 246)
    s.kivag(0, 0, 176, 246)
    rajzol(s, ablak(46.835, 17.475, 8.8, 12.3, 1, 5), 0, 0, 176, 246, 10, 106, op=0.22, lw=0.2, foop=0.32)
    s.vege()
    s.ment(KI + "/minta_resz.svg")


def elozek():
    """Első előzék: a Tapolcai-medence szintvonalai 1 : 50 000 méretarányban, felirat nélkül."""
    s = S(346, 246, PETROL)
    s.kivag(0, 0, 346, 246)
    rajzol(s, ablak(46.835, 17.47, 17.3, 12.3, 1, 3), 0, 0, 346, 246, 10, 106, szin=HPETROL, op=0.6, lw=0.16, foop=0.85)
    s.vege()
    s.ment(KI + "/elozek_elso.svg")


def elozek2():
    """Hátsó előzék: a harminchárom fejezet lenyomata, fejezetenként 16 × 16 négyzet. Felenként hat hasáb, a hajtás üres."""
    s = S(346, 246, HCINOBER)
    L = [h for _, h in lenyomatok()]
    a, koz = 1.24, 5.2
    fel = 6 * 16 * a + 5 * koz
    y0 = (246 - 3 * 16 * a - 2 * 12) / 2 - 2
    for i, h in enumerate(L):
        o = i % 12
        x, y = 3 + (170 - fel) / 2 + (o % 6) * (16 * a + koz) + (170 if o > 5 else 0), y0 + (i // 12) * (16 * a + 12)
        b = bin(int(h, 16))[2:].zfill(256)
        d = "".join(f"M{x + (k % 16) * a:.2f} {y + (k // 16) * a:.2f}h{a}v{a}h-{a}z" for k, c in enumerate(b) if c == "1")
        s.path(d, CINOBER)
        s.txt(x, y + 16 * a + 4, f"{i + 1:02d}  {h[:8]}", 7, "K", szin="#7d2b10")
    s.ment(KI + "/elozek_hatso.svg")


def meres():
    """A borítóképre rajzolt mérés. A kép és ez a rajz is 1 : 1000, a tér origója a közepén van."""
    s = S(176, 246)

    def f(x, y):
        return 88 + x, 123 - y

    def vonal(a, b, lw, dash=None):
        s.line(*f(*a), *f(*b), "#14100c", lw + 0.5, op=0.45)
        s.line(*f(*a), *f(*b), PAPIR, lw, dash)

    def ir(a, t, sz, al="c", rot=0):
        s.txt(*f(*a), t, sz, "B", al, PAPIR, rot, "#2b251f")

    tx, ty_, _, _, mag = ter.TORONY
    az = math.radians(ter.AZ + 180)
    u, n = (math.sin(az), math.cos(az)), (-math.cos(az), math.sin(az))
    hossz = mag / math.tan(math.radians(ter.MAG))

    def q(k, d):
        """A torony lábától az árnyék mentén k, rá merőlegesen d méter."""
        return tx + u[0] * k + n[0] * d, ty_ + u[1] * k + n[1] * d

    for k in (0, hossz):
        vonal(q(k, 1.0 if k else 5.0), q(k, 7.6), 0.28)
    vonal(q(0, 6.4), q(hossz, 6.4), 0.4)
    ir(q(hossz * 0.79, 7.9), f"{hossz:.1f} m".replace(".", ","), 11, rot=-math.degrees(math.atan2(u[1], u[0])))
    s.circ(*f(tx, ty_), 1.1, None, PAPIR, 0.35)
    vonal((tx - 1.1, ty_), (tx - 7.4, ty_), 0.28)
    ir((tx - 8.4, ty_ - 1.35), f"{mag:.0f} m", 11, "r")
    vonal((3, -62.5), (23, -62.5), 0.4)
    for x in (3, 23):
        vonal((x, -61.5), (x, -63.5), 0.28)
    ir((13, -60.6), "20 m", 9)
    x, y = f(33, -63.5)
    s.nyil(x, y, x, y - 9, PAPIR, 0.5, 2.8)
    ir((33, -52.9), "É", 11)
    s.ment(KI + "/borito_meres.svg")


def merteskep():
    """A mérővonalas borítókép egyetlen képként, a képernyős változathoz."""
    p = f"{GY}/04_FORRAS/typst/borito_mert.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(
            '#set page(width: 176mm, height: 246mm, margin: 0mm)\n#place(image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))\n#place(image("/01_BORITO_ELOZEK/borito_meres.svg", width: 176mm))'
        )
    k = Image.open(io.BytesIO(typst.compile(p, root=GY, format="png", ppi=254))).convert("RGB")
    k.save(KI + "/boritokep_meressel.jpg", quality=90)


def tukorkep():
    """A keménytáblás kötés behajtására a kép tükrözött széle kerül, a táblán a méretarány 1 : 1000 marad."""
    k = np.asarray(Image.open(GY + "/03_KEPEK_RENDEREK/kesz/boritokep.jpg").convert("RGB"))
    Image.fromarray(np.pad(k, ((180, 180), (0, 180), (0, 0)), mode="reflect")).save(GY + "/01_BORITO_ELOZEK/boritokep_behajtassal.jpg", quality=90)


def ty(t):
    return t.replace("'", "’")


def borito(nev, w, h, ger, kif, perem=0.0):
    """w x h: egy tábla mérete, ger: gerinc, kif: kifutó vagy behajtás. A kép közepe 88 (puha: 86,5) mm-re van a gerinctől."""
    W, H = 2 * w + ger + 2 * kif, h + 2 * kif
    ex = kif + w + ger
    if perem:
        kep = f'image("/01_BORITO_ELOZEK/boritokep_behajtassal.jpg", width: {w + kif}mm, height: {H}mm)'
        jel = f"dx: {ex}mm, dy: {kif}mm"
    else:
        kep = f'image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: {w + kif}mm, height: {H}mm, fit: "cover")'
        jel = f"dx: {ex - 1.5}mm, dy: 0mm"
    t = f"""#set page(width: {W}mm, height: {H}mm, margin: 0mm, fill: rgb("{TINTA}"))
#set document(title: "{CIM}, borító", author: "{SZERZO}")
#set text(font: "Overpass", lang: "hu", fill: rgb("{PAPIR}"), hyphenate: false)
#set par(justify: false)
#place(top + left, dx: {ex}mm, box(width: {w + kif}mm, height: {H}mm, clip: true, {kep}))
#place(top + left, dx: {ex}mm, rect(width: {w + kif}mm, height: {kif + 103}mm, fill: gradient.linear((rgb("#1c2430f6"), 0%), (rgb("#1c2430e2"), 66%), (rgb("#1c2430b4"), 88%), (rgb("#1c243000"), 100%), angle: 90deg)))
#place(top + left, {jel}, image("/01_BORITO_ELOZEK/borito_meres.svg", width: 176mm))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 15}mm, text(size: 14pt, weight: 500)[{SZERZO}])
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 29}mm, par(leading: 5mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 60pt, weight: 800)[Az OSINT\\ könyve]))
#place(top + left, dx: {ex + perem + 16}mm, dy: {kif + 77}mm, par(leading: 2.6mm, text(size: 15pt, weight: 500)[{ALCIM.replace(" igazolható", " \\ igazolható")}]))
#place(top + left, dx: {kif + 18}mm, dy: {kif + 24}mm, block(width: {w - 38 - perem}mm)[
  #text(size: 21pt, weight: 800, fill: rgb("{ARANY}").lighten(25%))[Mindenki láthatja. \\ De ki nézi meg?]
  #v(5mm)
  #set text(font: "Literata", size: 11pt)
  #set par(leading: 0.74em, spacing: 1.2em)
  {(chr(10) * 2).join(ty(x) for x in HAT)}
])
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 62}mm, text(size: 11pt, weight: 500)[A címlapon a torony 36 méter magas, az árnyéka 72,9. \\ Hány óra van?])
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 45}mm, image("/01_BORITO_ELOZEK/sav.svg", width: {w - 38 - perem}mm))
#place(top + left, dx: {kif + 18}mm, dy: {kif + h - 22}mm, text(size: 10pt)[Forráskritika #h(3mm) Helymeghatározás #h(3mm) Elemzés #h(3mm) Minősítés: doktrína])
"""
    if ger >= 7:
        t += f"""#place(top + left, dx: {kif + w}mm, dy: 0mm, box(width: {ger}mm, height: {H}mm, align(center + horizon, rotate(90deg, reflow: true, box(width: {h - 34}mm)[#set align(horizon)
#text(size: {min(17, ger * 1.5):.1f}pt, weight: 800)[{CIM}] #h(1fr) #text(size: {min(12, ger):.1f}pt)[{SZERZO}]]))))
"""
    p = f"{GY}/04_FORRAS/typst/{nev}.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=f"{KI}/{nev}.pdf", root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def sav():
    """Hátlapi sáv: ugyanaz a torony a könyv tizenegy órájában."""
    s = S(132, 17)
    for k in range(11):
        torony(s, 6 + k * 12, 8.5, 5 + round(k * 2.4), 2.6, 2.8, 3.8, arny=ARANY, op=0.85)
    s.ment(KI + "/sav.svg")


def elozekpdf():
    for n in ("elozek_elso", "elozek_hatso"):
        p = f"{GY}/04_FORRAS/typst/{n}.typ"
        with open(p, "w", encoding="utf-8") as f:
            f.write(
                f'#set document(title: "{CIM}, előzék", author: "{SZERZO}")\n#set page(width: 346mm, height: 246mm, margin: 0mm, fill: rgb("{PETROL if n.endswith("elso") else HCINOBER}"))\n#image("/01_BORITO_ELOZEK/{n}.svg", width: 346mm)'
            )
        typst.compile(p, output=f"{KI}/{n}.pdf", root=GY)


def main(n):
    minta()
    sav()
    savok()
    elozek()
    elozek2()
    elozekpdf()
    meres()
    merteskep()
    tukorkep()
    ger = math.ceil(n / 2 * PAPIRVASTAG * 2) / 2 + 0.5
    borito("borito_puha", 170, 240, ger, 3)
    # keménytáblás: 3 mm-rel nagyobb tábla, 2,5 mm lemez, 8 mm nyílás, 18 mm behajtás
    borito("borito_kemenytablas", 176, 246, ger + 6, 18, 8)
    print("gerinc:", ger, "mm; keménytáblás gerinc:", ger + 6, "mm")


if __name__ == "__main__":
    main(int(sys.argv[1]) if len(sys.argv) > 1 else 200)
