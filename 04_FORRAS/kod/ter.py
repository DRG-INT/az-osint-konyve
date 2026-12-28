"""A könyv kitalált tere. Egyetlen geometria: ebből készül a borító, a szemmagasságú kép és a feladat alaprajza.
Egység: méter; x keletre, y északra nő. A borítón 1 mm = 1 m, vagyis a méretarány 1 : 1000."""

import math
import random
from datetime import UTC, datetime

from nap import arnyek, nap

HELY = (47.5, 19.0)
IDO = datetime(2026, 8, 20, 15, 5, tzinfo=UTC)
AZ, MAG = nap(*HELY, IDO)
TORONY = (-46.0, -6.0, 8.4, 25.0, 36.0)  # x, y, oldal, falmagasság, csúcs
HAJO = (-65.0, -6.0, 30.0, 14.0, 10.0, 17.5)  # x, y, hossz, szélesség, fal, gerinc
OBELISZK = (12.0, -20.0, 2.6, 14.0)
KUT = (-12.0, -44.0, 5.2)
TER = (-41.0, 45.0, -68.0, 22.0)  # x0, x1, y0, y1
STAND = [(-25.0 + i * 5.6, 18.4) for i in range(7)] + [(-25.0 + i * 5.6, 11.6) for i in range(5)]
SZEM = (33.5, -58.0, 1.65)  # innen készült a szemmagasságú kép
JELOLT = {"A": (-33.0, -60.0), "B": (3.0, -63.0), "C": (33.5, -58.0), "D": (40.0, -25.0), "E": (26.0, 17.0), "F": (-35.0, 5.0)}
r = random.Random(20)


def hazsor(x0, x1, y0, y1, hossz="x", h=(7, 11), sz=(8, 15)):
    """Zártsorú házak: (x, y, w, d, fal, gerinc, gerincirány, tetőfajta)"""
    ki, a, b = [], (x0 if hossz == "x" else y0), (x1 if hossz == "x" else y1)
    while a < b - 4:
        w = min(r.uniform(*sz), b - a)
        if b - a - w < 5:
            w = b - a
        m = r.uniform(*h)
        t = r.choice([0, 0, 0, 1, 1, 2, 3])
        if hossz == "x":
            e = r.uniform(-2.2, 1.2)  # a hátsó homlokzat beugrik vagy kiáll
            q = (a + w / 2, (y0 + y1 + e) / 2, w, y1 - y0 + e)
        else:
            e = r.uniform(-1.6, 1.2)
            q = ((x0 + x1 + e) / 2, a + w / 2, x1 - x0 + e, w)
        ki.append((*q, m, m + (0.6 if t == 3 else r.uniform(3.2, 4.6)), hossz, t))
        a += w
    return ki


HAZAK = (
    hazsor(-92, 46, 30, 42)
    + hazsor(-92, 92, 54, 65)
    + hazsor(-92, 92, 76, 88)
    + hazsor(-92, 92, 100, 111)
    + hazsor(-92, 92, 119, 130)
    + hazsor(52, 63, -70, 22, "y", (8, 12))
    + hazsor(76, 87, -70, 22, "y")
    + hazsor(56, 92, 30, 42)
    + hazsor(-92, -52, -70, -59, "x")
    + hazsor(-63, -52, -58, -26, "y", (6, 8))
    + hazsor(-92, 92, -90, -79, "x", (8, 12))
    + hazsor(-92, 92, -112, -101)
    + hazsor(-92, 92, -130, -120)
)
FESZER = [(r.uniform(-90, 90), q + r.uniform(-2.8, 2.8), r.uniform(2.6, 6.5), r.uniform(2.6, 4.2), r.uniform(2.3, 3.2)) for q in (48, 94.5, 70.5, -96, 115) for _ in range(11)] + [
    (69.5 + r.uniform(-4, 4), -64 + i * 8.5 + r.uniform(-2, 2), r.uniform(3, 4.6), r.uniform(3, 6), r.uniform(2.3, 3.2)) for i in range(10)
]
FAK = (
    [(-36.0 + i * 0.4, -30.0 - i * 9.5, 0.62) for i in range(4)]
    + [(41.0, -62.0 + i * 10.5, 0.6) for i in range(8)]
    + [(-84 + 7 * i + r.uniform(-1, 1), 12 + r.uniform(-3, 9), r.uniform(0.6, 0.85)) for i in range(5)]
    + [(-88 + r.uniform(0, 30), -22 - r.uniform(0, 30), r.uniform(0.6, 0.9)) for _ in range(9)]
    + [(r.uniform(-90, 90), q + r.uniform(-2.5, 2.5), r.uniform(0.45, 0.7)) for q in (47.5, 94, 70, -96) for _ in range(9)]
    + [(69.5 + r.uniform(-3, 3), -66 + i * 9, r.uniform(0.45, 0.7)) for i in range(10)]
)
KOCSIK = (
    [(-80 + i * 6.1 + r.uniform(-0.5, 0.5), 25.2, 0) for i in range(27) if r.random() < 0.72 and not -44 < -80 + i * 6.1 < 0]
    + [(-85 + i * 6.0, -72.4, 0) for i in range(29) if r.random() < 0.62]
    + [(48.0, -60 + i * 6.3, 1) for i in range(12) if r.random() < 0.55]
    + [(-30.0, 27.8, 0), (22.0, -75.6, 0), (-58.0, -75.6, 0)]
)
EMBEREK = [(r.uniform(-36, 40), r.uniform(-64, 19)) for _ in range(54)] + [(r.uniform(-27, 6), r.uniform(14.2, 15.8)) for _ in range(14)]
EMBEREK = [p for p in EMBEREK if math.dist(p, KUT[:2]) > 6.4 and math.dist(p, OBELISZK[:2]) > 3 and math.dist(p, SZEM[:2]) > 27]
LAMPAK = [(-38.0, -12.0 - i * 13) for i in range(5)] + [(38.0, 16.0 - i * 13) for i in range(7)] + [(-8.0 + i * 15, -65.5) for i in range(3)]
PADOK = [(-22.0, -34.0, 0), (-2.0, -34.0, 0), (-22.0, -54.0, 0), (-2.0, -54.0, 0), (20.0, -8.0, 1), (20.0, -32.0, 1), (4.0, -8.0, 1), (4.0, -32.0, 1)]


def arnyekveg(x, y, h):
    e, n = arnyek(AZ, MAG, h)
    return x + e, y + n


if __name__ == "__main__":
    print(f"Nap: azimut {AZ:.2f}°, magasság {MAG:.2f}°")
    print("toronyárnyék vége:", arnyekveg(TORONY[0], TORONY[1], TORONY[4]), "hossz:", TORONY[4] / math.tan(math.radians(MAG)))
    print(len(HAZAK), len(FAK), len(KOCSIK), len(EMBEREK))
