"""Domborzat nyilvános magassági adatból (SRTM, 1 szögmásodperc): szintvonalak, látóhatár, fejezetsávok."""

import gzip
import math
import os
from functools import cache

import numpy as np

from svg import PAPIR, n2

DEM = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/dem")
MLAT = 111195.0  # egy szélességi fok, m


@cache
def csempe(nev="N46E017"):
    with gzip.open(f"{DEM}/{nev}.hgt.gz") as f:
        a = np.frombuffer(f.read(), ">i2").astype(np.float32)
    n = int(math.sqrt(a.size))
    a = a.reshape(n, n).copy()
    a[a < -100] = 0
    return a


def simit(a, k):
    for _ in range(k):
        b = np.pad(a, 1, mode="edge")
        a = (b[:-2, 1:-1] + b[2:, 1:-1] + b[1:-1, :-2] + b[1:-1, 2:] + 4 * b[1:-1, 1:-1]) / 8
    return a


def ablak(lat, lon, km_w, km_h, lepes=1, sim=3):
    """A lat, lon középpontú téglalap magasságai; a tömb első sora az északi szél."""
    a = csempe()
    n = a.shape[0] - 1
    la0, lo0 = math.floor(lat), math.floor(lon)
    dy, dx = km_h * 500 / MLAT, km_w * 500 / (MLAT * math.cos(math.radians(lat)))
    f = lambda q: int(round(q * n))  # noqa: E731
    y0, y1 = max(0, f(la0 + 1 - lat - dy)), min(n, f(la0 + 1 - lat + dy))
    x0, x1 = max(0, f(lon - lo0 - dx)), min(n, f(lon - lo0 + dx))
    return simit(a[y0 : y1 + 1, x0 : x1 + 1], sim)[::lepes, ::lepes]


def szintvonal(z, h):
    """Menetelő négyzetek: a h magasságú szintvonal törtvonalai (x, y) rácskoordinátákban."""
    f = z >= h
    k = f[:-1, :-1] * 1 + f[:-1, 1:] * 2 + f[1:, 1:] * 4 + f[1:, :-1] * 8
    I, J = np.nonzero((k > 0) & (k < 15))
    szom = {}

    def el(i, j, e):
        return {0: ("h", i, j), 1: ("v", i, j + 1), 2: ("h", i + 1, j), 3: ("v", i, j)}[e]

    par = {
        1: [(3, 0)],
        2: [(0, 1)],
        3: [(3, 1)],
        4: [(1, 2)],
        5: [(3, 0), (1, 2)],
        6: [(0, 2)],
        7: [(3, 2)],
        8: [(2, 3)],
        9: [(2, 0)],
        10: [(0, 1), (2, 3)],
        11: [(2, 1)],
        12: [(1, 3)],
        13: [(1, 0)],
        14: [(0, 3)],
    }
    for i, j in zip(I.tolist(), J.tolist(), strict=True):
        for a, b in par[int(k[i, j])]:
            p, q = el(i, j, a), el(i, j, b)
            szom.setdefault(p, []).append(q)
            szom.setdefault(q, []).append(p)

    def pont(p):
        t, i, j = p
        a, b = (z[i, j], z[i, j + 1]) if t == "h" else (z[i, j], z[i + 1, j])
        s = 0.5 if a == b else float(np.clip((h - a) / (b - a), 0, 1))
        return (j + s, i) if t == "h" else (j, i + s)

    ki, volt = [], set()
    for start in sorted(szom, key=lambda p: len(szom[p])):
        if start in volt:
            continue
        L, p = [], start
        while p is not None:
            volt.add(p)
            L.append(pont(p))
            p = next((q for q in szom[p] if q not in volt), None)
        if len(L) > 3 and math.dist(L[0], L[-1]) < 1.5:
            L.append(L[0])
        if len(L) > 7:
            ki.append(L)
    return ki


def rajzol(s, z, x, y, w, h, koz=10, alap=0, szin=PAPIR, lw=0.18, op=0.3, fo=5, foop=None, tures=0.12):
    """Szintvonalak a lapra: x, y a bal felső sarok, w × h mm. A rács lépése fokban egyforma, méterben nem."""
    k, m = w / (z.shape[1] - 1), h / (z.shape[0] - 1)
    d = {False: "", True: ""}
    for q0 in range(int(z.min() // koz + 1) * koz, int(z.max()) + 1, koz):
        if q0 <= alap:
            continue
        for L in szintvonal(z, q0 + 0.01):
            P = [(x + a * k, y + b * m) for a, b in L]
            ki = [P[0]]
            for q in P[1:]:
                if math.dist(q, ki[-1]) > tures * 4:
                    ki.append(q)
            if len(ki) > 3:
                d[q0 % (koz * fo) == 0] += "M" + "L".join(f"{n2(round(a, 2))} {n2(round(b, 2))}" for a, b in ki) + ("Z" if math.dist(P[0], P[-1]) < 0.2 else "")
    s.path(d[False], None, szin, lw, op=op)
    s.path(d[True], None, szin, lw * 2, op=foop or op)


@cache
def simitott(sim):
    return simit(csempe(), sim) if sim else csempe()


def latohatar(lat, lon, szem, az0, az1, lep=0.05, tav0=300, tav1=45000, sim=1):
    """A látóhatár magassági szöge (fok) az azimut függvényében, földgörbülettel és közepes fénytöréssel."""
    a = simitott(sim)
    n = a.shape[0] - 1
    la0, lo0 = math.floor(lat), math.floor(lon)

    def mag(la, lo):
        y, x = (la0 + 1 - la) * n, (lo - lo0) * n
        y, x = np.clip(y, 0, n - 1.001), np.clip(x, 0, n - 1.001)
        i, j = y.astype(int), x.astype(int)
        u, v = y - i, x - j
        return a[i, j] * (1 - u) * (1 - v) + a[i, j + 1] * (1 - u) * v + a[i + 1, j] * u * (1 - v) + a[i + 1, j + 1] * u * v

    d = np.arange(tav0, tav1, 25.0)
    h0 = float(mag(np.array([lat]), np.array([lon]))[0]) + szem
    A = np.arange(az0, az1 + lep / 2, lep)
    ki, tav = [], []
    for q in A:
        r = math.radians(q)
        la = lat + d * math.cos(r) / MLAT
        lo = lon + d * math.sin(r) / (MLAT * math.cos(math.radians(lat)))
        jo = (la > la0) & (la < la0 + 1) & (lo > lo0) & (lo < lo0 + 1)
        z = np.where(jo, mag(la, lo), 0) - d * d * 0.87 / (2 * 6371000)
        t = np.degrees(np.arctan2(z - h0, d))
        t[~jo] = -90
        i = int(np.argmax(t))
        ki.append(float(t[i]))
        tav.append(float(d[i]))
    return A, np.array(ki), np.array(tav)


def helyek(n=33):
    """A fejezetsávok kivágatai: változatos domborzatú, egymástól távoli ablakok."""
    L = []
    for la in np.arange(46.72, 46.97, 0.022):
        for lo in np.arange(17.10, 17.93, 0.05):
            z = ablak(la, lo, 8.8, 3.1, 4, 0)
            sz = float(z.std()) + 6 * float((z > 112).mean())
            L.append((sz, float(la), float(lo)))
    L.sort(reverse=True)
    L, ki = L[:110], []
    while len(ki) < n:
        q = max(L, key=lambda t: (min((math.hypot((t[1] - k[1]) * 111, (t[2] - k[2]) * 76) for k in ki), default=99), t[0]))
        ki.append(q)
        L.remove(q)
    return sorted(ki, key=lambda t: t[2])


if __name__ == "__main__":
    z = ablak(46.83, 17.47, 17.3, 12.3)
    print(z.shape, z.min(), z.max())
    print([(round(a), round(b, 3), round(c, 3)) for a, b, c in helyek()][:8])
