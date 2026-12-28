"""A könyv számítógépes jelenetei Blenderrel (Cycles). Futtatás: blender -b -P render3d.py -- nev1 nev2 [--gyors]"""

import math
import os
import random
import sys

import bpy
import numpy as np
from mathutils import Euler, Vector

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ter

KOD = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(os.path.dirname(os.path.dirname(KOD)), "03_KEPEK_RENDEREK")
ARG = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
GYORS = "--gyors" in ARG
rnd = random.Random(7)


# ---------- alapok ----------
def uj(w=1800, h=1200, minta=80):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = "CYCLES"
    try:
        p = bpy.context.preferences.addons["cycles"].preferences
        p.compute_device_type = "METAL"
        p.get_devices()
        for d in p.devices:
            d.use = d.type == "METAL"
        s.cycles.device = "GPU"
    except Exception as e:
        print("CPU:", e)
    s.cycles.samples = 24 if GYORS else minta
    s.cycles.use_denoising = True
    s.cycles.max_bounces = 6
    s.cycles.volume_bounces = 1
    s.render.resolution_x, s.render.resolution_y = w, h
    s.render.resolution_percentage = 40 if GYORS else 100
    s.render.image_settings.file_format = "JPEG"
    s.render.image_settings.quality = 92
    s.view_settings.view_transform = "AgX"
    s.world = bpy.data.worlds.new("V")
    rnd.seed(7)
    return s


def anyag(nev, szin, durva=0.85, zaj=0.0, skala=3.0, szin2=None, bump=0.0, fem=0.0, atl=0.0, fold=None, emi=None, ero=0):
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    b = n["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*szin, 1)
    b.inputs["Roughness"].default_value = durva
    b.inputs["Metallic"].default_value = fem
    if atl:
        b.inputs["Transmission Weight"].default_value = atl
    if emi:
        b.inputs["Emission Color"].default_value = (*emi, 1)
        b.inputs["Emission Strength"].default_value = ero
    if zaj or bump:
        tc = n.new("ShaderNodeTexCoord")
        t = n.new("ShaderNodeTexNoise")
        t.inputs["Scale"].default_value = skala
        t.inputs["Detail"].default_value = 9
        t.inputs["Roughness"].default_value = 0.65
        li.new(tc.outputs["Object"], t.inputs["Vector"])
        if zaj:
            r = n.new("ShaderNodeValToRGB")
            r.color_ramp.elements[0].position = 0.5 - zaj / 2
            r.color_ramp.elements[1].position = 0.5 + zaj / 2
            r.color_ramp.elements[0].color = (*(szin2 or [c * 0.5 for c in szin]), 1)
            r.color_ramp.elements[1].color = (*szin, 1)
            li.new(t.outputs["Fac"], r.inputs["Fac"])
            li.new(r.outputs["Color"], b.inputs["Base Color"])
        if bump:
            t2 = n.new("ShaderNodeTexNoise")
            t2.inputs["Scale"].default_value = skala * 6
            t2.inputs["Detail"].default_value = 8
            li.new(tc.outputs["Object"], t2.inputs["Vector"])
            bu = n.new("ShaderNodeBump")
            bu.inputs["Strength"].default_value = bump
            bu.inputs["Distance"].default_value = 0.1
            li.new(t2.outputs["Fac"], bu.inputs["Height"])
            li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def kepanyag(nev, tomb, durva=0.8, bump=0.0):
    h, w = tomb.shape[:2]
    im = bpy.data.images.new(nev, w, h)
    a = np.ones((h, w, 4), dtype=np.float32)
    a[..., :3] = np.flipud(tomb)
    im.pixels = a.ravel()
    im.pack()
    m = bpy.data.materials.new(nev)
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    t = n.new("ShaderNodeTexImage")
    t.image = im
    b = n["Principled BSDF"]
    li.new(t.outputs["Color"], b.inputs["Base Color"])
    b.inputs["Roughness"].default_value = durva
    if bump:
        bu = n.new("ShaderNodeBump")
        bu.inputs["Strength"].default_value = bump
        li.new(t.outputs["Color"], bu.inputs["Height"])
        li.new(bu.outputs["Normal"], b.inputs["Normal"])
    return m


def halo(nev, v, f, m, sima=False, uv=None):
    me = bpy.data.meshes.new(nev)
    me.from_pydata([tuple(map(float, x)) for x in v], [], f)
    if uv:
        u = me.uv_layers.new()
        for p in me.polygons:
            for k, li in enumerate(p.loop_indices):
                u.data[li].uv = uv[k % len(uv)] if len(uv) < 5 else uv[me.loops[li].vertex_index]
    me.update()
    if sima:
        for p in me.polygons:
            p.use_smooth = True
    o = bpy.data.objects.new(nev, me)
    o.data.materials.append(m)
    bpy.context.scene.collection.objects.link(o)
    return o


def csonka(x, y, z, a, b, a2, b2, h, m, nev="kocka"):
    """Csonka gúla: alap a×b, tető a2×b2 (teljes méretek)."""
    v = [(x + s * p / 2, y + t * q / 2, zz) for zz, p, q in ((z, a, b), (z + h, a2, b2)) for s, t in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    return halo(nev, v, [(3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)], m)


def kocka(x, y, z, a, b, h, m):
    return csonka(x, y, z, a, b, a, b, h, m)


def leszed(o, w=0.05, seg=2):
    k = o.modifiers.new("b", "BEVEL")
    k.width, k.segments = w, seg
    return o


def gomb(x, y, z, r, m, sx=1, sy=1, sz=1, n=3):
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=n, radius=r, location=(x, y, z))
    o = bpy.context.object
    o.scale = (sx, sy, sz)
    o.data.materials.append(m)
    for p in o.data.polygons:
        p.use_smooth = True
    return o


def henger(x, y, z, r, h, m, r2=None, n=48, rot=(0, 0, 0), sima=True):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h, location=(x, y, z + h / 2), rotation=rot)
    o = bpy.context.object
    o.data.materials.append(m)
    if sima:
        for p in o.data.polygons:
            p.use_smooth = len(p.vertices) == 4
    return o


def forgat(prof, m, n=96, loc=(0, 0, 0)):
    v = [(r * math.cos(2 * math.pi * i / n), r * math.sin(2 * math.pi * i / n), z) for r, z in prof for i in range(n)]
    f = [(j * n + i, j * n + (i + 1) % n, (j + 1) * n + (i + 1) % n, (j + 1) * n + i) for j in range(len(prof) - 1) for i in range(n)]
    o = halo("forgas", v, f, m, True)
    if m.node_tree and any(x.type == "TEX_IMAGE" for x in m.node_tree.nodes):
        u = o.data.uv_layers.new()
        for p in o.data.polygons:
            for k, li in enumerate(p.loop_indices):
                vi = o.data.loops[li].vertex_index
                i, j = vi % n, vi // n
                uu = i / n + (1 if i == 0 and k in (1, 2) else 0)
                u.data[li].uv = (uu, prof[j][1] / prof[-1][1] if prof[-1][1] else 0)
    o.location = loc
    return o


def nap(az, mag, ero=4.0, szin=(1, 0.95, 0.85), szog=0.5):
    """az: azimut északtól keletre, fok; mag: magasság, fok. +y az észak."""
    d = bpy.data.lights.new("nap", "SUN")
    d.energy, d.color, d.angle = ero, szin, math.radians(szog)
    o = bpy.data.objects.new("nap", d)
    a, e = math.radians(az), math.radians(mag)
    v = Vector((math.sin(a) * math.cos(e), math.cos(a) * math.cos(e), math.sin(e)))
    o.rotation_euler = v.to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    return o


def pont(x, y, z, w, szin=(1, 0.6, 0.3), r=0.1, tip="POINT", cel=None, meret=1):
    d = bpy.data.lights.new("l", tip)
    d.energy, d.color = w, szin
    if tip == "AREA":
        d.size = meret
    else:
        d.shadow_soft_size = r
    o = bpy.data.objects.new("l", d)
    o.location = (x, y, z)
    if cel:
        o.rotation_euler = (Vector((x, y, z)) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    return o


def eg(felso, also, ero=1.0, tomb=None):
    n, li = bpy.context.scene.world.node_tree.nodes, bpy.context.scene.world.node_tree.links
    n.clear()
    ki, bg = n.new("ShaderNodeOutputWorld"), n.new("ShaderNodeBackground")
    bg.inputs["Strength"].default_value = ero
    tc = n.new("ShaderNodeTexCoord")
    if tomb is not None:
        h, w = tomb.shape[:2]
        im = bpy.data.images.new("eg", w, h, float_buffer=True)
        a = np.ones((h, w, 4), dtype=np.float32)
        a[..., :3] = np.flipud(tomb)
        im.pixels = a.ravel()
        im.pack()
        t = n.new("ShaderNodeTexEnvironment")
        t.image = im
        li.new(tc.outputs["Generated"], t.inputs["Vector"])
        li.new(t.outputs["Color"], bg.inputs["Color"])
    else:
        s, r = n.new("ShaderNodeSeparateXYZ"), n.new("ShaderNodeValToRGB")
        li.new(tc.outputs["Generated"], s.inputs["Vector"])
        li.new(s.outputs["Z"], r.inputs["Fac"])
        r.color_ramp.elements[0].color, r.color_ramp.elements[1].color = (*also, 1), (*felso, 1)
        r.color_ramp.elements[1].position = 0.8
        r.color_ramp.interpolation = "EASE"
        li.new(r.outputs["Color"], bg.inputs["Color"])
    li.new(bg.outputs["Background"], ki.inputs["Surface"])


def kod_(x, y, z, a, b, h, suruseg, szin=(1, 1, 1), g=0.4):
    m = bpy.data.materials.new("kod")
    m.use_nodes = True
    n, li = m.node_tree.nodes, m.node_tree.links
    n.clear()
    ki, s = n.new("ShaderNodeOutputMaterial"), n.new("ShaderNodeVolumeScatter")
    s.inputs["Density"].default_value = suruseg
    s.inputs["Color"].default_value = (*szin, 1)
    s.inputs["Anisotropy"].default_value = g
    li.new(s.outputs[0], ki.inputs["Volume"])
    return kocka(x, y, z, a, b, h, m)


def kamera(hely, cel, mm=35, fst=None, tav=None):
    d = bpy.data.cameras.new("k")
    d.lens = mm
    d.clip_end = 5000
    if fst:
        d.dof.use_dof = True
        d.dof.aperture_fstop = fst
        d.dof.focus_distance = tav or (Vector(hely) - Vector(cel)).length
    o = bpy.data.objects.new("k", d)
    o.location = hely
    o.rotation_euler = (Vector(hely) - Vector(cel)).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o


def zaj2(h, w, f, mag, okt=6):
    g = np.random.default_rng(mag)
    ki, amp, ossz = np.zeros((h, w)), 1.0, 0
    for _ in range(okt):
        r = g.random((f + 2, f + 2))
        y, x = np.linspace(0, f, h, endpoint=False), np.linspace(0, f, w, endpoint=False)
        yi, xi = y.astype(int), x.astype(int)
        ty, tx = (y - yi)[:, None], (x - xi)[None, :]
        ty, tx = ty * ty * (3 - 2 * ty), tx * tx * (3 - 2 * tx)
        ki += amp * ((r[yi][:, xi] * (1 - tx) + r[yi][:, xi + 1] * tx) * (1 - ty) + (r[yi + 1][:, xi] * (1 - tx) + r[yi + 1][:, xi + 1] * tx) * ty)
        ossz += amp
        amp *= 0.5
        f *= 2
    return ki / ossz


# ---------- növényzet ----------
def lombszin(nev="lomb", a=(0.07, 0.16, 0.03), b=(0.02, 0.06, 0.012)):
    return anyag(nev, a, 0.6, 0.5, 0.35, b)


def fa_halo(mag=14, lombr=5, level=2600, m_l=None, m_t=None, mr=0):
    r = random.Random(mr)
    v, f = [], []
    kozep = [(r.uniform(-1, 1) * lombr * 0.7, r.uniform(-1, 1) * lombr * 0.7, mag - lombr * 0.4 + r.uniform(-0.35, 0.5) * lombr, r.uniform(0.35, 0.6) * lombr) for _ in range(9)]
    for _ in range(level):
        cx, cy, cz, cr = r.choice(kozep)
        d = Vector((r.gauss(0, 1), r.gauss(0, 1), r.gauss(0, 0.8))).normalized() * cr * r.uniform(0.75, 1.05)
        p = Vector((cx, cy, cz)) + d
        e = Euler((r.uniform(-1, 1), r.uniform(-1, 1), r.uniform(0, 6.28)))
        me = r.uniform(0.22, 0.45)
        i = len(v)
        for q in ((-me, 0, 0), (0, -me * 0.45, 0.05), (me, 0, 0), (0, me * 0.45, 0.05)):
            w = Vector(q)
            w.rotate(e)
            v.append(p + w)
        f.append((i, i + 1, i + 2, i + 3))
    nl = len(f)
    for j in range(8):
        a = j * math.pi / 4
        for z, rr in ((-1, 0.55), (mag * 0.45, 0.3), (mag * 0.85, 0.12)):
            v.append(Vector((rr * math.cos(a), rr * math.sin(a), z)))
    b0 = nl * 4
    for j in range(8):
        k = (j + 1) % 8
        for s in (0, 1):
            f.append((b0 + j * 3 + s, b0 + k * 3 + s, b0 + k * 3 + s + 1, b0 + j * 3 + s + 1))
    me = bpy.data.meshes.new("fa")
    me.from_pydata([tuple(q) for q in v], [], f)
    me.materials.append(m_l)
    me.materials.append(m_t)
    for i, p in enumerate(me.polygons):
        p.material_index = 0 if i < nl else 1
    return me


def erdo(helyek, m_l=None, m_t=None, mag=14, lombr=5, level=2600, valt=4):
    m_l = m_l or lombszin()
    m_t = m_t or anyag("torzs", (0.16, 0.12, 0.08), 0.9, 0.4, 2)
    fak = [fa_halo(mag * (0.8 + 0.15 * i), lombr * (0.8 + 0.12 * i), level, m_l, m_t, i) for i in range(valt)]
    for x, y, z, s in helyek:
        o = bpy.data.objects.new("fa", rnd.choice(fak))
        o.location, o.scale = (x, y, z), (s, s, s * rnd.uniform(0.9, 1.15))
        o.rotation_euler[2] = rnd.uniform(0, 6.28)
        bpy.context.scene.collection.objects.link(o)


def fu(x0, x1, y0, y1, n, m, h=0.25):
    v, f = [], []
    for _ in range(n):
        x, y, a, hh = rnd.uniform(x0, x1), rnd.uniform(y0, y1), rnd.uniform(0, 6.28), h * rnd.uniform(0.5, 1.3)
        i = len(v)
        dx, dy = 0.02 * math.cos(a), 0.02 * math.sin(a)
        v += [(x - dx, y - dy, 0), (x + dx, y + dy, 0), (x + dy * 4 * rnd.uniform(-2, 2), y + dx * 4, hh)]
        f.append((i, i + 1, i + 2))
    halo("fu", v, f, m)


def mentes(nev):
    s = bpy.context.scene
    s.render.filepath = os.path.join(KI, ("_gyors_" if GYORS else "") + nev + ".jpg")
    bpy.ops.render.render(write_still=True)
    print("KESZ", nev, flush=True)


def rud(a, b, r, m, r2=None, n=8):
    a, b = Vector(a), Vector(b)
    d = b - a
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=d.length, location=(a + b) / 2, rotation=d.to_track_quat("Z", "Y").to_euler())
    o = bpy.context.object
    o.data.materials.append(m)
    return o


# ---------- a tér ----------
def burkolat():
    """Kőburkolat képe a térre: lapok, körök az obeliszk körül, világos sávok."""
    n = 2400
    x0, x1, y0, y1 = ter.TER
    g = np.random.default_rng(3)
    X, Y = np.meshgrid(np.linspace(x0, x1, n), np.linspace(y1, y0, n))
    lap = g.random((400, 400))[(np.floor(Y / 0.6).astype(int)) % 400, (np.floor(X / 0.9 + (np.floor(Y / 0.6) % 2) * 0.5).astype(int)) % 400]
    a = 0.40 + 0.055 * lap + 0.05 * (zaj2(n, n, 6, 5) - 0.5)
    fuga = ((Y / 0.6) % 1 < 0.07) | ((X / 0.9 + (np.floor(Y / 0.6) % 2) * 0.5) % 1 < 0.05)
    a = np.where(fuga, a * 0.72, a)
    d = np.hypot(X - ter.OBELISZK[0], Y - ter.OBELISZK[1])
    vil = ((d % 5.5) < 0.5) & (d < 23)
    vil |= (np.abs((X - x0) % 14.33 - 0.25) < 0.28) & (d >= 23)
    vil |= (np.abs((Y - y0) % 15 - 0.25) < 0.28) & (d >= 23)
    a = np.where(vil, a * 1.5 + 0.06, a)
    kep = np.stack([a * 1.02, a * 0.97, a * 0.88], -1)
    m = kepanyag("ko", np.clip(kep, 0, 1).astype(np.float32), 0.85)
    halo("burkolat", [(x0, y0, 0.02), (x1, y0, 0.02), (x1, y1, 0.02), (x0, y1, 0.02)], [(0, 1, 2, 3)], m, uv=[(0, 0), (1, 0), (1, 1), (0, 1)])


def haz(q, mf, mt, uveg, keret, sotet):
    x, y, w, d, fal, ger, ir, t = q
    kocka(x, y, 0, w - 0.02, d - 0.02, fal, mf)
    if t == 3:
        kocka(x, y, fal, w, d, 0.5, sotet)
        kocka(x, y, fal + 0.35, w - 0.8, d - 0.8, 0.18, mt)
        for _ in range(3):
            kocka(x + rnd.uniform(-0.3, 0.3) * w, y + rnd.uniform(-0.3, 0.3) * d, fal + 0.4, rnd.uniform(0.8, 2), rnd.uniform(0.8, 1.6), rnd.uniform(0.6, 1.3), keret)
    else:
        e, z0 = 0.45, fal - 0.15
        if ir == "x":
            v = [(x - w / 2, y - d / 2 - e, z0), (x + w / 2, y - d / 2 - e, z0), (x + w / 2, y, ger), (x - w / 2, y, ger), (x + w / 2, y + d / 2 + e, z0), (x - w / 2, y + d / 2 + e, z0)]
            tan = (ger - z0) / (d / 2 + e)
        else:
            v = [(x + w / 2 + e, y - d / 2, z0), (x + w / 2 + e, y + d / 2, z0), (x, y + d / 2, ger), (x, y - d / 2, ger), (x - w / 2 - e, y + d / 2, z0), (x - w / 2 - e, y - d / 2, z0)]
            tan = (ger - z0) / (w / 2 + e)
        halo("teto", v, [(0, 1, 2, 3), (3, 2, 4, 5), (0, 3, 5), (1, 4, 2)], mt)
        L = w if ir == "x" else d
        for _ in range(rnd.choice([1, 2, 2])):
            u, k = rnd.uniform(-0.38, 0.38) * L, rnd.uniform(-1.6, 1.6)
            cx, cy = (x + u, y + k) if ir == "x" else (x + k, y + u)
            kocka(cx, cy, ger - abs(k) * tan - 0.5, 0.7, 0.9, 2.0, keret)
        for _ in range(rnd.choice([0, 1, 2, 3])):
            u, k = rnd.uniform(-0.4, 0.4) * L, rnd.choice([-1, 1]) * rnd.uniform(1.8, 3.6)
            z = ger - abs(k) * tan + 0.06
            s = 1 if k > 0 else -1
            if ir == "x":
                v = [(x + u + a * 0.45, y + k + b * 0.6, z - s * b * 0.6 * tan) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
            else:
                v = [(x + k + b * 0.6, y + u + a * 0.45, z - s * b * 0.6 * tan) for a, b in ((-1, -1), (-1, 1), (1, 1), (1, -1))]
            halo("tetoablak", v, [(0, 1, 2, 3)], uveg)
    # ablakok mind a négy oldalon
    V, F, K, G = [], [], [], []
    szint = max(1, int(fal // 3.4))
    for old in range(4):
        L = w if old in (0, 2) else d
        n = max(1, int(L // 2.7))
        for i in range(n):
            u = (i + 0.5) / n * L - L / 2
            for sz in range(szint):
                z0, h_, b = (0.3, 2.5, 0.75) if sz == 0 else (1.1 + sz * fal / szint, 1.55, 0.5)
                for tar, lap, nov, ki in ((K, G, 0.14, 0.03), (V, F, 0, 0.06)):
                    j = len(tar)
                    for a, c in ((-1, 0), (1, 0), (1, 1), (-1, 1)):
                        uu, zz = u + a * (b + nov), z0 - nov + c * (h_ + 2 * nov)
                        tar.append([(x + uu, y - d / 2 - ki, zz), (x + w / 2 + ki, y + uu, zz), (x - uu, y + d / 2 + ki, zz), (x - w / 2 - ki, y - uu, zz)][old])
                    lap.append((j, j + 1, j + 2, j + 3))
    halo("keret", K, G, keret)
    halo("ablak", V, F, uveg)


def templom(fal, teto, sis, sotet, keret):
    x, y, a, h, cs = ter.TORONY
    hx, hy, hw, hd, hf, hg = ter.HAJO
    kocka(hx, hy, 0, hw, hd, hf, fal)
    e = 0.5
    v = [
        (hx - hw / 2, hy - hd / 2 - e, hf - 0.2),
        (hx + hw / 2, hy - hd / 2 - e, hf - 0.2),
        (hx + hw / 2, hy, hg),
        (hx - hw / 2, hy, hg),
        (hx + hw / 2, hy + hd / 2 + e, hf - 0.2),
        (hx - hw / 2, hy + hd / 2 + e, hf - 0.2),
    ]
    halo("hajoteto", v, [(0, 1, 2, 3), (3, 2, 4, 5), (0, 3, 5), (1, 4, 2)], teto)
    for i in range(5):
        for s in (-1, 1):
            kocka(hx - 11.5 + i * 5.6, hy + s * hd / 2, 0, 0.9, 1.5, hf - 1.4, keret)
            if i < 4:
                kocka(hx - 8.7 + i * 5.6, hy + s * (hd / 2 + 0.02), 3, 1.5, 0.1, 4.6, sotet)
    kocka(x, y, 0, a, a, h, fal)
    for z, k in ((0, 0.8), (9.5, 0.5), (18, 0.5), (h - 0.5, 0.9)):
        kocka(x, y, z, a + k, a + k, 0.55, keret)
    for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        q = a / 2 + 0.03
        for z, b, m_ in ((19.3, 1.7, 3.6), (11.6, 1.2, 2.6)):
            kocka(x + dx * q, y + dy * q, z, 0.12 if dx else b, 0.12 if dy else b, m_, sotet)
    kocka(x + a / 2, y, 0, 0.3, 2.6, 4.2, sotet)
    # óra: 17 óra 5 perc
    feher, fek = anyag("oralap", (0.85, 0.83, 0.76), 0.6), anyag("mutato", (0.02, 0.02, 0.02), 0.5)
    t = ter.IDO.hour + 2 + ter.IDO.minute / 60
    for ir in (0, 1):  # kelet, dél
        cx, cy = (x + a / 2 + 0.1, y) if ir == 0 else (x, y - a / 2 - 0.1)
        o = henger(cx, cy, 16.1 - 0.06, 1.55, 0.12, feher, rot=(0, math.pi / 2, 0) if ir == 0 else (math.pi / 2, 0, 0))
        o.location.z = 16.1

        def pk(sz, r_, ki_, ir=ir, cx=cx, cy=cy):
            g = math.radians(sz)
            u, zz = r_ * math.sin(g), 16.1 + r_ * math.cos(g)
            return (cx + ki_, cy + u, zz) if ir == 0 else (cx + u, cy - ki_, zz)

        for i in range(12):
            rud(pk(i * 30, 1.2, 0.1), pk(i * 30, 1.42, 0.1), 0.05, fek)
        rud(pk(0, 0, 0.13), pk((t % 12) * 30, 0.85, 0.13), 0.1, fek)
        rud(pk(0, 0, 0.16), pk((t % 1) * 360, 1.3, 0.16), 0.07, fek)
    s = csonka(x, y, h + 0.05, a - 0.4, a - 0.4, 0.12, 0.12, cs - h - 0.05, sis)
    s.name = "sisak"
    rud((x, y, cs - 0.2), (x, y, cs + 0.01), 0.05, keret)


def kocsi_halo(m_t, m_u, m_g):
    ki = []
    for k in range(len(m_t)):
        v, f, mi = [], [], []

        def dob(a, b, z0, z1, a2, b2, m, ex=0.0, v=v, f=f, mi=mi):
            j = len(v)
            for z, p, q in ((z0, a, b), (z1, a2, b2)):
                v.extend([(ex + s * p / 2, t_ * q / 2, z) for s, t_ in ((-1, -1), (1, -1), (1, 1), (-1, 1))])
            for q in ((3, 2, 1, 0), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)):
                f.append(tuple(j + i for i in q))
                mi.append(m)

        dob(4.3, 1.75, 0.28, 0.86, 4.2, 1.68, 0)
        dob(2.6, 1.55, 0.86, 1.36, 1.75, 1.3, 1, -0.15)
        dob(1.75, 1.3, 1.36, 1.41, 1.6, 1.2, 0, -0.15)
        for sx in (-1.35, 1.35):
            dob(0.62, 1.8, 0.0, 0.6, 0.5, 1.8, 2, sx)
        me = bpy.data.meshes.new("kocsi")
        me.from_pydata(v, [], f)
        for m in (m_t[k], m_u, m_g):
            me.materials.append(m)
        for i, p in enumerate(me.polygons):
            p.material_index = mi[i]
        ki.append(me)
    return ki


def ember(x, y, rot, m_n, m_f, m_b):
    s = rnd.uniform(0.94, 1.06)
    c, d = math.cos(rot), math.sin(rot)
    lep = rnd.uniform(0.05, 0.3)
    for o in (-1, 1):
        rud((x + o * 0.1 * -d + o * lep * c, y + o * 0.1 * c + o * lep * d, 0), (x + o * 0.09 * -d, y + o * 0.09 * c, 0.86 * s), 0.075, m_n, 0.1, 8)
        rud((x + o * 0.3 * -d - o * lep * c, y + o * 0.3 * c - o * lep * d, 0.84 * s), (x + o * 0.2 * -d, y + o * 0.2 * c, 1.42 * s), 0.04, m_f, 0.06, 8)
    rud((x, y, 0.82 * s), (x, y, 1.47 * s), 0.17, m_f, 0.2, 12)
    gomb(x, y, 1.63 * s, 0.12, m_b, 0.9, 0.9, 1.15, 2)


def terjelenet():
    ter.r.seed(5)
    eg((0.25, 0.42, 0.75), (0.75, 0.82, 0.9), 0.55)
    nap(ter.AZ, ter.MAG, 4.6, (1, 0.86, 0.66), 0.5)
    aszf = anyag("aszfalt", (0.16, 0.16, 0.165), 0.9, 0.5, 0.35, (0.115, 0.115, 0.12))
    halo("fold", [(-420, -420, 0), (420, -420, 0), (420, 420, 0), (-420, 420, 0)], [(0, 1, 2, 3)], aszf)
    burkolat()
    fu_ = anyag("gyep", (0.13, 0.2, 0.05), 0.95, 0.6, 0.5, (0.07, 0.12, 0.03))
    udvar = anyag("udvar", (0.3, 0.26, 0.2), 0.95, 0.6, 0.6, (0.2, 0.18, 0.13))
    for x, y, a, b, m in (
        (-70, 14, 44, 22, fu_),
        (-73, -38, 38, 40, fu_),
        (69.5, -24, 13, 92, udvar),
        (0, 48, 184, 12, udvar),
        (0, 94, 184, 12, udvar),
        (0, -96, 184, 10.5, udvar),
        (0, 115, 184, 8, udvar),
    ):
        kocka(x, y, 0, a, b, 0.05, m)
    jar = anyag("jarda", (0.36, 0.35, 0.33), 0.9, 0.4, 0.8, (0.29, 0.28, 0.27))
    for x, y, a, b in ((0, 28.9, 184, 2.2), (0, -78, 184, 2.2), (0, 23.0, 86, 2.0), (51, -24, 2.2, 94), (-46.5, -42, 9, 52), (-44, 12, 6, 20)):
        kocka(x, y, 0, a, b, 0.12, jar)
    feh = anyag("festek", (0.72, 0.72, 0.7), 0.8)
    for i in range(7):
        kocka(20 + i * 1.0, 26.0, 0.005, 0.5, 3.4, 0.02, feh)
        kocka(-20 + i * 1.0, -74.0, 0.005, 0.5, 5.2, 0.02, feh)
    for i in range(30):
        kocka(-88 + i * 6, -74.0, 0.004, 2.6, 0.14, 0.015, feh)
    cs = [anyag(f"cserep{i}", c, 0.85, 0.45, 1.4, tuple(q * 0.72 for q in c), 0.35) for i, c in enumerate(((0.42, 0.15, 0.075), (0.33, 0.115, 0.065), (0.17, 0.165, 0.17)))]
    cs.append(anyag("kavics", (0.36, 0.35, 0.33), 0.95, 0.5, 3, (0.27, 0.26, 0.25)))
    fa_ = [
        anyag(f"fal{i}", c, 0.9, 0.3, 0.5, tuple(q * 0.86 for q in c))
        for i, c in enumerate(((0.7, 0.58, 0.36), (0.66, 0.63, 0.55), (0.62, 0.42, 0.3), (0.52, 0.56, 0.5), (0.72, 0.68, 0.5), (0.45, 0.5, 0.56)))
    ]
    uveg = anyag("uveg", (0.03, 0.04, 0.05), 0.12)
    keret = anyag("keret", (0.62, 0.6, 0.55), 0.85)
    sotet = anyag("sotet", (0.05, 0.045, 0.04), 0.8)
    for i, q in enumerate(ter.HAZAK):
        haz(q, fa_[(i * 5 + i // 3) % 6], cs[q[7]], uveg, keret, sotet)
    templom(anyag("vakolat", (0.76, 0.68, 0.5), 0.9, 0.3, 0.4, (0.66, 0.59, 0.43)), cs[1], anyag("rez", (0.13, 0.27, 0.23), 0.55, 0.5, 0.8, (0.08, 0.18, 0.16), 0.2), sotet, keret)
    for i, (x, y, a, b, h) in enumerate(ter.FESZER):
        kocka(x, y, 0, a, b, h, fa_[(i * 7) % 6])
        kocka(x, y, h, a + 0.5, b + 0.5, 0.16, cs[(i * 3) % 4])
    # obeliszk és kút
    x, y, a, h = ter.OBELISZK
    kv = anyag("meszko", (0.7, 0.67, 0.58), 0.75, 0.3, 1.5, (0.55, 0.52, 0.45), 0.2)
    for k, (b, z) in enumerate(((a + 3.4, 0), (a + 2.2, 0.3), (a + 1.0, 0.6))):
        kocka(x, y, z, b, b, 0.32 + 0.6 * (k == 2), kv)
    csonka(x, y, 1.5, a * 0.72, a * 0.72, a * 0.42, a * 0.42, h - 2.6, kv)
    csonka(x, y, h - 1.1, a * 0.42, a * 0.42, 0.03, 0.03, 1.1, kv)
    x, y, r = ter.KUT
    forgat([(r, 0), (r, 0.7), (r - 0.55, 0.7), (r - 0.55, 0.1)], kv, 64, (x, y, 0))
    henger(x, y, 0.1, r - 0.55, 0.38, anyag("viz", (0.05, 0.16, 0.18), 0.05, 0.4, 2, (0.03, 0.1, 0.12), 0.3))
    forgat([(0.7, 0), (0.45, 0.5), (0.35, 1.7), (1.6, 2.1), (1.65, 2.2), (0.3, 2.15), (0.2, 3.1), (0.01, 3.3)], kv, 48, (x, y, 0))
    # vásári bódék
    pony = [anyag(f"p{i}", c, 0.8) for i, c in enumerate(((0.62, 0.09, 0.06), (0.8, 0.78, 0.72), (0.07, 0.22, 0.3), (0.72, 0.5, 0.1)))]
    for i, (x, y) in enumerate(ter.STAND):
        szin = (i * 3) % 4
        n = 8
        for k in range(n):
            x0, x1 = x - 2.1 + 4.2 * k / n, x - 2.1 + 4.2 * (k + 1) / n
            m = pony[szin] if k % 2 == 0 or i % 3 == 1 else pony[1]
            halo("ponyva", [(x0, y - 1.7, 2.25), (x1, y - 1.7, 2.25), (x1, y, 3.0), (x0, y, 3.0), (x1, y + 1.7, 2.25), (x0, y + 1.7, 2.25)], [(0, 1, 2, 3), (3, 2, 4, 5)], m)
        for sx in (-1.95, 1.95):
            for sy in (-1.6, 1.6):
                rud((x + sx, y + sy, 0), (x + sx, y + sy, 2.3), 0.04, keret)
        kocka(x, y - 1.0, 0.02, 3.6, 0.8, 0.9, anyag(f"pult{i}", (0.3, 0.2, 0.11), 0.8))
        for _ in range(9):
            kocka(x + rnd.uniform(-1.6, 1.6), y - 1.0 + rnd.uniform(-0.25, 0.25), 0.92, 0.35, 0.28, 0.16, rnd.choice(pony))
    # lámpák, padok
    vas = anyag("vas", (0.04, 0.045, 0.05), 0.5, fem=0.6)
    for x, y in ter.LAMPAK:
        rud((x, y, 0), (x, y, 5.2), 0.07, vas, 0.05)
        gomb(x, y, 5.4, 0.24, anyag("bura", (0.85, 0.82, 0.7), 0.4), n=2)
    pf = anyag("padfa", (0.28, 0.16, 0.08), 0.8)
    for x, y, i in ter.PADOK:
        a, b = (0.5, 1.9) if i else (1.9, 0.5)
        kocka(x, y, 0.4, a, b, 0.07, pf)
        for s in (-0.75, 0.75):
            kocka(x + (0 if i else s), y + (s if i else 0), 0.02, 0.1 if not i else 0.45, 0.45 if not i else 0.1, 0.4, vas)
    # fák
    lomb = [lombszin("l1", (0.1, 0.19, 0.035), (0.03, 0.08, 0.015)), lombszin("l2", (0.13, 0.2, 0.04), (0.045, 0.09, 0.018))]
    tor = anyag("torzs", (0.16, 0.12, 0.08), 0.9, 0.4, 2)
    fak = [fa_halo(13, 4.6 + 0.5 * i, 5200, lomb[i % 2], tor, i) for i in range(4)]
    for i, (x, y, s) in enumerate(ter.FAK):
        o = bpy.data.objects.new("fa", fak[i % 4])
        o.location, o.scale = (x, y, 0), (s, s, s)
        o.rotation_euler[2] = i * 1.7
        bpy.context.scene.collection.objects.link(o)
    # kocsik
    sz = [anyag(f"lakk{i}", c, 0.25) for i, c in enumerate(((0.6, 0.6, 0.6), (0.05, 0.05, 0.06), (0.75, 0.74, 0.72), (0.35, 0.04, 0.03), (0.05, 0.12, 0.28), (0.22, 0.24, 0.25), (0.5, 0.42, 0.1)))]
    kh = kocsi_halo(sz, uveg, sotet)
    for i, (x, y, ir) in enumerate(ter.KOCSIK):
        o = bpy.data.objects.new("kocsi", kh[(i * 3 + i // 4) % 7])
        o.location = (x, y, 0.02)
        o.rotation_euler[2] = ir * math.pi / 2 + (math.pi if i % 3 == 0 else 0)
        bpy.context.scene.collection.objects.link(o)
    # emberek
    ruha = [anyag(f"r{i}", c, 0.9) for i, c in enumerate(((0.5, 0.08, 0.06), (0.08, 0.14, 0.3), (0.65, 0.62, 0.55), (0.1, 0.1, 0.11), (0.6, 0.42, 0.12), (0.16, 0.3, 0.22), (0.7, 0.72, 0.75)))]
    bor = [anyag(f"b{i}", c, 0.7) for i, c in enumerate(((0.55, 0.36, 0.25), (0.4, 0.25, 0.16), (0.62, 0.43, 0.32)))]
    for i, (x, y) in enumerate(ter.EMBEREK):
        ember(x, y, i * 2.1, ruha[(i * 5 + 3) % 7], ruha[(i * 3) % 7], bor[i % 3])


def boritokep():
    """Merőleges légi kép: 176 × 246 m, 0,1 m képpontonként."""
    uj(1760, 2460, 170)
    terjelenet()
    d = bpy.data.cameras.new("k")
    d.type, d.ortho_scale, d.clip_end = "ORTHO", 246, 900
    o = bpy.data.objects.new("k", d)
    o.location = (0, 0, 400)
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o
    mentes("boritokep")


def ter_szem():
    uj(2100, 1330, 220)
    terjelenet()
    x, y, z = ter.SZEM
    kamera((x, y, z), (x - 74.3, y + 66.9, z + 7.5), 29)
    mentes("ter_szem")


def cimkep():
    """Munkaasztal: kinyomtatott légi kép, vonalzó, nagyító, jegyzet. Egység: centiméter."""
    uj(1500, 2097, 260)
    eg((0.5, 0.6, 0.75), (0.8, 0.8, 0.8), 0.22)
    # faasztal
    n = 1600
    X, Y = np.meshgrid(np.linspace(0, 1, n), np.linspace(0, 1, n))
    z = zaj2(n, n, 5, 11)
    er = 0.5 + 0.5 * np.sin((X * 46 + 7 * zaj2(n, n, 3, 2, 3) + 0.6 * z) * 2 * np.pi)
    a = 0.16 + 0.09 * er + 0.05 * z
    a *= 1 - 0.55 * (((X * 7) % 1) < 0.006)
    fa = kepanyag("asztal", np.clip(np.stack([a * 1.25, a * 0.78, a * 0.47], -1), 0, 1).astype(np.float32), 0.42, 0.05)
    halo("asztal", [(-75, -75, 0), (75, -75, 0), (75, 75, 0), (-75, 75, 0)], [(0, 1, 2, 3)], fa, uv=[(0, 0), (1, 0), (1, 1), (0, 1)])

    def lap(kep, x, y, w, h, fok, zz, m=None, hajl=0.35):
        """Enyhén hullámos papírlap."""
        if m is None:
            m = bpy.data.materials.new("lap")
            m.use_nodes = True
            no, li = m.node_tree.nodes, m.node_tree.links
            t = no.new("ShaderNodeTexImage")
            t.image = bpy.data.images.load(kep)
            li.new(t.outputs["Color"], no["Principled BSDF"].inputs["Base Color"])
            no["Principled BSDF"].inputs["Roughness"].default_value = 0.38
        k = 24
        v, f, uv = [], [], []
        c, s = math.cos(math.radians(fok)), math.sin(math.radians(fok))
        for j in range(k + 1):
            for i in range(k + 1):
                p, q = i / k - 0.5, j / k - 0.5
                dz = hajl * (abs(p * 2) ** 5 + abs(q * 2) ** 5) * (0.6 + 0.4 * math.sin(3 * p + 5 * q))
                v.append((x + p * w * c - q * h * s, y + p * w * s + q * h * c, zz + dz))
                uv.append((p + 0.5, q + 0.5))
        for j in range(k):
            for i in range(k):
                f.append((j * (k + 1) + i, j * (k + 1) + i + 1, (j + 1) * (k + 1) + i + 1, (j + 1) * (k + 1) + i))
        me = bpy.data.meshes.new("lap")
        me.from_pydata(v, [], f)
        u = me.uv_layers.new()
        for p_ in me.polygons:
            p_.use_smooth = True
            for li_ in p_.loop_indices:
                u.data[li_].uv = uv[me.loops[li_].vertex_index]
        me.materials.append(m)
        o = bpy.data.objects.new("lap", me)
        bpy.context.scene.collection.objects.link(o)

    kesz = os.path.join(KI, "kesz")
    feh = anyag("papir", (0.8, 0.78, 0.72), 0.8)
    # alsó lapok: szemmagasságú kép, jegyzetlap
    lap(None, 17, 27, 31, 21.5, -11, 0.1, feh, 0.2)
    lap(os.path.join(kesz, "ter_szem.jpg"), 17, 27, 29, 18.4, -11, 0.16, None, 0.2)
    lap(None, -4, -3, 38, 52.4, 6, 0.3, feh)
    lap(os.path.join(kesz, "boritokep.jpg"), -4, -3, 36.2, 50.6, 6, 0.36)
    # a légi képre rajzolt vonalak: az árnyék és a mérőkör
    piros = anyag("ceruza", (0.75, 0.06, 0.03), 0.6)
    c, s = math.cos(math.radians(6)), math.sin(math.radians(6))

    def kp(ex, ny):
        """A légi kép (méter) pontja az asztalon (cm)."""
        p, q = ex / 176 * 36.2, ny / 246 * 50.6
        return (-4 + p * c - q * s, -3 + p * s + q * c, 0.4)

    v0, v1 = kp(ter.TORONY[0], ter.TORONY[1]), kp(*ter.arnyekveg(ter.TORONY[0], ter.TORONY[1], ter.TORONY[4]))
    rud(v0, v1, 0.07, piros)
    for i in range(48):
        g0, g1 = 2 * math.pi * i / 48, 2 * math.pi * (i + 1) / 48
        a0, a1 = (kp(ter.OBELISZK[0] + 11 * math.cos(g), ter.OBELISZK[1] + 11 * math.sin(g)) for g in (g0, g1))
        rud(a0, a1, 0.06, piros)
    # vonalzó az árnyék mentén
    ac = anyag("acel", (0.62, 0.63, 0.65), 0.28, fem=1.0)
    fek = anyag("fekete", (0.02, 0.02, 0.02), 0.6)
    fok = math.degrees(math.atan2(v1[1] - v0[1], v1[0] - v0[0]))
    d = Vector((math.cos(math.radians(fok)), math.sin(math.radians(fok)), 0))
    m_ = Vector((-d.y, d.x, 0))
    p0 = Vector(v0) - m_ * 0.35 - d * 1.0
    o = kocka(0, 0, 0, 31, 2.9, 0.1, ac)
    o.location = p0 + d * 14.5 - m_ * 1.45 + Vector((0, 0, 0.12))
    o.rotation_euler[2] = math.radians(fok)
    for i in range(0, 291):
        h = 1.05 if i % 10 == 0 else 0.75 if i % 5 == 0 else 0.45
        q = p0 + d * (1.0 + i * 0.1) + Vector((0, 0, 0.225))
        rud(q, q - m_ * h, 0.012 if i % 10 else 0.02, fek, n=4)
    # nagyító az obeliszk fölött
    ox, oy, _ = kp(ter.OBELISZK[0] + 3, ter.OBELISZK[1] - 12)
    lz, hl = 6.2, 0.75
    uv = anyag("lencse", (0.98, 1, 0.99), 0.0, atl=1.0)
    uv.node_tree.nodes["Principled BSDF"].inputs["IOR"].default_value = 1.5
    gomb = (25 + hl * hl) / (2 * hl)
    iv = [(r, math.sqrt(gomb * gomb - r * r) - (gomb - hl)) for r in [0.001] + [5 * i / 24 for i in range(1, 24)]]
    prof = [(r, -z) for r, z in iv] + [(5.0, -0.02), (5.0, 0.02)] + [(r, z) for r, z in reversed(iv)]
    forgat(prof, uv, 96, (ox, oy, lz))
    bpy.ops.mesh.primitive_torus_add(major_radius=5.2, minor_radius=0.34, major_segments=96, minor_segments=20, location=(ox, oy, lz))
    t = bpy.context.object
    t.data.materials.append(anyag("rezgyuru", (0.62, 0.42, 0.16), 0.25, fem=1.0))
    for p_ in t.data.polygons:
        p_.use_smooth = True
    ir = Vector((0.62, -0.78, -0.3)).normalized()
    a0 = Vector((ox, oy, lz)) + ir * 5.4
    rud(a0, a0 + ir * 2.2, 0.32, t.data.materials[0], n=24)
    ny = rud(a0 + ir * 2.0, a0 + ir * 12.5, 0.6, anyag("nyel", (0.05, 0.03, 0.025), 0.3), 0.75, n=32)
    for p_ in ny.data.polygons:
        p_.use_smooth = True
    # ceruzák
    for (x, y), g, sz in (((-24, 19), 62, (0.75, 0.5, 0.06)), ((25, -13), 108, (0.62, 0.05, 0.03))):
        q = Vector((math.cos(math.radians(g)), math.sin(math.radians(g)), 0))
        p = Vector((x, y, 0.42))
        rud(p, p + q * 14.5, 0.38, anyag("ceruzatest", sz, 0.35), n=6)
        rud(p + q * 14.5, p + q * 16.4, 0.36, anyag("ceruzafa", (0.75, 0.55, 0.33), 0.8), 0.07, n=12)
        rud(p + q * 16.3, p + q * 16.8, 0.08, fek, 0.01, n=8)
    # füzet
    nb = 900
    vonal = np.full((nb, nb, 3), 0.86, dtype=np.float32) * np.array([1, 0.98, 0.92], dtype=np.float32)
    vonal[(np.arange(nb) % 36) < 2] *= np.array([0.72, 0.82, 0.92], dtype=np.float32)
    g = np.random.default_rng(4)
    for s_ in range(3, 21):
        y0, x = nb - s_ * 36 - 8, 70
        while x < nb - 90 - 260 * (s_ % 5 == 2):
            w = int(g.integers(20, 80))
            xs = np.arange(x, min(x + w, nb - 60))
            ys = (y0 + 6 * np.sin(xs / 3.1 + s_) + 3 * np.sin(xs / 1.7)).astype(int)
            for dy in (0, 1):
                vonal[np.clip(ys + dy, 0, nb - 1), xs] = (0.08, 0.1, 0.25)
            x += w + 16
        if s_ > 17:
            break
    lap(None, 22, 4, 15, 21, -7, 0.55, kepanyag("fuzet", vonal, 0.85), 0.5)
    # csésze
    por = anyag("porcelan", (0.75, 0.74, 0.7), 0.18)
    cs = (-23.5, 28)
    forgat([(0, 0), (6.6, 0.3), (7.6, 1.0), (7.5, 1.15), (3.2, 0.6), (0, 0.6)], por, 96, (*cs, 0.05))
    forgat([(0, 0.7), (2.6, 0.7), (3.6, 2.2), (4.2, 5.4), (4.25, 6.4), (4.05, 6.4), (3.95, 5.4), (3.4, 2.4), (0, 1.1)], por, 96, (*cs, 0.05))
    henger(cs[0], cs[1], 5.0, 3.85, 0.05, anyag("kave", (0.035, 0.015, 0.008), 0.08))
    bpy.ops.mesh.primitive_torus_add(major_radius=1.7, minor_radius=0.34, location=(cs[0] + 5.2, cs[1] - 1.5, 4.0), rotation=(math.pi / 2, 0, -0.3))
    ful = bpy.context.object
    ful.data.materials.append(por)
    for p_ in ful.data.polygons:
        p_.use_smooth = True
    pont(-62, 46, 70, 90000, (1, 0.8, 0.56), 4, cel=(0, 0, 0))
    pont(70, -40, 90, 38000, (0.75, 0.86, 1), 30, "AREA", (0, 0, 0), 60)
    d_ = bpy.data.cameras.new("k")
    d_.lens, d_.sensor_fit, d_.clip_end = 62, "VERTICAL", 2000
    o = bpy.data.objects.new("k", d_)
    hely, cel = Vector((2, -58, 118)), Vector((0.5, 2.5, 0))
    o.location, o.rotation_euler = hely, (hely - cel).to_track_quat("Z", "Y").to_euler()
    bpy.context.scene.collection.objects.link(o)
    bpy.context.scene.camera = o
    mentes("cimkep")


if __name__ == "__main__":
    for n in ARG:
        if not n.startswith("--"):
            globals()[n]()
