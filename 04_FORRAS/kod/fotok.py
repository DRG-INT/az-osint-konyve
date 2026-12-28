"""A kiválasztott szabad licencű fotók letöltése és a képjegyzék adatainak kiírása."""

import io
import json
import os
import re
import subprocess
import time
import urllib.parse

from PIL import Image

ITT = os.path.dirname(os.path.abspath(__file__))
WEB = os.path.join(ITT, "../../05_KUTATAS/web/commons")
KI = os.path.join(ITT, "../../03_KEPEK_RENDEREK/fotok")
VAL = {
    "kartoteka": ("katalogus", 1),
    "kioszk": ("kioszk", 0),
    "olvasoterem": ("olvasoterem", 2),
    "moltke": ("moltke", 2),
    "donovan": ("donovan", 2),
    "caversham": ("caversham", 0),
    "omaha": ("omaha", 3),
    "iranymero": ("iranymero", 6),
    "rovidhullam": ("rovidhullam", 2),
    "mauzoleum": ("kreml", 2),
    "truman": ("truman", 1),
    "kuba": ("kuba", 2),
    "biblis": ("rferl", 0),
    "radiobp": ("hu_radio", 2),
    "webszerver": ("web", 1),
    "higgins": ("higgins", 0),
    "strasbourg": ("strasbourg", 0),
    "arcfel": ("arc", 9),
    "boston": ("boston", 9),
    "kamerak": ("kamera", 8),
    "iarchive": ("iarchive", 8),
    "mikrofilm": ("mikrofilm", 11),
    "dewey": ("truman", 12),
    "titanic": ("titanic", 0),
    "holmes": ("holmes", 7),
    "tetlock": ("tetlock", 0),
    "cottingley": ("cottingley", 0),
    "jezsov": ("jezsov", 0),
    "jezsov2": ("jezsov", 2),
    "grant": ("fotomanip", 3),
    "fenton": ("fenton", 1),
    "fenton2": ("fenton", 0),
    "badacsony": ("balaton", 2),
    "tapolcai": ("hu_tapolcai", 2),
    "totihegy": ("hu_tanuhegy", 2),
    "monet": ("monet", 8),
    "napora": ("napora", 12),
    "napora2": ("napora", 11),
    "corona": ("corona", 4),
    "elsokep": ("muhold", 2),
    "vajdasag": ("sentinel2", 9),
    "galamb": ("galamb", 0),
    "nadar": ("legifoto", 13),
    "sztereo": ("wegener", 4),
    "sar": ("sar", 0),
    "lavapalma": ("sentinel2", 2),
    "evergiven": ("evergiven", 0),
    "evergiven2": ("evergiven2", 1),
    "aiskijelzo": ("ais", 2),
    "torony": ("torony", 1),
    "kajman": ("bank", 4),
    "hmrc": ("panama2", 0),
    "kabel": ("kabel", 4),
    "internet": ("halozat", 2),
    "wmszerver": ("web", 2),
    "telefonok": ("okostelefon", 8),
    "ganarc": ("gan2", 0),
    "buk": ("buk", 8),
    "mh17hely": ("mh17", 8),
    "mh17emlek": ("mh17", 1),
    "patkanyok": ("macska", 0),
    "mandara": ("mandara", 3),
    "mandara2": ("mandara", 1),
    "bejrut": ("bejrut", 5),
    "rhosus": ("bejrut", 4),
    "kasgar": ("kasgar", 9),
    "hszterkep": ("hszincsiang", 2),
    "bucsa": ("bucsa2", 1),
    "snowterkep": ("snow", 4),
    "pumpa": ("kolera", 6),
    "haiti": ("haiti", 11),
    "haiti2": ("haiti", 0),
    "oszk": ("oszk", 0),
    "leveltar": ("hu_leveltar", 1),
    "kozvetito": ("hu_radio", 0),
    "mti": ("hu_mti", 1),
    "csobanc": ("hu_csobanc", 0),
    "nessie": ("nessie", 2),
    "kekgolyo": ("web", 3),
    "hosok": ("hosok", 0),
    "lanchid": ("lanchid", 2),
}


def letolt(u, ut, kesz):
    """Egy fájl letöltése; ha a szerver várakozást kér (Retry-After), kivárja."""
    for _ in range(5):
        r = subprocess.run(["curl", "-sL", "-D", ut + ".fej", "--max-time", "90", "-A", "research-client/1.0", u], capture_output=True, check=False).stdout
        with open(ut + ".fej", encoding="latin-1") as f:
            fej = f.read()
        os.remove(ut + ".fej")
        try:
            kesz(r)
            return True
        except (OSError, ValueError):
            m = re.findall(r"(?im)^retry-after:\s*(\d+)", fej)
            v = int(m[-1]) + 15 if m else 120
            print("várakozás", v, os.path.basename(ut), flush=True)
            time.sleep(v)
    print("HIÁNYZIK", ut, flush=True)
    return False


def main():
    os.makedirs(KI, exist_ok=True)
    with open(f"{WEB}/jeloltek.json", encoding="utf-8") as f:
        d = json.load(f)
    J = {}
    for k, (kat, i) in VAL.items():
        x = d[kat][i]
        J[k] = {"cim": re.sub(r"\.\w+$", "", x["cim"][5:]), "szerzo": x["szerzo"], "lic": x["lic"], "lap": x["lap"], "leiras": x["leiras"]}
    with open(f"{KI}/fotok.json", "w", encoding="utf-8") as f:
        json.dump(J, f, ensure_ascii=False, indent=1)
    alap = "https://commons.wikimedia.org/wiki/Special:FilePath/"
    for k, (kat, i) in VAL.items():
        x, ut = d[kat][i], f"{KI}/{k}.jpg"
        if os.path.exists(ut):
            continue

        def jpg(r, ut=ut):
            im = Image.open(io.BytesIO(r)).convert("RGB")
            im.thumbnail((1800, 1800))
            im.save(ut, quality=88)

        print(k, letolt(alap + urllib.parse.quote(x["cim"][5:]) + ("?width=1920" if x["w"] > 2000 else ""), ut, jpg), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
