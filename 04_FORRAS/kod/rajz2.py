"""A könyv rajzai, második fele (eszközök, esetek, gyakorlat). A rajz.py hívja."""

import base64
import csv
import io
import json
import math
import os
import zipfile
from collections import Counter
from datetime import UTC, datetime, timedelta
from functools import cache

from PIL import Image, ImageEnhance, ImageOps

from domborzat import ablak, latohatar, rajzol
from nap import BP, arnyek, fejezetjel, nap
from svg import ARANY, CINOBER, HARANY, HCINOBER, HOMOK, HPETROL, KO, LILA, PAPIR, PETROL, SZURKE, TINTA, S
from terkepek import Terkep

ITT = os.path.dirname(os.path.abspath(__file__))
ADAT = os.path.join(ITT, "../../05_KUTATAS/adat")
SCIN = "#94330f"  # szöveghez sötétebb cinóber
SPET = "#0a4a4d"


def sorok(s, x, y, L, sz=8, f="R", al="l", szin=TINTA, sk=1.24, halo=None):
    for i, q in enumerate(L):
        s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin, halo=halo)


def gorbe(s, P, szin, lw=0.7, dash=None, op=1):
    s.path("M" + "L".join(f"{x:.2f} {y:.2f}" for x, y in P), None, szin, lw, dash, op)


def ora(perc):
    return f"{int(perc // 60)}:{int(perc % 60):02d}"


# ---------- 15. fejezet ----------
CSUCS = {
    "Badacsony": (46.8028, 17.4961),
    "Gulács": (46.8283, 17.5025),
    "Tóti-hegy": (46.8361, 17.5214),
    "Szent György-hegy": (46.8417, 17.4483),
    "Csobánc": (46.8711, 17.5042),
    "Szigliget": (46.7958, 17.4397),
}


def irany(a, b):
    """Azimut (fok) és távolság (km) két (lat, lon) pont közt, kis távolságon."""
    k = math.cos(math.radians((a[0] + b[0]) / 2))
    e, n = (b[1] - a[1]) * 111.32 * k, (b[0] - a[0]) * 111.2
    return math.degrees(math.atan2(e, n)) % 360, math.hypot(e, n)


HALAP = (46.9272, 17.4567)


@cache
def proba():
    """A gerincproba.py eredménye: a fénykép gerince és a legjobb hely."""
    with open(f"{ADAT}/gerincproba.json", encoding="utf-8") as f:
        return json.load(f)


def gerinc():
    """Fölül a fénykép sávja, alatta a képről leolvasott és a térképből számított gerinc."""
    d = proba()
    e, la, lo, (a0, sk, (c0, c1, c2)) = d["legjobb"][0]
    s = S(126, 66)
    k = 126 / 1800
    im = Image.open(f"{FOTO}/tapolcai.jpg").convert("RGB").crop((0, 205, 1800, 415))
    beagy(s, im, 0, 0, 126, 210 * k)
    A, h, _ = latohatar(la, lo, 3, a0 - 1, a0 + 1800 / sk + 1, 0.05, 700, 40000)
    y0, v = 55, 3.1  # a magasságot háromszorosára nyújtjuk

    def Y(y):
        return y0 + (y - 312) * k * v

    P = [((a - a0) * sk * k, Y(c0 + c1 * (a - a0) * sk / 1000 - c2 * q)) for a, q in zip(A, h, strict=True)]
    P = [q for q in P if -0.2 <= q[0] <= 126.2]
    s.poly([(0, y0 + 5), *P, (126, y0 + 5)], HPETROL)
    gorbe(s, P, PETROL, 0.7)
    for x, y in zip(d["xs"], d["ys"], strict=True):
        s.circ(x * k, Y(y), 0.55, CINOBER)
    for n, (pa, po) in CSUCS.items():
        a, t = irany((la, lo), (pa, po))
        x = (a - a0) * sk * k
        if not 4 < x < 122 or n == "Szigliget":
            continue
        fel = {"Tóti-hegy": 34.5, "Gulács": 34.5, "Csobánc": 28, "Badacsony": 28, "Szent György-hegy": 28}[n]
        i = min(range(len(P)), key=lambda q: abs(P[q][0] - x))
        s.line(x, fel + 1.4, x, P[i][1] - 1.2, TINTA, 0.25)
        s.txt(x, fel - 3.6, n, 8.4, "B", "c")
        s.txt(x, fel, f"{a:.0f}°, {t:.1f} km".replace(".", ","), 7.8, "R", "c", SZURKE)
    s.path("M2 64h6", None, PETROL, 0.8)
    s.txt(9.6, 65, "a térképből számított gerinc", 8.2, "M")
    s.circ(63, 64, 0.8, CINOBER)
    s.txt(65.4, 65, "a fényképről leolvasott gerinc", 8.2, "M")
    return s


def metszes():
    """Hátrametszés és egyezés: melyik helyről milyen jól illik a látóhatár a képre."""
    s = S(126, 118)
    la0, lo0, kw, kh = 46.8635, 17.485, 18.2, 18.2 * 118 / 126
    s.kivag(0, 0, 126, 118)
    s.rect(0, 0, 126, 118, "#f1efe6")
    rajzol(s, ablak(la0, lo0, kw, kh, 1, 4), 0, 0, 126, 118, 20, 106, "#a39f8e", 0.16, 1)
    k = 126 / kw

    def P(la, lo):
        return 63 + (lo - lo0) * 111.32 * math.cos(math.radians(la0)) * k, 59 - (la - la0) * 111.2 * k

    d = proba()
    _, la, lo, _ = d["legjobb"][0]
    H = P(la, lo)
    for e, a, o in d["elso"]:
        x, y = P(a, o)
        s.circ(x, y, min(3.1, 6.6 / e), PETROL, op=0.85 if e < 3 else 0.42)
    L = ["Szent György-hegy", "Badacsony", "Csobánc"]
    for n in L:
        x, y = P(*CSUCS[n])
        s.line(x + (x - H[0]) * 0.06, y + (y - H[1]) * 0.06, H[0] - (x - H[0]) * 0.05, H[1] - (y - H[1]) * 0.05, CINOBER, 0.7)
    az = {n: irany((la, lo), CSUCS[n])[0] for n in L}
    for a, b, r in (("Csobánc", "Badacsony", 23), ("Badacsony", "Szent György-hegy", 28)):
        p, q = math.radians(az[a]), math.radians(az[b])
        Q = [(H[0] + r * math.sin(p + (q - p) * i / 12), H[1] - r * math.cos(p + (q - p) * i / 12)) for i in range(13)]
        gorbe(s, Q, TINTA, 0.6)
        m = Q[6]
        s.txt(m[0] + (2 if a == "Csobánc" else -1), m[1] + 4.6, f"{az[b] - az[a]:.0f}°", 9, "KB", "c", halo="#f1efe6")
    for n, (pa, po) in CSUCS.items():
        x, y = P(pa, po)
        s.poly([(x, y - 1.7), (x + 1.5, y + 1), (x - 1.5, y + 1)], TINTA)
        s.txt(x + (2.4 if n != "Szent György-hegy" else -2.4), y + 1, n, 8.4, "M", "l" if n != "Szent György-hegy" else "r", halo="#f1efe6")
    s.circ(*H, 1.8, CINOBER, PAPIR, 0.5)
    s.txt(H[0] + 4.4, H[1] - 2.2, "a legjobb egyezés", 9, "B", szin=SCIN, halo="#f1efe6")
    s.line(6, 113, 6 + 2 * k, 113, TINTA, 0.5)
    s.txt(6 + k, 111.6, "2 km", 8, "R", "c", halo="#f1efe6")
    s.vege()
    s.rect(0.15, 0.15, 125.7, 117.7, None, KO, 0.3)
    return s


# ---------- 16. fejezet ----------
def napjaras():
    """A Nap útja Budapesten három napon."""
    s = S(126, 84)
    x0, x1, y0, y1 = 11, 124, 74, 5

    def X(a):
        return x0 + (x1 - x0) * (a - 45) / 270

    def Y(h):
        return y0 - (y0 - y1) * h / 70

    for h in range(0, 71, 10):
        s.line(x0, Y(h), x1, Y(h), KO, 0.2)
        s.txt(x0 - 1.4, Y(h) + 1, f"{h}°", 7.6, "K", "r", SZURKE)
    for a, n in ((90, "kelet"), (135, "DK"), (180, "dél"), (225, "DNy"), (270, "nyugat")):
        s.line(X(a), y0, X(a), y0 + 1.4, SZURKE, 0.3)
        s.txt(X(a), y0 + 5, f"{a}°", 7.6, "K", "c", SZURKE)
        s.txt(X(a), y0 + 8.8, n, 8, "R", "c")
    for (ev, ho, na), c, n, el in (((2026, 6, 21), CINOBER, "június 21.", 2), ((2026, 9, 23), ARANY, "szeptember 23.", 2), ((2026, 12, 21), PETROL, "december 21.", 1)):
        P = []
        for m in range(0, 1440, 4):
            t = datetime(ev, ho, na, tzinfo=UTC) + timedelta(minutes=m)
            a, h = nap(*BP, t)
            if h > 0 and 45 <= a <= 315:
                P.append((X(a), Y(h)))
        gorbe(s, P, c, 0.9)
        for o in range(24):
            a, h = nap(*BP, datetime(ev, ho, na, o, tzinfo=UTC))
            if h > 0.5 and 45 < a < 315:
                s.circ(X(a), Y(h), 1.0, c, PAPIR, 0.3)
                if (o + el) % 2 == 0 or ho == 12:
                    s.txt(X(a), Y(h) - 2, str(o + el), 7.6, "K", "c", "#3c4553", halo=PAPIR)
        a, h = nap(*BP, datetime(ev, ho, na, 10, 40, tzinfo=UTC))
        s.txt(X(180), Y(h) + 7.4, n, 9, "B", "c")
    s.line(x0, y0, x1, y0, TINTA, 0.35)
    return s


def arnyekgeo():
    s = S(126, 56)
    g, y = 34, 48
    h = 30
    L = h / math.tan(math.radians(g))
    x = 72
    s.line(4, y, 122, y, TINTA, 0.4)
    s.rect(x - 1, y - h, 2, h, PETROL)
    s.path(f"M{x} {y}L{x - L:.2f} {y}", None, TINTA, 1.6)
    nx = x - L + (y - 5.4) / math.tan(math.radians(g))  # a Nap a csúcson átmenő sugáron ül
    s.line(x - L, y, nx, 5.4, ARANY, 0.6, "2 1.4")
    q = math.radians(g)
    s.path(f"M{x - L + 13} {y}A13 13 0 0 0 {x - L + 13 * math.cos(q):.2f} {y - 13 * math.sin(q):.2f}", None, CINOBER, 0.7)
    s.txt(x - L + 15, y - 3.4, "h", 10, "SI", szin=SCIN)
    s.txt(x + 3, y - h / 2 + 1, "magasság: 6,0 m", 9, "B", szin=SPET)
    s.txt(x - L / 2, y + 5.4, "árnyék: 8,9 m", 9, "B", "c")
    s.circ(nx, 5.4, 3.4, ARANY)
    s.txt(4, 9, "tg h = magasság : árnyék = 6,0 : 8,9", 9.4, "M")
    s.txt(4, 15, "h = 34°, ennyire van fönt a Nap", 9.4, "B", szin=SCIN)
    return s


def monet():
    s = S(126, 47)
    L = [(19, "a Nap iránya és a dagály", "így állhatott"), (6, "az időjárási naplók", "tiszta, párás hajnal"), (2, "a keleti szél", "a füst dőlése"), (1, "az évszám a képen", "a legvalószínűbb")]
    x = 0
    W = [46, 30, 25, 22]
    for (n, a, b), w in zip(L, W, strict=True):
        s.txt(x, 9, str(n), 20, "KB", szin=PETROL if n > 1 else SCIN)
        for i in range(n):
            s.circ(x + 1.6 + (i % 10) * 4.1, 16 + (i // 10) * 4.4, 1.5, PETROL if n > 1 else CINOBER)
        y = s.tor(x, 28, a, w - 3, 8.8, "B")
        s.tor(x, y + 0.6, b, w - 3, 8)
        x += w + 1
    return s


# ---------- 18. fejezet ----------
def aisjel():
    s = S(126, 80)
    s.rect(0, 46, 126, 7, HPETROL)
    s.path("M8 44h26l-3 6h-20z", PETROL)
    s.rect(13, 38, 8, 6, PETROL)
    s.line(17, 38, 17, 31, PETROL, 0.7)
    for r in (4, 7, 10):
        s.path(f"M{17 - r * 0.7:.2f} {31 - r * 0.7:.2f}A{r} {r} 0 0 1 {17 + r * 0.7:.2f} {31 - r * 0.7:.2f}", None, CINOBER, 0.5)
    s.rect(58, 4, 7, 5, SZURKE)
    s.rect(49, 5.2, 8, 2.6, LILA)
    s.rect(66, 5.2, 8, 2.6, LILA)
    s.txt(77, 8, "műhold: nyílt óceánon is hallja,", 8.4, "M")
    s.txt(77, 12, "de sűrű forgalomban összekeveri", 8.4, "M")
    s.path("M104 53V33h3v20z", TINTA)
    s.txt(122, 27, "parti vevő: legföljebb 74 km körül", 8.4, "M", "r")
    s.line(22, 27, 55, 9, CINOBER, 0.5, "1.6 1.2")
    s.line(26, 32, 102, 36, CINOBER, 0.5, "1.6 1.2")
    s.path("M66 45h20l-2.4 5h-15.4z", SZURKE)
    s.line(26, 34, 70, 44, CINOBER, 0.5, "1.6 1.2")
    s.txt(70, 57.4, "másik hajó", 8.2, "R")
    s.txt(8, 57.4, "adó", 8.2, "R")
    s.rect(0, 62, 60, 17, HPETROL, r=0.8)
    s.txt(3, 67, "magától kerül bele", 8.8, "B")
    s.tor(3, 71.4, "hely, sebesség, irány, idő, a műholdas helymeghatározóból", 55, 8.2)
    s.rect(66, 62, 60, 17, HCINOBER, r=0.8)
    s.txt(69, 67, "ember írja be", 8.8, "B")
    s.tor(69, 71.4, "név, hívójel, úti cél, merülés, állapot; elírható, meghamisítható", 55, 8.2)
    return s


@cache
def gepek():
    with open(f"{ADAT}/adsb.json", encoding="utf-8") as f:
        d = json.load(f)
    return datetime.fromtimestamp(d["now"] / 1000, UTC), [q for q in d["ac"] if "lat" in q and "track" in q and isinstance(q.get("alt_baro"), (int, float))]


def adsb():
    t = Terkep(-345, 235, 690, 84, (19.4, 47.2), viz="#f6f4ec")
    t.reteg("ne_10m_hatar.json", None, "#a8a290", 0.35)
    t.reteg("ne_10m_folyo.json", None, HPETROL, 0.35)
    s = t.s
    ido, G = gepek()
    n = 0
    for q in G:
        x, y = t.p(q["lon"], q["lat"])
        if not (3 < x < 123 and 3 < y < 81):
            continue
        n += 1
        h = q["alt_baro"] * 0.3048
        c = PETROL if h > 9000 else ARANY if h > 3000 else CINOBER
        a = math.radians(q["track"])
        r = 2.1

        def f(u, v, x=x, y=y, a=a, r=r):
            return x + r * (u * math.cos(a) + v * math.sin(a)), y + r * (u * math.sin(a) - v * math.cos(a))

        s.poly([f(0, 1.1), f(0.62, -0.8), f(0, -0.42), f(-0.62, -0.8)], c, PAPIR, 0.18)
    for nev, lo, la, al in (
        ("Budapest", 19.04, 47.5, "l"),
        ("Bécs", 16.37, 48.21, "l"),
        ("Pozsony", 17.11, 48.15, "l"),
        ("Zágráb", 15.98, 45.81, "l"),
        ("Belgrád", 20.46, 44.8, "l"),
        ("Kassa", 21.26, 48.72, "l"),
        ("Temesvár", 21.23, 45.75, "l"),
        ("Szeged", 20.15, 46.25, "l"),
    ):
        x, y = t.p(lo, la)
        if 2 < x < 118 and 3 < y < 82:
            s.circ(x, y, 0.7, TINTA)
            s.txt(x + 1.6, y + 1, nev, 8, "M", al, halo="#f6f4ec")
    s.vege()
    x = 1
    s.h = 91
    for c, q in ((PETROL, "9000 méter fölött"), (ARANY, "3000 és 9000 közt"), (CINOBER, "3000 alatt")):
        s.poly([(x + 1.2, 86.4), (x + 2.2, 89.4), (x + 1.2, 88.8), (x + 0.2, 89.4)], c)
        x += 4 + s.txt(x + 4, 89.2, q, 8.2, "M") + 5
    s.txt(126, 89.2, f"{n} gép", 8.4, "KB", "r")
    s.rect(0.15, 0.15, 125.7, 83.7, None, KO, 0.3)
    return s


# ---------- 19. fejezet ----------
def ceghalo():
    """Kitalált tulajdonosi háló: ki áll a végén, és mennyi az övé."""
    s = S(126, 92)

    def cs(x, y, w, a, b, f, sz=TINTA, h=11):
        s.rect(x - w / 2, y - h / 2, w, h, f, r=1)
        s.txt(x, y - 0.6 if b else y + 1.1, a, 8.8, "B", "c", sz)
        if b:
            s.txt(x, y + 3.2, b, 7.6, "R", "c", sz)

    E = [
        ((24, 14), (24, 38), "100%"),
        ((24, 38), (46, 64), "60%"),
        ((104, 14), (104, 38), "50%"),
        ((62, 14), (66, 38), "100%"),
        ((104, 38), (86, 64), "50%"),
        ((66, 38), (52, 64), "40%"),
        ((66, 38), (104, 38), "50%"),
        ((46, 64), (63, 86), "80%"),
        ((86, 64), (63, 86), "20%"),
    ]
    for (x0, y0), (x1, y1), t in E:
        s.nyil(x0 + (13 if y0 == y1 else 0), y0 + (0 if y0 == y1 else 5.6), x1 - (14 if y0 == y1 else 0), y1 - (0 if y0 == y1 else 5.8), SZURKE, 0.45, 2)
        s.txt((x0 + x1) / 2 + (1.6 if y0 != y1 else -4), (y0 + y1) / 2 + (0.8 if y0 != y1 else -1.6), t, 8.4, "KB", halo=PAPIR)
    cs(24, 14, 34, "Kovács A.", "magánszemély", HARANY)
    cs(62, 14, 34, "Kovács B.", "magánszemély", HARANY)
    cs(104, 14, 34, "névtelen", "bizalmi vagyonkezelő", HCINOBER)
    cs(24, 38, 34, "Alfa Kft.", "budapesti székhely", HPETROL)
    cs(66, 38, 26, "Béta Kft.", "", HPETROL)
    cs(104, 38, 28, "Gamma Ltd.", "sziget", HCINOBER)
    cs(46, 64, 32, "Delta Zrt.", "", HPETROL)
    cs(86, 64, 32, "Epszilon Bt.", "", HPETROL)
    cs(63, 86, 58, "Raktár Kft., a közbeszerzés nyertese", "", PETROL, PAPIR)
    return s


def tulajdon():
    """A cégháló valódi tulajdoni hányadai (a ceghalo ábrához)."""
    el = {
        ("KA", "Alfa"): 1,
        ("Alfa", "Delta"): 0.6,
        ("KB", "Beta"): 1,
        ("Beta", "Delta"): 0.4,
        ("Beta", "Gamma"): 0.5,
        ("X", "Gamma"): 0.5,
        ("Gamma", "Eps"): 0.5,
        ("Delta", "Raktar"): 0.8,
        ("Eps", "Raktar"): 0.2,
    }

    def resz(a, c):
        return 1.0 if a == c else sum(w * resz(b, c) for (p, b), w in el.items() if p == a)

    return {a: round(resz(a, "Raktar"), 4) for a in ("KA", "KB", "X")}


@cache
def telepulesek():
    with zipfile.ZipFile(f"{ADAT}/HU.zip") as z, z.open("HU.txt") as f:
        R = [r.rstrip("\n").split("\t") for r in io.TextIOWrapper(f, encoding="utf-8")]
    return [int(r[14]) for r in R if r[6] == "P" and r[14].isdigit() and int(r[14]) > 0]


def benford():
    s = S(126, 70)
    P = telepulesek()
    c = Counter(str(q)[0] for q in P)
    y0, w = 58, 12.4
    for h in (0, 10, 20, 30):
        s.line(8, y0 - h * 1.6, 126, y0 - h * 1.6, KO, 0.2)
        s.txt(6.6, y0 - h * 1.6 + 1, f"{h}%", 7.6, "K", "r", SZURKE)
    Q = []
    for i in range(1, 10):
        x = 11 + (i - 1) * 12.9
        a, b = 100 * c[str(i)] / len(P), 100 * math.log10(1 + 1 / i)
        s.rect(x, y0 - a * 1.6, w - 2.6, a * 1.6, PETROL, r=0.4)
        Q.append((x + (w - 2.6) / 2, y0 - b * 1.6))
        s.txt(x + (w - 2.6) / 2, y0 + 4.6, str(i), 9.4, "KB", "c")
    gorbe(s, Q, CINOBER, 0.8)
    for x, y in Q:
        s.circ(x, y, 1.3, CINOBER, PAPIR, 0.4)
    s.txt(Q[1][0] + 7, Q[1][1] - 6.4, "amennyit Benford törvénye vár", 8.8, "M", szin=SCIN, halo=PAPIR)
    s.txt(8, 67.6, f"a szám első jegye; {len(P)} magyarországi lakott hely népessége".replace(",", ","), 8.2, "R")
    return s


# ---------- 20. fejezet ----------
def retegek():
    s = S(126, 104)
    L = [
        ("Bejegyzés", "Ki tartja nyilván a nevet, és mióta?", ["RDAP: 2001-01-13 óta", "MarkMonitor Inc."], PETROL, PAPIR),
        ("Névkiszolgáló", "Melyik gép mondja meg, hol lakik?", ["ns0, ns1, ns2.wikimedia.org"], "#2f7a7d", PAPIR),
        ("Cím", "Melyik gép felel most?", ["185.15.59.224", "2a02:ec80:300:ed1a::1"], "#6da3a3", TINTA),
        ("Levelezés", "Hová mennek a levelei?", ["mx-in1001.wikimedia.org"], "#a9cac9", TINTA),
        ("Tanúsítvány", "Milyen más nevek állnak mellette?", ["Let's Encrypt, 2026-12-03", "*.wikidata.org, *.mediawiki.org"], HARANY, TINTA),
        ("Oldal", "Mit mond a tartalma és a forráskódja?", ["szöveg, kép, mérőkód, szerző"], HCINOBER, TINTA),
        ("Emlékezet", "Hogy nézett ki régen?", ["webarchívumok, régi tanúsítványok"], HOMOK, TINTA),
    ]
    for i, (c, k, t, f, sz) in enumerate(L):
        y = i * 14.9
        s.rect(0, y, 126, 13.8, f, r=0.8)
        s.txt(3.4, y + 5.6, c, 10, "B", szin=sz)
        s.txt(3.4, y + 10.6, k, 8.2, "R", szin=sz)
        sorok(s, 66, y + (5.6 if len(t) > 1 else 8), t, 8.2, "K", szin=sz, sk=1.6)
    return s


# ---------- 21. fejezet ----------
def halozat():
    """Mesterséges ismeretségi háló: a legtöbb kapcsolat és a legtöbb közvetítés nem ugyanaz."""
    s = S(126, 78)
    P = {
        "A": (26, 36),
        "a1": (8, 18),
        "a2": (26, 10),
        "a3": (43, 20),
        "a4": (8, 48),
        "a5": (20, 60),
        "a6": (40, 56),
        "H": (62, 38),
        "B": (96, 36),
        "b1": (84, 16),
        "b2": (104, 11),
        "b3": (118, 26),
        "b4": (116, 50),
        "b5": (100, 62),
        "b6": (82, 56),
    }
    E = (
        [("A", f"a{i}") for i in range(1, 7)]
        + [("B", f"b{i}") for i in range(1, 7)]
        + [("a1", "a2"), ("a2", "a3"), ("a4", "a5"), ("b2", "b3"), ("b4", "b5"), ("a3", "H"), ("a6", "H"), ("b1", "H"), ("b6", "H")]
    )
    for a, b in E:
        s.line(*P[a], *P[b], CINOBER if "H" in (a, b) else KO, 0.9 if "H" in (a, b) else 0.55)
    for n, (x, y) in P.items():
        r = {"A": 4.4, "B": 4.4, "H": 4.4}.get(n, 2.1)
        s.circ(x, y, r, {"A": PETROL, "B": PETROL, "H": CINOBER}.get(n, SZURKE), PAPIR, 0.6)
    s.txt(26, 37.2, "A", 9.5, "B", "c", PAPIR)
    s.txt(96, 37.2, "B", 9.5, "B", "c", PAPIR)
    s.txt(62, 39.2, "H", 9.5, "B", "c", PAPIR)
    s.txt(0, 72, "A és B: hat-hat kapcsolat, a leghangosabbak.", 8.8, "M", szin=SPET)
    s.txt(0, 76.8, "H: csak négy kapcsolat, de nélküle a két csoport nem beszél egymással.", 8.8, "M", szin=SCIN)
    return s


def kozvetites():
    """Közvetítési centralitás a halozat ábra gráfjára (ellenőrzéshez)."""
    E = (
        [("A", f"a{i}") for i in range(1, 7)]
        + [("B", f"b{i}") for i in range(1, 7)]
        + [("a1", "a2"), ("a2", "a3"), ("a4", "a5"), ("b2", "b3"), ("b4", "b5"), ("a3", "H"), ("a6", "H"), ("b1", "H"), ("b6", "H")]
    )
    N = sorted({q for e in E for q in e})
    sz = {n: [b if a == n else a for a, b in E if n in (a, b)] for n in N}
    C = dict.fromkeys(N, 0.0)
    for t in N:
        d, sig, sor, elo = {t: 0}, Counter({t: 1}), [t], {n: [] for n in N}
        for v in sor:
            for w in sz[v]:
                if w not in d:
                    d[w] = d[v] + 1
                    sor.append(w)
                if d[w] == d[v] + 1:
                    sig[w] += sig[v]
                    elo[w].append(v)
        de = dict.fromkeys(N, 0.0)
        for w in reversed(sor):
            for v in elo[w]:
                de[v] += sig[v] / sig[w] * (1 + de[w])
            if w != t:
                C[w] += de[w] / 2
    return {n: (len(sz[n]), round(C[n], 1)) for n in ("A", "B", "H")}


@cache
def orak(nyelv):
    with open(f"{ADAT}/orank_{nyelv}.json", encoding="utf-8") as f:
        I = json.load(f)["items"]
    h = Counter()
    for q in I:
        h[int(q["timestamp"][8:10])] += q["views"]
    o = sum(h.values())
    return [100 * h[i] / o for i in range(24)]


def oranap():
    s = S(126, 78)
    x0, k, y0, m = 9, 4.55, 66, 7.2
    for h in range(0, 9, 2):
        s.line(x0, y0 - h * m, x0 + 24 * k, y0 - h * m, KO, 0.2)
        s.txt(x0 - 1.4, y0 - h * m + 1, f"{h}%", 7.6, "K", "r", SZURKE)
    for o in range(0, 25, 3):
        s.txt(x0 + o * k, y0 + 4.6, str(o), 8, "K", "c", SZURKE)
    s.txt(x0 + 12 * k, y0 + 9.6, "egyezményes világidő (UTC), óra", 8.2, "R", "c")
    for ny, c, n, o, dy, al in (("ja", LILA, "japán", 12, -2.6, "c"), ("pt", ARANY, "portugál", 0.2, -2.4, "l"), ("hu", PETROL, "magyar", 19.2, -2.6, "c")):
        V = orak(ny)
        P = [(x0 + (i + 0.5) * k, y0 - V[i % 24] * m) for i in range(24)]
        gorbe(s, P, c, 1.0)
        j = min(range(24), key=lambda i: V[i])
        s.circ(*P[j], 1.6, c, PAPIR, 0.5)
        s.txt(P[j][0], P[j][1] + 5, {"hu": "hajnali 3–4", "ja": "hajnali 4–5", "pt": "hajnali 4–5"}[ny], 8, "I", "c", halo=PAPIR)
        s.txt(x0 + (o + 0.5) * k, y0 - V[int(o)] * m + dy, n, 9.4, "B", al, halo=PAPIR)
    s.line(x0, y0, x0 + 24 * k, y0, TINTA, 0.35)
    return s


# ---------- 22. fejezet ----------
def eredet():
    s = S(126, 60)
    L = [
        ("Felvétel", "a gép aláírja: mikor, mivel, mit", PETROL, PAPIR),
        ("Szerkesztés", "vágás, világosítás; ez is aláírva", "#6da3a3", TINTA),
        ("Közlés", "a lap aláírja, hogy tőle való", "#a9cac9", TINTA),
    ]
    for i, (c, t, f, sz) in enumerate(L):
        x = i * 32
        s.rect(x, 0, 27, 24, f, r=1)
        s.txt(x + 2.4, 6, c, 9.8, "B", szin=sz)
        s.tor(x + 2.4, 11.4, t, 22.6, 8, szin=sz)
        if i < 2:
            s.nyil(x + 27.4, 12, x + 31.6, 12, PETROL, 0.7, 2.2)
    s.nyil(91.4, 12, 98, 12, PETROL, 0.7, 2.2)
    s.tor(99.4, 9, "az olvasó végigkövetheti a láncot", 26, 8.8, "B")
    s.iv(45, 25, 45, 41, 0.0, CINOBER, 0.7, 2.4)
    s.rect(22, 42, 46, 17, HCINOBER, r=1)
    s.txt(24.6, 47.6, "Képernyőkép", 9.8, "B")
    s.tor(24.6, 52.4, "a lánc megszakad, az aláírás elvész", 42, 8.2)
    s.tor(73, 47.4, "A hiányzó aláírás nem jelent hamisítást. A meglévő sem mondja meg, igaz-e, amit a kép mutat.", 52, 8.6, "M")
    return s


# ---------- 23. fejezet ----------
def mh17():
    t = Terkep(-88, 62, 176, 92, (38.55, 48.0), viz="#f6f4ec", hatar=False)
    t.reteg("ne_10m_folyo.json", None, HPETROL, 0.4)
    t.reteg("ne_10m_hatar.json", None, "#7d7767", 0.6, "2.2 1.2")
    s = t.s
    P = {
        "Donyeck": (37.80, 48.00),
        "Makijivka": (37.96, 48.05),
        "Torez": (38.63, 48.03),
        "Sznyizsne": (38.765, 48.03),
        "Hrabove": (38.64, 48.14),
        "Luhanszk": (39.31, 48.57),
        "Pervomajszke": (38.76, 47.975),
    }
    t.ut([P["Donyeck"], P["Makijivka"], (38.25, 48.09), P["Torez"], P["Sznyizsne"], P["Pervomajszke"]], CINOBER, 1.1, None, 2.8)
    t.ut([(38.97, 48.06), (39.13, 48.26), (39.27, 48.46)], CINOBER, 0.8, "2 1.5", 2.4)
    t.ut([(37.60, 48.52), (38.05, 48.34), (38.50, 48.165)], PETROL, 0.9, "3 1.4", 2.8)
    for n, al, dx, dy in (("Donyeck", "r", 0, 0), ("Makijivka", "c", -1, -3.4), ("Torez", "c", -2, 5), ("Sznyizsne", "l", 0.6, -0.4)):
        x, y = t.p(*P[n])
        s.circ(x, y, 1, TINTA, PAPIR, 0.25)
        s.txt(x + (1.9 if al == "l" else -1.9 if al == "r" else 0) + dx, y + 1 + dy, n, 8.6, "M", al, halo="#f6f4ec")
    x, y = t.p(*P["Pervomajszke"])
    s.circ(x, y, 1.9, CINOBER, PAPIR, 0.5)
    sorok(s, x + 3.4, y + 4, ["az indítás helye,", "Pervomajszke mellett"], 8.6, "B", szin=SCIN, halo="#f6f4ec")
    x, y = t.p(*P["Hrabove"])
    s.poly([(x, y - 2.3), (x + 2, y + 1.3), (x - 2, y + 1.3)], PETROL, PAPIR, 0.4)
    sorok(s, x + 3.2, y - 1.2, ["Hrabove:", "a roncsok"], 8.6, "B", szin=SPET, halo="#f6f4ec")
    sorok(s, 3, 10, ["az MH17 útja", "északnyugat felől"], 8.4, "I", szin=SPET, halo="#f6f4ec")
    sorok(s, 66, 12, ["éjszaka vissza,", "egy rakéta hiányzik"], 8.4, "I", szin=SCIN, halo="#f6f4ec")
    s.txt(118, 62, "Oroszország", 9.4, "I", "r", SZURKE, halo="#f6f4ec")
    s.txt(33, 82, "Ukrajna", 9.4, "I", "c", SZURKE, halo="#f6f4ec")
    t.lepték(4, 87, 20)
    s.vege()
    s.rect(0.15, 0.15, 125.7, 91.7, None, KO, 0.3)
    return s


# ---------- 24. fejezet ----------
ZELEVET = (10.98, 13.98)


def zelevet():
    """Időablakok egymás alatt: amit mindegyik megenged, az marad."""
    s = S(126, 78)
    t0, t1 = datetime(2014, 7, 1, tzinfo=UTC), datetime(2016, 7, 1, tzinfo=UTC)

    def X(e, h, n=1):
        return 37 + 88 * (datetime(e, h, n, tzinfo=UTC) - t0) / (t1 - t0)

    L = [
        ("az egyik épület", "már áll", [((2014, 11, 15), (2016, 7, 1))], PETROL),
        ("a másik épület", "még áll", [((2014, 7, 1), (2016, 2, 1))], PETROL),
        ("száraz a talaj", "január–április", [((2015, 1, 1), (2015, 4, 30)), ((2016, 1, 1), (2016, 4, 30))], ARANY),
        ("a Nap iránya", "az árnyékból", [((2014, 9, 7), (2014, 9, 23)), ((2015, 3, 20), (2015, 4, 5)), ((2015, 9, 7), (2015, 9, 23)), ((2016, 3, 20), (2016, 4, 5))], LILA),
    ]
    s.rect(X(2015, 3, 20), 7, X(2015, 4, 5) - X(2015, 3, 20), 61, HCINOBER)
    for i, (a, b, W, c) in enumerate(L):
        y = 8 + i * 13
        s.txt(0, y + 3.6, a, 8.8, "B")
        s.txt(0, y + 7.6, b, 8.2)
        for p, q in W:
            s.rect(X(*p), y, X(*q) - X(*p), 8, c, r=0.3)
    y = 63
    s.line(37, y, 125, y, TINTA, 0.35)
    for e, h in ((2014, 7), (2015, 1), (2015, 7), (2016, 1), (2016, 7)):
        s.line(X(e, h), y, X(e, h), y + 1.4, TINTA, 0.3)
        s.txt(X(e, h), y + 5, f"{e}. " + ("jan." if h == 1 else "júl."), 8, "R", "l" if (e, h) == (2014, 7) else "r" if (e, h) == (2016, 7) else "c", SZURKE)
    x = (X(2015, 3, 20) + X(2015, 4, 5)) / 2
    s.txt(x, 74.6, "2015. március 20. – április 5.", 10, "B", "c", SCIN)
    s.nyil(x, 71, x, 69.2, CINOBER, 0.6, 1.8)
    return s


# ---------- 25. fejezet ----------
def erkezes(R, W):
    """A lökéshullám érkezési ideje (s), Rigby és mtsai 2020 képlete; W kg TNT, R m."""
    k = W ** (1 / 3)
    Z = R / k
    zh = min(Z, 18.0)
    z = math.log10(zh)
    t = k * 10 ** (0.0717 * z**5 - 0.0567 * z**4 - 0.3192 * z**3 + 0.1495 * z**2 + 1.8165 * z - 0.3215) / 1000
    return t + (Z - zh) * k / 350.7


def bejrut():
    s = S(126, 88)
    x0, x1, y0, y1 = 9, 112, 76, 4

    def X(r):
        return x0 + (x1 - x0) * r / 2500

    def Y(t):
        return y0 - (y0 - y1) * t / 7

    for t in range(8):
        s.line(x0, Y(t), x1, Y(t), KO, 0.2)
        s.txt(x0 - 1.4, Y(t) + 1, str(t), 7.8, "K", "r", SZURKE)
    for r in range(0, 2501, 500):
        s.line(X(r), y0, X(r), y0 + 1.3, SZURKE, 0.3)
        s.txt(X(r), y0 + 5, f"{r:,}".replace(",", " "), 7.8, "K", "c", SZURKE)
    for W, c, lw, d in ((1e5, KO, 0.7, None), (1e7, KO, 0.7, None), (1.12e6, ARANY, 0.9, "2 1.3"), (5e5, PETROL, 1.1, None)):
        P = [(X(r), Y(erkezes(r, W))) for r in range(20, 2501, 20)]
        gorbe(s, P, c, lw, d)
        s.txt(
            X(2500) + 1,
            P[-1][1] + {1e5: 0, 1e7: 1.6, 1.12e6: 3.2, 5e5: 0.8}[W],
            {1e5: "0,1 kt", 1e7: "10 kt", 1.12e6: "", 5e5: "0,5 kt"}[W],
            7.8,
            "KB" if W == 5e5 else "K",
            "l",
            TINTA if W == 5e5 else SZURKE,
        )
    for r, t in ((506, 0.959), (586, 1.091), (630, 1.276)):
        s.circ(X(r), Y(t), 1.5, CINOBER, PAPIR, 0.4)
    s.nyil(48, 22, X(560) + 1.2, Y(1.12) - 2.4, CINOBER, 0.45, 2)
    sorok(s, 14, 12, ["Egyetlen videó három időpontja:", "506 m 0,959 s; 586 m 1,091 s; 630 m 1,276 s"], 8.4, "M", szin=SCIN, halo=PAPIR)
    sorok(s, 58, 68, ["szaggatott: 1,12 kt, ésszerű felső határ"], 8.2, "M", halo=PAPIR)
    s.line(x0, y0, x1, y0, TINTA, 0.35)
    s.line(x0, y0, x0, y1, TINTA, 0.35)
    s.txt((x0 + x1) / 2, y0 + 10, "távolság a robbanástól (méter)", 8.4, "R", "c")
    s.txt(x0 + 1.4, 6.4, "másodperc", 8.2, "R", halo=PAPIR)
    return s


# ---------- 26. fejezet ----------
def csempek():
    s = S(126, 90)
    x = 0
    for z in range(4):
        n = 2**z
        a = 24
        for i in range(n):
            for j in range(n):
                s.rect(x + i * a / n + 0.12, j * a / n + 0.12, a / n - 0.24, a / n - 0.24, HPETROL)
        s.txt(x + a / 2, 29.6, f"{z}. szint: {4**z}", 8.2, "K", "c")
        x += 29
    sorok(s, 116, 12, ["…"], 14, "B")
    s.txt(0, 38, "18. szint: 68 719 476 736 csempe az egész Földre", 9, "B")
    L = [
        ("5 000 000", "üres csempe Hszincsiangban", 126, KO),
        ("50 000", "ebből út, település, vasút mellett", 72, ARANY),
        ("268", "épületegyüttes, amelyen a tábor jegyei látszanak", 40, CINOBER),
    ]
    for i, (n, t, w, c) in enumerate(L):
        y = 45 + i * 13
        s.rect(0, y, w, 10.6, c, r=0.6)
        s.txt(3, y + 6.8, n, 12, "KB", szin=TINTA if i < 2 else PAPIR)
        tx = 3 + s.szel(n, 12, "KB") + 4
        if i == 0:
            s.txt(tx, y + 6.6, t, 9, "M")
        else:
            s.txt(w + 2.4, y + 6.6, t, 8.6, "M")
    s.txt(126, 88.4, "a sávok hossza logaritmikus lépték szerint", 7.8, "I", "r", SZURKE)
    return s


# ---------- 27. fejezet ----------
def bucsa():
    s = S(126, 70)

    def X(ho, n):
        return 6 + 114 * ((datetime(2022, ho, n) - datetime(2022, 2, 24)).days) / 42

    y = 36
    s.rect(X(2, 27), y - 2.4, X(3, 30) - X(2, 27), 4.8, HCINOBER)
    s.txt((X(3, 19) + X(3, 30)) / 2, y + 1.1, "megszállás", 8.2, "I", "c")
    s.line(4, y + 2.4, 122, y + 2.4, TINTA, 0.35)
    for ho, n in ((2, 24), (3, 3), (3, 10), (3, 17), (3, 24), (3, 31), (4, 7)):
        s.line(X(ho, n), y + 2.4, X(ho, n), y + 3.6, TINTA, 0.3)
    s.txt(X(2, 24), y + 7.4, "febr. 24.", 8, "R", "l", SZURKE)
    F = [
        (3, 11, "március 11.", "műholdkép: sötét, embernyi tárgyak az úton", 3, "r", PETROL),
        (3, 19, "március 19.", "újabb kép: ugyanott vannak", 15, "l", PETROL),
        (3, 30, "március 30.", "az orosz hadsereg közlése szerint kivonul", 9, "x", CINOBER),
        (4, 1, "április 1.", "videó: testek az utcán", 50, "r", LILA),
        (4, 4, "április 4.", "egymásra illesztve: ugyanazok a helyek", 62, "r", PETROL),
    ]
    for ho, n, a, b, yy, al, c in F:
        x = X(ho, n)
        fent = yy < y
        if al == "x":
            s.line(x, 24, x, y - 2, c, 0.4)
            sorok(s, x + 1.4, 15, ["március 30.:", "az oroszok", "kivonulnak"], 8.4, "M")
        else:
            s.line(x, yy - (1 if fent else 3), x, y - 2 if fent else y + 2, c, 0.4)
            w = s.szel(b, 8.4)
            s.txt(x - 1.6 if al == "r" else x + 1.6, yy + 1.6, a, 8.6, "B", al)
            if al == "l":
                s.tor(x + 1.6, yy + 5.6, b, 26, 8.4)
            elif w < x - 4:
                s.txt(x - 1.6, yy + 5.6, b, 8.4, "R", "r")
            else:
                s.tor(x - 1.6, yy + 5.6, b, x - 4, 8.4, "R", "r")
        s.circ(x, y, 1.6, c, PAPIR, 0.4)
    return s


# ---------- 28. fejezet ----------
@cache
def snowadat():
    def olv(n):
        with open(f"{ADAT}/snow_{n}.csv", encoding="utf-8") as f:
            return list(csv.DictReader(f))

    D = [(float(q["x"]), float(q["y"])) for q in olv("deaths")]
    P = [(q["label"], float(q["x"]), float(q["y"])) for q in olv("pumps")]
    U = {}
    for q in olv("streets"):
        U.setdefault(q["street"], []).append((float(q["x"]), float(q["y"])))
    return D, P, U


def kutszamok():
    D, P, _ = snowadat()
    return Counter(min(P, key=lambda p: math.dist(p[1:], d))[0] for d in D), len(D)


def snow():
    D, P, U = snowadat()
    s = S(126, 112)
    s.kivag(0, 0, 126, 112)
    k, bx, by = 126 / 15.2, 4.6, 19.0

    def f(x, y):
        return (x - bx) * k, (by - y) * k

    # a Broad Street-i kút körzete: amely pontokhoz ez a legközelebbi
    B = next(p for p in P if p[0].startswith("Broad"))
    H = []
    for i in range(720):
        a = math.radians(i / 2)
        r = min(
            (((p[1] - B[1]) ** 2 + (p[2] - B[2]) ** 2) / 2 / q for p in P if p is not B and (q := (p[1] - B[1]) * math.cos(a) + (p[2] - B[2]) * math.sin(a)) > 1e-6),
            default=20,
        )
        H.append(f(B[1] + min(r, 20) * math.cos(a), B[2] + min(r, 20) * math.sin(a)))
    s.poly(H, HCINOBER, CINOBER, 0.5, dash="2 1.4")
    d = "".join("M" + "L".join("{:.2f} {:.2f}".format(*f(*q)) for q in L) for L in U.values())
    s.path(d, None, "#a9a493", 0.5)
    c = Counter((round(x, 1), round(y, 1)) for x, y in D)
    for (x, y), n in c.items():
        s.circ(*f(x, y), 0.55 + 0.35 * math.sqrt(n), TINTA, op=0.8)
    for n, x, y in P:
        a, b = f(x, y)
        if 2 < a < 124 and 2 < b < 110:
            s.rect(a - 1.5, b - 1.5, 3, 3, CINOBER if n.startswith("Broad") else PETROL, PAPIR, 0.4)
    a, b = f(B[1], B[2])
    s.line(a + 1, b - 2, a + 11, b - 38, CINOBER, 0.6)
    s.txt(a + 6, b - 40, "a Broad Street-i kút", 9.6, "B", szin=SCIN, halo=PAPIR)
    s.vege()
    s.h = 120
    s.rect(0.15, 0.15, 125.7, 111.7, None, KO, 0.3)
    s.circ(2, 117, 1, TINTA)
    x = 4.4 + s.txt(4.4, 118, "haláleset", 8.4, "M") + 6
    s.rect(x, 115.6, 2.8, 2.8, PETROL)
    x += 4.4 + s.txt(x + 4.4, 118, "közkút", 8.4, "M") + 6
    s.rect(x, 115.4, 5, 3.2, HCINOBER, CINOBER, 0.4, dash="1.4 1")
    s.txt(x + 7, 118, "akiknek ez a legközelebbi kút", 8.4, "M")
    return s


# ---------- 30–31. fejezet ----------
def f_torony():
    """Mind a harminchárom árnyék egyetlen torony körül, méterben mérve."""
    s = S(126, 70)
    cx, cy, k = 63, 24, 1.13
    for r in (10, 20, 30):
        s.circ(cx, cy, r * k, None, KO, 0.22, "1 1")
        s.txt(cx + 0.8, cy + r * k + 2.6, f"{r} m", 7.4, "K", szin=SZURKE, halo=PAPIR)
    P = []
    for i in range(1, 34):
        _, a, h = fejezetjel(i)
        e, n = arnyek(a, h, 5)
        P.append((cx + e * k, cy - n * k))
        s.line(cx, cy, *P[-1], TINTA if i in (1, 9, 17, 25, 33) else "#8d95a3", 0.55 if i in (1, 9, 17, 25, 33) else 0.25)
    gorbe(s, P, CINOBER, 0.7)
    for i in (1, 9, 25, 33):
        x, y = P[i - 1]
        s.circ(x, y, 1.1, CINOBER, PAPIR, 0.3)
        s.txt(x + (-2.4 if i < 17 else 2.4), y + (2.6 if i in (9, 25) else 1), f"{i}.", 8.8, "B", "r" if i < 17 else "l", halo=PAPIR)
    s.rect(cx - 1.4, cy - 1.4, 2.8, 2.8, PETROL, PAPIR, 0.4)
    s.nyil(120, 16, 120, 5, TINTA, 0.5, 2.2)
    s.txt(120, 20.4, "É", 9.5, "B", "c")
    sorok(s, 2, 62, ["A torony 5 méter magas,", "az árnyék csúcsa a piros vonalon jár."], 8.6, "M")
    i, a, h = 17, *fejezetjel(17)[1:]
    e, n = arnyek(a, h, 5)
    s.txt(cx, 12, f"{i}. fejezet: " + f"{math.hypot(e, n):.2f}".replace(".", ",") + " m, pontosan észak felé", 8.6, "B", "c", halo=PAPIR)
    s.line(cx, 13.4, cx, cy - math.hypot(e, n) * k - 0.6, TINTA, 0.3)
    return s


def terplan(s, k, x0, y0):
    """A tér alaprajza; k mm/m, (x0, y0) a térkép origójának helye."""
    import ter

    def f(x, y):
        return x0 + x * k, y0 - y * k

    def tegla(x, y, w, d, c, st=None):
        a, b = f(x - w / 2, y + d / 2)
        s.rect(a, b, w * k, d * k, c, st, 0.2)

    for h in ter.HAZAK:
        if -72 < h[0] < 80 and h[1] - h[3] / 2 > -78 and h[1] < 48:
            tegla(h[0], h[1], h[2], h[3], KO, PAPIR)
    a, b = f(ter.TER[0], ter.TER[3])
    s.rect(a, b, (ter.TER[1] - ter.TER[0]) * k, (ter.TER[3] - ter.TER[2]) * k, "#f1efe6", "#a39f8e", 0.3)
    tegla(ter.HAJO[0], ter.HAJO[1], ter.HAJO[2], ter.HAJO[3], "#8d95a3")
    tegla(ter.TORONY[0], ter.TORONY[1], ter.TORONY[2], ter.TORONY[2], PETROL)
    tegla(ter.OBELISZK[0], ter.OBELISZK[1], 4, 4, PETROL)
    s.circ(*f(ter.KUT[0], ter.KUT[1]), ter.KUT[2] * k, HPETROL, PETROL, 0.4)
    for x, y in ter.STAND:
        tegla(x, y, 4.2, 3.4, ARANY)
    return f


def ter_terv(megoldas=False):
    import ter

    s = S(126, 104)
    s.kivag(0, 0, 126, 104)
    k = 0.93
    f = terplan(s, k, 61, 31)
    if megoldas:
        p = f(*ter.SZEM[:2])
        for x, y in ((ter.TORONY[0], ter.TORONY[1]), (ter.OBELISZK[0], ter.OBELISZK[1]), (ter.KUT[0], ter.KUT[1])):
            q = f(x, y)
            s.line(p[0], p[1], q[0] + (q[0] - p[0]) * 0.12, q[1] + (q[1] - p[1]) * 0.12, CINOBER, 0.7)
    for n, (x, y) in ter.JELOLT.items():
        a, b = f(x, y)
        jo = megoldas and n == "C"
        s.circ(a, b, 3, CINOBER if jo or not megoldas else "#8d95a3", PAPIR, 0.5)
        s.txt(a, b + 1.15, n, 9, "B", "c", PAPIR)
    for (x, y), t, al, dx, dy in (
        ((ter.TORONY[0], ter.TORONY[1]), "torony", "c", 0, -8.2),
        ((ter.OBELISZK[0], ter.OBELISZK[1]), "obeliszk", "l", 3, -2.4),
        ((ter.KUT[0], ter.KUT[1]), "kút", "r", -5.6, 1),
        ((-8, 11.6), "bódék", "l", 11.5, 1),
    ):
        a, b = f(x, y)
        s.txt(a + dx, b + dy, t, 8.6, "M", al, halo="#f1efe6")
    s.vege()
    s.nyil(121, 17, 121, 6, TINTA, 0.5, 2.2)
    s.txt(121, 21.4, "É", 9.5, "B", "c", halo=PAPIR)
    s.line(4, 100, 4 + 20 * k, 100, TINTA, 0.5)
    s.txt(4 + 10 * k, 98.4, "20 m", 8, "R", "c", halo=PAPIR)
    return s


def m_ter():
    return ter_terv(True)


def f_ora():
    """Ismeretlen nyelvű Wikipédia óránkénti olvasottsága."""
    s = S(126, 56)
    V = orak("hi")
    x0, k, y0, m = 9, 4.55, 46, 5.4
    for h in (0, 2, 4, 6):
        s.line(x0, y0 - h * m, x0 + 24 * k, y0 - h * m, KO, 0.2)
        s.txt(x0 - 1.4, y0 - h * m + 1, f"{h}%", 7.6, "K", "r", SZURKE)
    for i in range(24):
        s.rect(x0 + i * k + 0.4, y0 - V[i] * m, k - 0.8, V[i] * m, PETROL, r=0.3)
        if i % 3 == 0:
            s.txt(x0 + (i + 0.5) * k, y0 + 4.4, str(i), 8, "K", "c", SZURKE)
    s.txt(x0 + 12 * k, y0 + 8.8, "UTC, óra", 8.2, "R", "c")
    return s


# ---------- 14. és 17. fejezet: képet is tartalmazó ábrák ----------
FOTO = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok")
KESZ = os.path.join(ITT, "../../03_KEPEK_RENDEREK/kesz")


def beagy(s, im, x, y, w, h, szogletes=False, fmt="JPEG"):
    """Képpontos kép beágyazása az ábrába (mm)."""
    b = io.BytesIO()
    im.convert("RGB").save(b, fmt, **({"quality": 86} if fmt == "JPEG" else {}))
    st = ' style="image-rendering:pixelated" image-rendering="optimizeSpeed"' if szogletes else ""
    s.o.append(f'<image href="data:image/{fmt.lower()};base64,{base64.b64encode(b.getvalue()).decode()}" x="{x:.2f}" y="{y:.2f}" width="{w:.2f}" height="{h:.2f}" preserveAspectRatio="none"{st}/>')


def dhash(im):
    """64 bites különbségi lenyomat: minden bit két szomszédos szürke képpont viszonya."""
    a = im.convert("L").resize((9, 8), Image.Resampling.LANCZOS)
    P = list(a.getdata())
    return [int(P[r * 9 + c] > P[r * 9 + c + 1]) for r in range(8) for c in range(8)]


def phash():
    """Ugyanaz a fénykép hat alakban: valódi képi lenyomatok és a távolságuk."""
    e = Image.open(f"{FOTO}/hosok.jpg").convert("RGB")
    e.thumbnail((900, 900))
    w, h = e.size
    kicsi = e.resize((90, round(90 * h / w)))
    vil = ImageEnhance.Contrast(ImageEnhance.Brightness(e).enhance(1.25)).enhance(0.8)
    vag = e.crop((int(w * 0.05), int(h * 0.05), int(w * 0.95), int(h * 0.95)))
    tuk = ImageOps.mirror(e)
    mas = Image.open(f"{FOTO}/leveltar.jpg").convert("RGB")
    mas = ImageOps.fit(mas, (w, h))
    L = [("eredeti", e), ("tizedére kicsinyítve", kicsi), ("világosítva", vil), ("körbevágva", vag), ("tükrözve", tuk), ("másik kép", mas)]
    b0 = dhash(e)
    s = S(126, 47)
    ki = []
    for i, (n, im) in enumerate(L):
        x, sz = i * 21.4, 19
        beagy(s, im if max(im.size) < 320 else im.resize((320, round(320 * im.size[1] / im.size[0]))), x, 0, sz, 12.7)
        b = dhash(im)
        t = sum(p != q for p, q in zip(b, b0, strict=True))
        ki.append(t)
        for r in range(8):
            for c in range(8):
                if b[r * 8 + c]:
                    s.rect(x + 1.5 + c * 2, 15 + r * 2, 1.8, 1.8, PETROL if b0[r * 8 + c] else CINOBER)
                elif b0[r * 8 + c]:
                    s.rect(x + 1.7 + c * 2, 15.2 + r * 2, 1.4, 1.4, None, CINOBER, 0.3)
        s.rect(x + 1.2, 14.7, 16.4, 16.4, None, KO, 0.25)
        s.tor(x + sz / 2, 35.4, n, 20.6, 8, "B", "c")
        s.txt(x + sz / 2, 45.6, "–" if i == 0 else f"{t} bit", 9, "KB", "c", SPET if t < 11 else SCIN)
    phash.ertek = ki
    return s


def keppont():
    """Ugyanaz a tér hat képpontmérettel, a borítóképből számolva."""
    e = Image.open(f"{KESZ}/boritokep.jpg").convert("RGB")  # 0,1 m képpontonként
    m = 10  # képpont / méter
    cx, cy, f = 880 + 2 * m, 1230 + 16 * m, 48 * m
    r = e.crop((cx - f // 2, cy - f // 2, cx + f // 2, cy + f // 2))
    L = [(0.3, "ember, pad"), (0.5, "pad, burkolat"), (1.5, "minta, árnyék"), (3, "épület, fa"), (10, "Sentinel-2"), (30, "Landsat")]
    s = S(126, 101)
    for i, (d, t) in enumerate(L):
        x, y = (i % 3) * 42.6, (i // 3) * 51
        n = max(1, round(48 / d))
        k = r.resize((n, n), Image.Resampling.BOX)
        k = k.resize((480 // n * n if n < 480 else n, 480 // n * n if n < 480 else n), Image.Resampling.NEAREST)
        beagy(s, k, x, y, 40.8, 40.8)
        s.txt(x, y + 45, f"{d:g} méter".replace(".", ","), 9.4, "KB")
        s.txt(x + 40.8, y + 45, t, 8.2, "R", "r")
    return s


FUGG = [
    phash,
    keppont,
    gerinc,
    metszes,
    napjaras,
    arnyekgeo,
    monet,
    aisjel,
    adsb,
    ceghalo,
    benford,
    retegek,
    halozat,
    oranap,
    eredet,
    mh17,
    zelevet,
    bejrut,
    csempek,
    bucsa,
    snow,
    f_torony,
    ter_terv,
    m_ter,
    f_ora,
]
