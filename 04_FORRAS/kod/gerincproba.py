"""Hol készült a kép? A fénykép hegygerincét veti össze a magassági adatból számított látóhatárral.

A kép: a Tapolcai-medence, Korbély Barnabás felvétele. A program nem kap helyet, csak keresési területet.
"""

import json
import math
import os

import numpy as np
from PIL import Image

from domborzat import latohatar

ITT = os.path.dirname(os.path.abspath(__file__))
KEP = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok/tapolcai.jpg")
KI = os.path.join(ITT, "../../05_KUTATAS/adat/gerincproba.json")


def kepgerinc():
    """Az ég és a föld határa oszloponként (képpont)."""
    a = np.asarray(Image.open(KEP).convert("RGB"), dtype=float)
    h, w, _ = a.shape
    y = np.zeros(w)
    f = a.mean(2)
    for x in range(w):
        o = f[int(h * 0.12) : int(h * 0.36), max(0, x - 1) : x + 2].mean(1)
        d = o[:-6] - o[6:]  # az ég világosabb
        y[x] = int(h * 0.12) + 3 + int(np.argmax(d > 14)) if (d > 14).any() else np.nan
    return y


def illeszt(xs, ys, A, H):
    """Irány, látószög, döntés és magasság illesztése egy jelölt helyhez; az eltérés szórása képpontban."""
    legj = (9e9, None)
    for sk in np.arange(24, 42, 0.5):  # képpont fokonként
        for a0 in np.arange(A[0] + 1, A[-1] - (xs[-1] / sk) - 1, 0.25):
            hh = np.interp(a0 + xs / sk, A, H)
            M = np.stack([np.ones_like(xs), xs / 1000, -hh], 1)
            c, *_ = np.linalg.lstsq(M, ys, rcond=None)
            if c[2] <= 0:
                continue
            e = float(np.sqrt(np.mean((M @ c - ys) ** 2)))
            if e < legj[0]:
                legj = (e, (float(a0), float(sk), [float(q) for q in c]))
    return legj


def main():
    y = kepgerinc()
    xs = np.arange(20, len(y) - 20, 12, dtype=float)
    ys = np.array([np.nanmedian(y[int(x) - 4 : int(x) + 5]) for x in xs])
    jo = ~np.isnan(ys)
    xs, ys = xs[jo], ys[jo]
    print("gerincpontok:", len(xs), "y:", ys.min(), ys.max())
    la0, lo0 = 46.905, 17.47
    R = []
    lepes, sug, koz = 1.0, 5, (la0, lo0)
    for kor in range(4):
        n = int(sug / lepes)
        for i in range(-n, n + 1):
            for j in range(-n, n + 1):
                la = koz[0] + i * lepes / 111.2
                lo = koz[1] + j * lepes / (111.32 * math.cos(math.radians(la0)))
                try:
                    A, H, _ = latohatar(la, lo, 3, 135, 215, 0.1, 700, 40000)
                except (IndexError, ValueError):
                    continue
                e, p = illeszt(xs, ys, np.asarray(A), np.asarray(H))
                R.append((e, la, lo, p))
        if kor == 0:
            elso = [q[:3] for q in R]
        R.sort(key=lambda q: q[0])
        koz = (R[0][1], R[0][2])
        print(kor, lepes, [(round(q[0], 2), round(q[1], 4), round(q[2], 4)) for q in R[:4]], flush=True)
        sug, lepes = lepes * 1.5, lepes / 2.5
    with open(KI, "w", encoding="utf-8") as f:
        json.dump({"legjobb": R[:40], "elso": elso, "xs": xs.tolist(), "ys": ys.tolist()}, f)


if __name__ == "__main__":
    main()
