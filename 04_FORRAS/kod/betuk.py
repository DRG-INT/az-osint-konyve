"""A változó Literata, Overpass és Overpass Mono betűkből rögzített vágatok készítése."""

import os

from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

B = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../betuk")
V = [
    ("Literata", "Literata", "Regular", {"wght": 400, "opsz": 11}),
    ("Literata", "Literata", "Bold", {"wght": 700, "opsz": 11}),
    ("Literata-Italic", "Literata", "Italic", {"wght": 400, "opsz": 11}),
    ("Literata-Italic", "Literata", "Bold Italic", {"wght": 700, "opsz": 11}),
    ("Literata", "Literata Cim", "Bold", {"wght": 650, "opsz": 60}),
    ("Overpass", "Overpass", "Regular", {"wght": 400}),
    ("Overpass", "Overpass", "Medium", {"wght": 550}),
    ("Overpass", "Overpass", "Bold", {"wght": 750}),
    ("Overpass", "Overpass", "ExtraBold", {"wght": 850}),
    ("Overpass-Italic", "Overpass", "Italic", {"wght": 400}),
    ("OverpassMono", "Overpass Mono", "Regular", {"wght": 420}),
    ("OverpassMono", "Overpass Mono", "Bold", {"wght": 700}),
]
SULY = {"Regular": 400, "Italic": 400, "Medium": 500, "Bold": 700, "Bold Italic": 700, "ExtraBold": 800}
for forras, csalad, st, tg in V:
    f = instantiateVariableFont(TTFont(f"{B}/valtozo/{forras}.ttf"), tg)
    ki = csalad.replace(" ", "") + "-" + st.replace(" ", "")
    for r in list(f["name"].names):
        if r.nameID in (1, 16):
            r.string = csalad
        elif r.nameID in (2, 17):
            r.string = st
        elif r.nameID == 4:
            r.string = f"{csalad} {st}"
        elif r.nameID == 6:
            r.string = ki
        elif r.nameID in (21, 22, 25):
            f["name"].names.remove(r)
    if "STAT" in f:
        del f["STAT"]
    f["OS/2"].usWeightClass = SULY[st]
    f["OS/2"].fsSelection = (1 if "Italic" in st else 0) | (32 if "Bold" in st else 0) | (64 if st == "Regular" else 0)
    f["head"].macStyle = (1 if "Bold" in st else 0) | (2 if "Italic" in st else 0)
    f.save(f"{B}/{ki}.ttf")
    cm = f.getBestCmap()
    print(ki, os.path.getsize(f"{B}/{ki}.ttf") // 1024, "KB", "hiányzik:", [c for c in "őűŐŰáéíóöúü–„”…·×°′″●◐○→≤≥≈§€" if ord(c) not in cm])
