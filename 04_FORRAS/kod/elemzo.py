"""A szöveg jelölőnyelvének elemzése: fejezetek listája, blokkokkal. Ugyanebből készül a PDF és a HTML."""

import glob
import hashlib
import os
import re

from forrasok import F

ITT = os.path.dirname(os.path.abspath(__file__))
SZ = os.path.join(ITT, "../szoveg")
CIM = "Az OSINT könyve"
FNEV = "Az_OSINT_konyve"
ALCIM = "Hogyan lesz nyilvános adatból igazolható tudás"
SZERZO = "Lizicska Péter Pál"
RESZEK = [("Első rész", "Alapok", 1), ("Második rész", "Módszer", 7), ("Harmadik rész", "Eszközök", 14), ("Negyedik rész", "Esetek", 23), ("Ötödik rész", "Gyakorlat", 30)]
FKULCS = sorted(F, key=lambda k: F[k].replace("*", "").lower())
FSZAM = {k: i + 1 for i, k in enumerate(FKULCS)}


HONAP = "január|február|március|április|május|június|július|augusztus|szeptember|október|november|december"


def tol_ig(m):
    """Nagykötőjel két szám között; dátum, iratszám, képazonosító kötőjele marad."""
    t = m[0]
    return t if re.search(r"\d-\d+-\d|[/A-Za-z]\S*\d-\d", t) else re.sub(r"(?<=\d)-(?=\d)", "–", t)


def szep(s):
    """Tipográfia: aposztróf, nagykötőjel, nem törhető szóközök. A webcímeket nem bántja."""
    if s.startswith("http"):
        return s
    s = s.replace("'", "’")
    s = re.sub(r"(?<!PUB )(?<!Law )(?<!\S)\S*\d-\d\S*", tol_ig, s)
    s = re.sub(r"(?<=\d) : (?=\d)", "\u00a0:\u00a0", s)
    s = re.sub(rf"\b({HONAP}) (?=\d)", "\\1\u00a0", s)
    s = re.sub(r"(?<=\d\?)-(?=\d)", "–", s)
    s = s.replace(" - ", " – ")
    s = re.sub(r"\bKr\. (e|u)\. (?=\d)", "Kr.\u00a0\\1.\u00a0", s)
    s = re.sub(r"(?<=\d) (?=\d{3}(?!\d))", "\u00a0", s)
    return re.sub(r"(?<=\d) (?=(méter|kilométer|milliárd|millió|nap|év|perc|óra|másodperc|fok|kt|km|m|cm|TB)\b)", "\u00a0", s)


def sor(s):
    """Soron belüli jelölés → [(típus, szöveg)]: t, i, b, c (hivatkozás), u (webcím), k (kód, változtatás nélkül), d (DOI)."""
    ki = []
    for d in re.split(r"(`[^`]+`|doi 10\.[^\s;]*[^\s;.,]|\*\*.+?\*\*|\*[^*]+\*|\[@[^\]]+\]|https?://[^\s;]+)", s):
        if not d:
            continue
        if d.startswith("`") and d.endswith("`"):
            ki.append(("k", d[1:-1]))
        elif d.startswith("[@"):
            ki.append(("c", [k.strip().lstrip("@") for k in d[1:-1].split(";")]))
        elif d.startswith("**"):
            ki.append(("b", szep(d[2:-2])))
        elif d.startswith("*") and d.endswith("*"):
            ki.append(("i", szep(d[1:-1])))
        elif d.startswith("http"):
            ki.append(("u", d))
        elif d.startswith("doi 10."):
            ki.append(("d", d[4:]))
        else:
            ki.append(("t", szep(d)))
    return ki


def mondatok(s):
    L = re.split(r"(?:(?<=[.?!\]])|(?<=[.?!][”)]))\s+(?=[A-ZÁÉÍÓÖŐÚÜŰ„*])", s.strip())
    ki = []
    for m in L:
        if ki and re.search(r"(\bKr|\bpl|\bJ|\d)\.$", ki[-1]) and not re.search(r"\d{3,4}\.$", ki[-1]) or ki and m.startswith("[@"):
            ki[-1] += " " + m
        else:
            ki.append(m)
    return [m for m in ki if m]


def lenyomatok():
    """A számozott fejezetek szövegfájljának SHA-256 lenyomata: [(fejezet, jelsor)]."""
    ki = []
    for f in sorted(glob.glob(f"{SZ}/[0-3][0-9].md")):
        with open(f, "rb") as h:
            ki.append((str(int(os.path.basename(f)[:2])), hashlib.sha256(h.read()).hexdigest()))
    return ki


def blokkok(txt, fej):
    ki, n = [], {"kep": 0, "tetel": 0, "tabla": 0, "tev": 0}
    for p in re.split(r"\n\s*\n", txt.strip()):
        p = p.strip()
        if p.startswith("## "):
            ki.append(("h2", p[3:]))
        elif m := re.match(r"\{([FAR]):(\w+)\|(.*)\}$", p, re.S):
            n["kep"] += 1
            ki.append(("kep", m[1], m[2], m[3], f"{fej}.{n['kep']}"))
        elif p.startswith("{TABLA|"):
            _, cim, r = p[1:-1].split("|", 2)
            R = [re.split(r";(?! )", x) for x in r.strip().split("\n")]
            n["tabla"] += 1
            for x in R:
                if len(x) != len(R[0]):
                    raise ValueError(f"{fej}: hibás táblasor {x}")
            ki.append(("tabla", cim, R[0], R[1:]))
        elif p.startswith("{BIZ|"):
            G = []
            for g in p[5:-1].split("|"):
                T = []
                for m_ in mondatok(g):
                    if len(G) == 2 and T and not m_.endswith("?"):  # a kérdéshez fűzött megjegyzés
                        T[-1] = (T[-1][0], T[-1][1] + " " + m_)
                        continue
                    n["tetel"] += 1
                    T.append((f"{fej}.{n['tetel']}", m_))
                G.append(T)
            ki.append(("biz", G))
        elif p.startswith("{LEP|"):
            _, cim, r = p[1:-1].split("|", 2)
            ki.append(("lep", cim, [x.strip() for x in r.strip().split("\n")]))
        elif p == "{LENYOMATOK}":
            ki.append(("leny", lenyomatok()))
        elif p.startswith("{TEVHIT|"):
            n["tev"] += 1
            _, a, b = p[1:-1].split("|")
            ki.append(("tev", n["tev"], a, b))
        elif p.startswith("{"):
            raise ValueError(f"{fej}: ismeretlen blokk: {p[:60]}")
        else:
            ki.append(("p", p))
    return ki


def fejezet(txt):
    s, _, t = txt.partition("\n")
    f, cim, lead = s[1:].split("|")
    return {"fej": f.strip(), "cim": cim, "lead": lead, "blokk": blokkok(t, f.strip())}


def beolvas():
    def olv(f):
        with open(f, encoding="utf-8") as h:
            return h.read()

    eleje = [fejezet(olv(f"{SZ}/{x}.md")) for x in ("00_elol", "00_szabaly")]
    fej = [fejezet(olv(f)) for f in sorted(glob.glob(f"{SZ}/[0-3][0-9].md"))]
    fug = [fejezet("#" + x) for x in re.split(r"(?m)^#(?=[A-Z]\|)", olv(f"{SZ}/90_fuggelek.md"))[1:]]
    return eleje, fej, fug


def tetelek(fej):
    """(fejezetszám, cím, [három csoport])."""
    return [(f["fej"], f["cim"], b[1]) for f in fej for b in f["blokk"] if b[0] == "biz"]


if __name__ == "__main__":
    e, f, g = beolvas()
    print(len(e), len(f), len(g), sum(len(x["blokk"]) for x in f))
    for a, c, G in tetelek(f):
        print(a, c, [len(x) for x in G])
