"""Térképek Natural Earth (közkincs) partvonalból, Lambert-féle területtartó vetületben."""

import json
import math
import os
from functools import cache
from pathlib import Path

from svg import CINOBER, HPETROL, PAPIR, TINTA, S, n2

WEB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web")


@cache
def adat(f):
    return json.loads(Path(f"{WEB}/{f}").read_text(encoding="utf-8"))["features"]


def gyuruk(q):
    c = q["coordinates"]
    return {"Polygon": lambda: c, "MultiPolygon": lambda: [r for p in c for r in p], "LineString": lambda: [c], "MultiLineString": lambda: c}[q["type"]]()


class Terkep:
    """kozep: a vetület középpontja; bal, fent, km: a lap bal felső sarka és szélessége a vetületben."""

    def __init__(s, bal, fent, km, h, kozep=(20, 45), w=126, hatar=True, szel="#9fb3b3", hszin="#b9b4a6", viz=None):
        s.lo0, s.la0 = math.radians(kozep[0]), math.radians(kozep[1])
        s.bal, s.fent, s.k = bal, fent, w / km
        s.w, s.h = w, h
        s.s = S(w, h, viz or HPETROL)
        s.s.kivag(0, 0, w, h)
        if not viz:  # szárazföld belsejében a part nem kell
            s.reteg("ne_10m_land.json", PAPIR, szel, 0.18)
        if hatar:
            s.reteg("ne_50m_adm0.json", None, hszin, 0.25, "1.2 0.9")

    def p(s, lo, la):
        a, b = math.radians(lo) - s.lo0, math.radians(la)
        c = 1 + math.sin(s.la0) * math.sin(b) + math.cos(s.la0) * math.cos(b) * math.cos(a)
        q = 6371 * math.sqrt(2 / max(c, 1e-6))
        x = q * math.cos(b) * math.sin(a)
        y = q * (math.cos(s.la0) * math.sin(b) - math.sin(s.la0) * math.cos(b) * math.cos(a))
        return (x - s.bal) * s.k, (s.fent - y) * s.k

    def reteg(s, f, fill=None, st=None, lw=0.2, dash=None, szuro=None):
        d = ""
        for x in adat(f):
            if not x["geometry"] or szuro and not szuro(x["properties"]):
                continue
            for r in gyuruk(x["geometry"]):
                P = [s.p(*a[:2]) for a in r]
                if not any(-5 < a < s.w + 5 and -5 < b < s.h + 5 for a, b in P):
                    continue
                ki = []
                for a in P:
                    kint = not (-20 < a[0] < s.w + 20 and -20 < a[1] < s.h + 20)
                    if not ki or math.hypot(a[0] - ki[-1][0], a[1] - ki[-1][1]) > (12 if kint else 0.22):
                        ki.append(a)
                if len(ki) > 2 or not fill and len(ki) > 1:
                    d += "M" + "L".join(f"{n2(round(a, 2))} {n2(round(b, 2))}" for a, b in ki) + ("Z" if fill else "")
        s.s.path(d, fill, st, lw, dash)

    def folt(s, P, fill, op=0.55, st=None):
        """Lágy szélű terület sokszögpontokból (Catmull-Rom görbe)."""
        q = [s.p(*a) for a in P]
        n = len(q)
        d = f"M{n2(q[0][0])} {n2(q[0][1])}"
        for i in range(n):
            a, b, c, e = q[i - 1], q[i], q[(i + 1) % n], q[(i + 2) % n]
            d += f"C{n2(b[0] + (c[0] - a[0]) / 6)} {n2(b[1] + (c[1] - a[1]) / 6)} {n2(c[0] - (e[0] - b[0]) / 6)} {n2(c[1] - (e[1] - b[1]) / 6)} {n2(c[0])} {n2(c[1])}"
        s.s.path(d + "Z", fill, st, 0.3, op=op)

    def ir(s, lo, la, t, sz=8, szin=TINTA, f="M", al="c", rot=0, halo=PAPIR):
        x, y = s.p(lo, la)
        for i, q in enumerate(t.split("|")):
            s.s.txt(x, y + i * sz * 0.42, q, sz, f, al, szin, rot, halo)

    def pontok(s, L, szin=CINOBER, sz=8, r=0.95):
        """(név, lon, lat, igazítás, dx, dy)"""
        for n, lo, la, al, dx, dy in L:
            x, y = s.p(lo, la)
            s.s.circ(x, y, r, szin, PAPIR, 0.25)
            s.s.txt(x + (1.8 if al == "l" else -1.8 if al == "r" else 0) + dx, y + 1 + dy, n, sz, "M", al, halo=PAPIR)

    def ut(s, P, szin=CINOBER, lw=0.9, dash=None, hd=2.6):
        q = [s.p(*a) for a in P]
        d = f"M{n2(q[0][0])} {n2(q[0][1])}"
        for i in range(len(q) - 1):
            a, b, c, e = q[max(i - 1, 0)], q[i], q[i + 1], q[min(i + 2, len(q) - 1)]
            d += f"C{n2(b[0] + (c[0] - a[0]) / 6)} {n2(b[1] + (c[1] - a[1]) / 6)} {n2(c[0] - (e[0] - b[0]) / 6)} {n2(c[1] - (e[1] - b[1]) / 6)} {n2(c[0])} {n2(c[1])}"
        s.s.path(d, None, szin, lw, dash)
        if hd:
            (x1, y1), (x2, y2) = q[-2], q[-1]
            a = math.atan2(y2 - y1, x2 - x1)
            z = (x2 + hd * 0.6 * math.cos(a), y2 + hd * 0.6 * math.sin(a))
            s.s.poly([z] + [(z[0] - hd * math.cos(a + t), z[1] - hd * math.sin(a + t)) for t in (0.45, -0.45)], szin)

    def lepték(s, x, y, km):
        q = km * s.k
        s.s.line(x, y, x + q, y, TINTA, 0.45)
        for a in (x, x + q):
            s.s.line(a, y - 0.8, a, y + 0.8, TINTA, 0.45)
        s.s.txt(x + q / 2, y - 1.4, f"{km:,} km".replace(",", " "), 7.5, "R", "c", halo=HPETROL)
