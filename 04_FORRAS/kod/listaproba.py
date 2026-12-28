"""Mennyi él még egy 2018-as eszközlistából? Csak a névfeloldást nézi, magukat a webhelyeket nem keresi föl.
Forrás: a nyilvános OSINT Framework listája (MIT-licenc), a 2018. november 15-i változat."""

import json
import os
import re
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor

ITT = os.path.dirname(os.path.abspath(__file__))
KUT = os.path.join(ITT, "../../05_KUTATAS")


def bejar(x):
    if x.get("url"):
        yield x["name"], x["url"]
    for y in x.get("children", []):
        yield from bejar(y)


def lista(f):
    with open(f, encoding="utf-8") as h:
        L = list(bejar(json.load(h)))
    return L, sorted({(urllib.parse.urlsplit(u.strip()).hostname or "").lower() for _, u in L} - {""})


def el(nev):
    """(név, van-e címe, válaszkód) a dns.google szerint; 0 = van ilyen név, 3 = nincs."""
    for _ in range(3):
        try:
            q = "https://dns.google/resolve?type=A&name=" + urllib.parse.quote(nev)
            k = urllib.request.Request(q, headers={"User-Agent": "research-client/1.0"})
            with urllib.request.urlopen(k, timeout=20) as v:
                J = json.load(v)
            return nev, any(a.get("type") == 1 for a in J.get("Answer", [])), J.get("Status")
        except OSError as e:
            hiba = str(e)
    return nev, None, hiba


if __name__ == "__main__":
    L, N = lista(KUT + "/web/cikkek/osintfw_2018.json")
    N = [n for n in N if re.fullmatch(r"[a-z0-9.-]+\.[a-z0-9-]+", n) and not re.fullmatch(r"[\d.]+", n)]
    with ThreadPoolExecutor(8) as p:
        R = list(p.map(el, N))
    ki = {
        "tetel": len(L),
        "nev": len(N),
        "nincs_nev": sum(r[2] == 3 for r in R),
        "nincs_cim": sum(r[1] is False and r[2] != 3 for r in R),
        "van_cim": sum(r[1] is True for r in R),
        "hiba": sum(r[1] is None for r in R),
        "reszlet": R,
    }
    with open(KUT + "/adat/listaproba.json", "w", encoding="utf-8") as h:
        json.dump(ki, h, ensure_ascii=False, indent=1)
    print({k: v for k, v in ki.items() if k != "reszlet"})
