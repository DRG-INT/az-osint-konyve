"""A renderek fénykorrekciója: eredeti marad, a javított a kesz/ mappába kerül."""

import glob
import os

import numpy as np
from PIL import Image

D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../03_KEPEK_RENDEREK")
os.makedirs(D + "/kesz", exist_ok=True)
for f in sorted(glob.glob(D + "/*.jpg")):
    n = os.path.basename(f)
    if n.endswith("_all.jpg"):
        continue
    a = np.asarray(Image.open(f).convert("RGB"), float) / 255
    fel = np.percentile(a, 99.3)
    a = np.clip(a / max(fel, 0.55) * 0.96, 0, 1)
    k = a.mean()
    cel = {"boritokep": 0.40, "ter_szem": 0.52, "cimkep": 0.36}.get(n[:-4], max(0.42, min(k, 0.58)))
    g = float(np.clip(np.log(cel) / np.log(max(k, 0.02)), 0.6, 1.7))
    a = a**g
    # enyhe S-görbe, hogy a kiemelés ne mossa ki az árnyékokat
    a = a + 0.10 * (a - 0.5) * (1 - (2 * a - 1) ** 2)
    Image.fromarray((np.clip(a, 0, 1) * 255).astype("uint8")).save(f"{D}/kesz/{n}", quality=90)
    print(n, f"{k:.2f} g={g:.2f}")
