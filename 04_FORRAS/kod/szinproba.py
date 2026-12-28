"""Színek ellenőrzése: szomszédos színek távolsága ép és színtévesztő látással (OKLab), kontraszt a papíron.
szinproba.py "#hex,#hex,…" [papír]"""

import itertools
import sys

import numpy as np

M = {  # Machado és mtsai (2009), teljes mértékű színtévesztés, lineáris RGB
    "protanopia": [[0.152286, 1.052583, -0.204868], [0.114503, 0.786281, 0.099216], [-0.003882, -0.048116, 1.051998]],
    "deuteranopia": [[0.367322, 0.860646, -0.227968], [0.280085, 0.672501, 0.047413], [-0.011820, 0.042940, 0.968881]],
    "tritanopia": [[1.255528, -0.076749, -0.178779], [-0.078411, 0.930809, 0.147602], [0.004733, 0.691367, 0.303900]],
}


def lin(h):
    c = np.array([int(h.lstrip("#")[i : i + 2], 16) for i in (0, 2, 4)]) / 255
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def oklab(c):
    a = np.array([[0.4122214708, 0.5363325363, 0.0514459929], [0.2119034982, 0.6806995451, 0.1073969566], [0.0883024619, 0.2817188376, 0.6299787005]]) @ np.clip(c, 0, 1)
    return np.array([[0.2104542553, 0.793617785, -0.0040720468], [1.9779984951, -2.428592205, 0.4505937099], [0.0259040371, 0.7827717662, -0.808675766]]) @ np.cbrt(a)


def kontraszt(a, b):
    y = [float(lin(x) @ [0.2126, 0.7152, 0.0722]) for x in (a, b)]
    return (max(y) + 0.05) / (min(y) + 0.05)


def main():
    L = sys.argv[1].split(",")
    p = sys.argv[2] if len(sys.argv) > 2 else "#fbfaf6"
    rossz = 0
    for h in L:
        k = kontraszt(h, p)
        rossz += k < 3
        print(h, f"kontraszt a papíron {k:.1f}", "" if k >= 4.5 else "(csak vastag jelhez)")
    for a, b in itertools.combinations(L, 2):
        d = {"ép": 100 * np.linalg.norm(oklab(lin(a)) - oklab(lin(b)))}
        d |= {n: 100 * np.linalg.norm(oklab(np.array(m) @ lin(a)) - oklab(np.array(m) @ lin(b))) for n, m in M.items()}
        jo = d["ép"] >= 15 and min(d["protanopia"], d["deuteranopia"]) >= 8
        rossz += not jo
        print(a, b, " ".join(f"{n} {v:.0f}" for n, v in d.items()), "" if jo else "GYENGE")
    sys.exit(bool(rossz))


if __name__ == "__main__":
    main()
