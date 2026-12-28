"""A könyv összeállítása. tordel.py [pdf|html|minden]"""

import base64
import html
import io
import json
import os
import re
import sys
from pathlib import Path

import typst
from PIL import Image

from elemzo import ALCIM, CIM, FKULCS, FNEV, FSZAM, HONAP, RESZEK, SZERZO, beolvas, sor, szep, tetelek
from forrasok import ADATOK, AJANLOTT, F
from nevek import NEVEK

ITT = os.path.dirname(os.path.abspath(__file__))
GY = os.path.abspath(os.path.join(ITT, "../.."))
FOTO = "/03_KEPEK_RENDEREK/fotok"
SZIN = ["petrol", "cinober", "lila", "okker", "tinta"]
HSZIN = {"petrol": "#0f6468", "cinober": "#a63a15", "lila": "#5a4a9c", "okker": "#80600f", "tinta": "#1c2430"}
EGESZ = set("dewey holmes jezsov jezsov2 grant badacsony csobanc monet fenton fenton2 lanchid corona sztereo vajdasag snowterkep nessie kartoteka titanic hszterkep".split())  # nem vágjuk
SZERZOK = {  # kézzel ellenőrzött szerzőnevek
    "titanic": "The Manchester Guardian, 1912. április 16.",
    "corona": "az Egyesült Államok légiereje",
    "caversham": "Yablochko",
    "lanchid": "id. Takács István",
    "torony": "az Egyesült Államok kormánya",
    "hszterkep": "National Geospatial-Intelligence Agency, az Australian Strategic Policy Institute adataival",
    "radiobp": "Fortepan / Rádió és Televízió Újság",
    "kozvetito": "Fortepan / Urbán Tamás",
    "kuba": "az amerikai kormány ismeretlen fényképésze",
    "rovidhullam": "Yle Arkisto",
    "haiti": "Sondra-Kay Kneen, U.S. Coast Guard",
    "kekgolyo": "az Apollo–17 személyzete, NASA",
}
HIANY = set()  # hiányzó képek: a végleges könyvben üresnek kell lennie


def fotoadat():
    with open(GY + FOTO + "/fotok.json", encoding="utf-8") as f:
        J = json.load(f)
    for x in J.values():
        x["szerzo"], x["cim"] = html.unescape(x["szerzo"]), html.unescape(x["cim"])
        x["cim"] = re.sub(r"(?<!\w)'", "‘", x["cim"]).replace("'", "’")
        a = re.sub(r"(Unknown author)+|Unknown artist|circa .*|No machine-readable author provided.*|\(talk\) \(Uploads\)", "", x["szerzo"]).strip(" .,")
        a = re.sub(r"\s*\(www\..*|\s*from .*|\s*https?://.*", "", a).strip(" .,")
        x["szerzo"] = a or "ismeretlen szerző"
        x["lic"] = {"Public domain": "közkincs", "CC0": "CC0, közkincsnek ajánlva"}.get(x["lic"], x["lic"])
    for k, v in SZERZOK.items():
        J[k]["szerzo"] = v
    return J


# ---------------- Typst ----------------
def te(s):
    return re.sub(r"^(\d+)\.", r"\1\\.", re.sub(r"([\\#$*_`<>@\[\]~/])", r"\\\1", s))


def zws(x):
    """Webcím, perjel után törhető."""
    return re.sub(r"(?<=/)(?!/|$)", "\u200b", te(x))


def tsor(s):
    s = re.sub(r"(?<=\d)-(?=[a-záéíóöőúüű])|(?<=[a-záéíóöőúüű])-(?=e\b)", "-\u2060", s)
    s = re.sub(r"(?<!\S)[a-z.-]+\.[a-z]{2,4}(?![\w/])", lambda m: m[0].replace("-", "-\u2060") if len(m[0]) < 30 else m[0], s)
    ki = ""
    for t, x in sor(s):
        if t == "c":
            ki = ki.rstrip(" ") + "~#hiv(" + ", ".join(str(n) for n in sorted(FSZAM[k] for k in x)) + ")"
        elif t == "u":
            ki += f'#link("{x}")[{zws(x)}]'
        elif t == "d":
            ki += f'#link("https://doi.org/{x}")[doi~{zws(x)}]'
        elif t == "k":
            ki += "#kod(" + json.dumps(x.replace("\u2060", ""), ensure_ascii=False) + ")"
        else:
            ki += {"t": te(x), "i": f"#emph[{te(x)}]", "b": f"#strong[{te(x)}]"}[t]
    # sor eleji különleges jel ne legyen felsorolás vagy cím
    return re.sub(r"^([-+=])", r"\\\1", ki)


def T(s):
    return "[" + tsor(s) + "]"


def arany(oszl, sorok):
    """Oszlopszélességek: a leghosszabb cella szerint, de a leghosszabb szó mindenhol elfér."""
    n = len(oszl)
    if any(not x for r in sorok for x in r):  # űrlap: a válasznak kell a hely
        e = min(max(len(r[0]) for r in sorok) * 1.55 + 5, 66)
        return "(" + ", ".join(f"{x:.2f}" for x in [e, *[(126 - e) / (n - 1)] * (n - 1)]) + ",)"
    R = [[re.sub(r"\[@[^\]]*\]|\*", "", x) for x in r] for r in [oszl, *sorok]]
    w = [max(max(len(r[i]) for r in R) ** 0.72, 3.2) for i in range(n)]
    szo = [max(len(z) for r in R for z in re.split(r"[ /-]", r[i])) * 1.72 + 4.5 for i in range(n)]  # mm, 8,7 pontos betűvel
    for _ in range(4):
        k = 126 / sum(w)
        w = [max(x * k, y) for x, y in zip(w, szo, strict=True)]
    return "(" + ", ".join(f"{x:.2f}" for x in w) + ",)"


def datumos(sorok):
    """A dátum egy sorban marad."""
    return [[x.replace(" ", "\u00a0") if re.fullmatch(rf"\d{{4}}\. ({HONAP})( \d{{1,2}}\.)?", x) else x for x in r] for r in sorok]


def ttabla(cim, oszl, sorok, m=None):
    sorok = datumos(sorok)
    c = f"[{tsor(cim)}]" if cim else "none"
    a = arany(oszl, sorok)
    urlap = any(not x for r in sorok for x in r)
    elo = "#kell(52mm)\n" if len(sorok) > 13 else ""

    def cella(x):
        return T(x) if x or not urlap else "[#v(5.6mm)]"

    return f"{elo}#tabla({c}, ({', '.join(T(x) for x in oszl)},), ({', '.join('(' + ', '.join(cella(x) for x in r) + ',)' for r in sorok)},), {a}{', meret: 8.2pt' if m else ''}{', egyben: true' if len(sorok) <= 13 else ''}{', racs: true' if urlap else ''})\n"


def keput(t, k):
    ut = keput0(t, k)
    if not os.path.exists(GY + ut):
        HIANY.add(ut)
        return "/03_KEPEK_RENDEREK/kesz/boritokep.jpg"
    return ut


def keput0(t, k):
    return {"F": f"{FOTO}/{k}.jpg", "A": f"/02_ILLUSZTRACIOK/{k}.svg", "R": f"/03_KEPEK_RENDEREK/kesz/{k}.jpg"}[t]


def meret(ut):
    if ut.endswith(".svg"):
        m = re.search(r'viewBox="\S+ \S+ ([\d.]+) ([\d.]+)"', Path(GY + ut).read_text(encoding="utf-8")[:3000])
        return float(m[1]), float(m[2])
    with Image.open(GY + ut) as i:
        return i.size


def tblokkok(L, m=1.0):
    """Blokkok szedése; két egymást követő, nem túl széles fénykép közös, egymás melletti képpárba kerül."""
    ki, i = [], 0
    while i < len(L):
        q = L[i : i + 2]
        if len(q) == 2 and all(b[0] == "kep" and b[1] == "F" for b in q):
            r = [w / h for w, h in (meret(keput(b[1], b[2])) for b in q)]
            if sum(r) <= 2.75:
                H = min(121 / sum(r), 92) * min(m, 1)
                ki.append("#keppar(" + ", ".join(f'("{keput(b[1], b[2])}", {H * x:.1f}mm, "{b[4]}", {T(b[3])})' for b, x in zip(q, r, strict=True)) + ")\n")
                i += 2
                continue
        ki.append(tblokk(L[i], m))
        i += 1
    return ki


def tblokk(b, m=1.0):
    if b[0] == "p":
        return tsor(b[1]) + "\n"
    if b[0] == "h2":
        return f"== {tsor(b[1])}\n"
    if b[0] == "kep":
        _, t, k, fel, sz = b
        ut = keput(t, k)
        w, h = meret(ut)
        if h / w > 1.12 and t != "A":
            return f'#kepalvo("{ut}", {min(78 * m, 118 * m * w / h, w / 5.6):.1f}mm, "{sz}", {T(fel)})\n'
        if t != "A" and k not in EGESZ and w / h > 1.05:
            return f'#kep("{ut}", 126mm, "{sz}", {T(fel)}, vag: {min(126 * h / w, max(81 * m, 90 * h / w)):.1f}mm)\n'
        if t != "A":
            return f'#kep("{ut}", {min(126, 86 * m * w / h, w / 5.6):.1f}mm, "{sz}", {T(fel)})\n'
        return f'#kep("{ut}", {min(126, 150 * w / h):.1f}mm, "{sz}", {T(fel)})\n'
    if b[0] == "tabla":
        return ttabla(b[1], b[2], b[3])
    if b[0] == "biz":
        return "#biz(" + ", ".join("(" + ", ".join(f'("{n}", {T(m)})' for n, m in g) + ",)" for g in b[1]) + ")\n"
    if b[0] == "lep":
        # rövid sorban nincs mit összetartani: így a szöveg betűre pontosan másolható marad
        return f"#lepesek({T(b[1])}, ({', '.join(T(x) if len(x) > 60 else T(x).replace(chr(0x2060), '') for x in b[2])},))\n"
    if b[0] == "leny":
        return "#lenyomatok((" + ", ".join(f'("{a}", "{h}")' for a, h in b[1]) + "))\n"
    if b[0] == "tev":
        return f"#tevhit({b[1]}, {T(b[2])}, {T(b[3])})\n"
    raise ValueError(b[0])


def fejtest(x, m):
    return tblokkok([b for b in x["blokk"] if b[0] != "biz"], m) + ["#place.flush()\n" + tblokk(b) for b in x["blokk"] if b[0] == "biz"]


def meretek():
    """Fejezetenként a fényképek nagyítása, az illeszt.py számolja."""
    f = os.path.join(ITT, "meretek.json")
    if not os.path.exists(f):
        return {}
    with open(f, encoding="utf-8") as h:
        return json.load(h)


def tpdf(oldal=None):
    e, fej, fug = beolvas()
    nagyitas = meretek()
    J = fotoadat()
    t = ['#import "/04_FORRAS/typst/sablon.typ": *', f'#show: konyv.with(cim: "{CIM}", szerzo: "{SZERZO}")']
    t.append(f"""#csendes
#v(62mm)
#align(center, text(font: sans, size: 19pt, weight: 800)[{CIM}])
#pagebreak()
#page(margin: 0mm)[#csendes #image("/03_KEPEK_RENDEREK/kesz/cimkep.jpg", width: 176mm, height: 246mm, fit: "cover")]
#csendes
#v(20mm)
#text(font: sans, size: 14pt, weight: 500)[{SZERZO}]
#v(20mm)
#block(par(first-line-indent: 0mm, justify: false, leading: 7.5mm, text(top-edge: "cap-height", bottom-edge: "baseline", font: sans, size: 50pt, weight: 800, fill: petrol)[Az OSINT\\ könyve]))
#v(7mm)
#block(width: 105mm, par(first-line-indent: 0mm, justify: false, text(size: 17pt, hyphenate: false, style: "italic")[{ALCIM}]))
#v(1fr)
#grid(columns: (auto, auto, auto), column-gutter: 9mm, ..((0, petrol, [biztos]), (1, arany, [valószínű]), (2, cinober, [nyitott])).map(((i, c, s)) => box[#kor(i, c, d: 4.6mm) #h(1mm) #text(font: sans, size: 10.5pt, s)]))
#v(4mm)
#par(first-line-indent: 0mm)[#text(font: sans, size: 10.5pt)[Minősítés: *doktrína* #h(4mm) {len(fej)} fejezet #h(4mm) {sum(len(g) for x in tetelek(fej) for g in x[2])} számozott tétel]]
#pagebreak()
#csendes
#v(1fr)
#[#set text(font: sans, size: 9.2pt)
#set par(first-line-indent: 0mm, justify: false, spacing: 1.1em)
*{CIM}* \\ {ALCIM}

Írta: {SZERZO}

Első kiadás, 2026. december

A szöveg, a rajzok, a térképek és a számítógépes jelenetek: © {SZERZO}, 2026

A fényképek szerzőit és felhasználási feltételeit a képjegyzék sorolja fel. A CC BY és CC BY-SA jelölésű képek a megnevezett licenc szerint szabadon felhasználhatók. A térképek alapja a Natural Earth közkincs adatállománya, a domborzaté a NASA SRTM-mérése. A többi felhasznált adat forrása a képjegyzék végén áll.

A könyv tájékoztat, jogi tanácsot nem ad. A jogszabályok 2026. decemberi állapotukban szerepelnek; konkrét ügyben a hatályos szöveg és szakember dönt.

Betűtípus: Literata (TypeTogether), Overpass és Overpass Mono (Delve Fonts). Mind SIL Open Font License.

A belső címképen: munkaasztal kinyomtatott légi képpel, számítógépes jelenet.]
#pagebreak()
""")
    # tartalom
    t.append(
        '#csendes\n#metadata("Tartalom")<fejcim>\n#v(12mm)\n#text(font: sans, size: 25pt, weight: 800)[Tartalom]\n#v(6mm)\n#[#set par(first-line-indent: 0mm, justify: false)\n#let s(l, a, b) = block(spacing: 2.5mm, grid(columns: (9mm, 1fr, 10mm), text(font: mono, size: 9pt, weight: 700, fill: cinober, a), link(label(l), b), align(right, text(font: mono, size: 9pt, context counter(page).at(label(l)).first()))))\n#let r(l, a, b) = block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[#link(label(l))[#a: #b]])'
    )
    for i, x in enumerate(e):
        t.append(f'#s("elo-{i}", [], {T(x["cim"])})')
    for i, (a, b, k) in enumerate(RESZEK):
        t.append(f'#r("resz-{i + 1}", {T(a)}, {T(b)})')
        v = RESZEK[i + 1][2] if i < 4 else 99
        t += [f'#s("fej-{x["fej"]}", [{x["fej"]}], {T(x["cim"])})' for x in fej if k <= int(x["fej"]) < v]
    t.append("#block(above: 5mm, below: 3mm, sticky: true, text(font: sans, weight: 700, size: 11.4pt, fill: petrol)[Függelék])")
    t += [f'#s("fug-{x["fej"]}", [{x["fej"]}], {T(x["cim"])})' for x in fug]
    veg = [("I", "Tételek jegyzéke"), ("J", "Források"), ("K", "Képjegyzék"), ("L", "Név- és tárgymutató")]
    t += [f'#s("fug-{a}", [{a}], {T(b)})' for a, b in veg]
    t.append("]")
    for i, x in enumerate(e):
        t.append(f'#nagycim({T(x["cim"])}, none, ide: "elo-{i}")')
        t += tblokkok(x["blokk"])
    for x in fej:
        n = int(x["fej"])
        for i, (a, b, k) in enumerate(RESZEK):
            if k == n:
                v = RESZEK[i + 1][2] if i < 4 else 99
                t.append(f"#place.flush()\n#pagebreak(weak: true)\n#resz({T(a)}, {T(b)}, {i + 1}, {SZIN[i]}, ({', '.join(f'({y["fej"]}, {T(y["cim"])})' for y in fej if k <= int(y['fej']) < v)},))")
        ri = max(i for i, r in enumerate(RESZEK) if r[2] <= n)
        t.append(f'{"" if any(r[2] == n for r in RESZEK) else "#place.flush()"}\n#fejezet({n}, "{szep(x["cim"])}", {T(x["lead"])}, c: {SZIN[ri]})')
        t += fejtest(x, nagyitas.get(x["fej"], 1.0))
    t.append("#place.flush()\n#set text(size: 10pt)\n#set par(first-line-indent: 0mm, spacing: 0.8em)")
    for x in fug:
        t.append(f'#nagycim("{szep(x["cim"])}", {T(x["lead"])}, jel: "{x["fej"]}", ide: "fug-{x["fej"]}")')
        t += tblokkok(x["blokk"])
    t.append('#nagycim("Tételek jegyzéke", [A fejezetek végén álló tételek fokozat szerint. Egy tétel addig él, amíg jól igazolt új adat fel nem váltja.], jel: "I", ide: "fug-I")')
    for i, (n, c) in enumerate((("Biztos", "petrol"), ("Valószínű", "okker"), ("Nyitott", "cinober"))):
        t.append(f"#block(above: 7mm, below: 3mm, sticky: true, fill: {c}, inset: (x: 2.4mm, y: 1.4mm), radius: 1mm, text(font: sans, fill: white, weight: 700, size: 11pt)[{n}])")
        for _, _, G in tetelek(fej):
            t += [f'#regi([{a}], {T(b)}, ide: "tet-{a.split(".")[0]}")' for a, b in G[i]]
    t.append('#nagycim("Források", [A szövegben álló számok ide mutatnak. A sorrend betűrendes.], jel: "J", ide: "fug-J")')
    t += [f'#regi([{FSZAM[k]}], {T(F[k])}, cimke: "f{FSZAM[k]}")' for k in FKULCS]
    t.append("== Amit még érdemes elolvasni")
    t += [f"#block(above: 1.9mm, below: 0mm, par(hanging-indent: 8mm, justify: false, first-line-indent: 0mm, text(size: 8.8pt, {T(x)})))" for x in AJANLOTT]
    t.append('#nagycim("Képjegyzék", [A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A többi ábra ehhez a könyvhöz készült.], jel: "K", ide: "fug-K")')
    t += [
        f'#regi([{b[4]}], [#link("{J[b[2]]["lap"]}")[#emph[{te(J[b[2]]["cim"])}]], {te(J[b[2]]["szerzo"])}, {te(J[b[2]]["lic"])}.], ide: "kep-{b[4]}")'
        for x in fej
        for b in x["blokk"]
        if b[0] == "kep" and b[1] == "F"
    ]
    t.append(ttabla("Az ábrák adatai", ["ábra", "adat", "forrás és licenc"], ADATOK))
    t.append("== Licencek")
    t.append(
        "CC BY: a szerző megnevezésével szabadon felhasználható. CC BY-SA: ugyanez, és a módosított kép csak azonos feltételekkel adható tovább. CC0 és közkincs: megkötés nélkül. A képek méretét igazítottuk, néhányat a laphoz vágtunk. A licencek szövege: creativecommons.org/licenses.".replace(
            "/", "\\/"
        )
    )
    t.append('#nagycim("Név- és tárgymutató", none, jel: "L", ide: "fug-L")')
    if oldal:
        t.append("#mutato((" + ", ".join(f"[{te(szep(n))} {', '.join(ugras(x) for x in o)}]" for n, o in oldal) + ",))")
    t.append(
        "#pagebreak()\n#csendes\n#v(1fr)\n#align(center)[#kor(0, petrol, d: 5mm) #h(3mm) #kor(1, arany, d: 5mm) #h(3mm) #kor(2, cinober, d: 5mm)\n#v(2mm)\n#text(font: sans, size: 9pt, fill: szurke)[Itt véget ér a könyv. Az ellenőrzés nem.]]\n#v(1fr)"
    )
    return "\n".join(t)


def tartomany(o):
    ki = []
    for p in o:
        if ki and ki[-1][1] == p - 1:
            ki[-1][1] = p
        else:
            ki.append([p, p])
    return [f"{a}–{b}" if b > a else str(a) for a, b in ki]


def ugras(o):
    """A mutató oldalszáma: kattintásra oda visz."""
    return f"#link((page: {o.split('–')[0]}, x: 0pt, y: 0pt))[{o}]"


def mutato(pdf):
    import pymupdf

    d = pymupdf.open(pdf)
    S, veg = [], len(d)
    for i, p in enumerate(d):
        s = p.get_text().replace("\u00ad", "").replace("’", "'").replace("ʼ", "'")
        if "I függelék" in s and i > 60:
            veg = i
            break
        S.append(re.sub(r"\s+", " ", re.sub(r"-\n", "", s)))
    ki = []
    for n, m in NEVEK:
        o = [i + 1 for i in range(8, veg) if re.search(m, S[i])]
        if o:
            ki.append((n, tartomany(o)))
        else:
            print("mutató: nincs találat:", n)
    return ki


def fordit(t, ut):
    p = GY + "/04_FORRAS/typst/konyv.typ"
    with open(p, "w", encoding="utf-8") as f:
        f.write(t)
    typst.compile(p, output=ut, root=GY, font_paths=[GY + "/04_FORRAS/betuk"], ignore_system_fonts=True)


def pdf():
    import pymupdf

    ut = GY + "/04_FORRAS/typst/belso.pdf"
    fordit(tpdf(), ut)
    fordit(tpdf(mutato(ut)), ut)
    d = pymupdf.open(ut)
    n = len(d)
    print("belív oldalszám:", n)
    return n


# ---------------- HTML ----------------
def hsor(s):
    ki = ""
    for t, x in sor(s):
        if t == "c":
            L = sorted(x, key=lambda k: FSZAM[k])
            ki = ki.rstrip(" ") + "\u00a0" + '<span class="hiv">[' + ", ".join(f'<a href="#f{FSZAM[k]}" title="{html.escape(F[k].replace("*", ""), True)}">{FSZAM[k]}</a>' for k in L) + "]</span>"
        elif t == "u":
            ki += f'<a href="{html.escape(x)}">{html.escape(x)}</a>'
        elif t == "d":
            ki += f'<a href="https://doi.org/{html.escape(x)}">doi {html.escape(x)}</a>'
        elif t == "k":
            ki += f"<code>{html.escape(x, False)}</code>"
        else:
            q = html.escape(x, False)
            ki += {"t": q, "i": f"<em>{q}</em>", "b": f"<strong>{q}</strong>"}[t]
    return ki


def b64(b, m):
    return f"data:{m};base64," + base64.b64encode(b).decode()


def hkep(ut, sz=1300, q=80):
    if ut.endswith(".svg"):
        with open(GY + ut, "rb") as f:
            return b64(f.read(), "image/svg+xml")
    with Image.open(GY + ut) as i:
        i = i.convert("RGB")
        i.thumbnail((sz, sz))
        b = io.BytesIO()
        i.save(b, "JPEG", quality=q, progressive=True, optimize=True)
    return b64(b.getvalue(), "image/jpeg")


def hsav(n):
    with open(f"{GY}/01_BORITO_ELOZEK/sav/fej_{n:02d}.svg", "rb") as f:
        return f'<img class="fsav" src="{b64(f.read(), "image/svg+xml")}" alt="" width="176" height="58" loading="lazy">'


def htabla(cim, oszl, sorok):
    sorok = datumos(sorok)
    c = f"<caption>{hsor(cim)}</caption>" if cim else ""
    o = " urlap" if any(not x for r in sorok for x in r) else ""
    return f'<div class="tk{o}" tabindex="0" role="region" aria-label="{html.escape(szep(cim or "Táblázat"), True)}"><table>{c}<thead><tr>{"".join(f"<th scope=col>{hsor(x)}</th>" for x in oszl)}</tr></thead><tbody>{"".join("<tr>" + "".join(f"<td>{hsor(x)}</td>" for x in r) + "</tr>" for r in sorok)}</tbody></table></div>'


def hblokk(b, J):
    if b[0] == "p":
        return f"<p>{hsor(b[1])}</p>"
    if b[0] == "h2":
        return f"<h3>{hsor(b[1])}</h3>"
    if b[0] == "kep":
        _, t, k, fel, sz = b
        ut = keput(t, k)
        w, h = meret(ut)
        alt = html.escape(re.sub(r"\[@[^\]]*\]|\*", "", szep(fel)), True)
        fo = f' <span class="szerzo">{html.escape(J[k]["szerzo"])}, {html.escape(J[k]["lic"])}</span>' if t == "F" else ""
        kl = ("rajz" if t == "A" else "foto") + (" allo" if h / w > 1.12 and t != "A" else "")
        return f'<figure class="{kl}" id="k{sz}"><div class="gorg"><img src="{hkep(ut)}" alt="{alt}" width="{w:.0f}" height="{h:.0f}" loading="lazy" decoding="async"></div><figcaption><b>{sz}.</b> {hsor(fel)}{fo}</figcaption></figure>'
    if b[0] == "tabla":
        return htabla(b[1], b[2], b[3])
    if b[0] == "biz":
        return (
            '<section class="biz"><h3>A fejezet tételei</h3>'
            + "".join(
                f'<div class="fk {k}"><h4>{n}</h4><ol>{"".join(f"<li><span>{a}</span>{hsor(m)}</li>" for a, m in g)}</ol></div>'
                for (n, k), g in zip((("Biztos", "bz"), ("Valószínű", "vz"), ("Nyitott", "ny")), b[1], strict=True)
            )
            + "</section>"
        )
    if b[0] == "lep":
        return f'<div class="lep"><h4>{hsor(b[1])}</h4><ol>{"".join(f"<li>{hsor(x)}</li>" for x in b[2])}</ol></div>'
    if b[0] == "leny":
        return htabla("", ["fejezet", "SHA-256"], [[a, f"`{h}`"] for a, h in b[1]]).replace('class="tk"', 'class="tk leny"')
    if b[0] == "tev":
        return f'<div class="tev"><b class="tn">{b[1]}</b><div><h3>{hsor(b[2])}</h3><p>{hsor(b[3])}</p></div></div>'
    raise ValueError(b[0])


CSS = """
:root{--p:#fbfaf6;--t:#1c2430;--sz:#5b6270;--v:#a63a15;--k:#0f6468;--h:#e6e3d8;--fd:#fff;color-scheme:light dark}
@media(prefers-color-scheme:dark){:root:not([data-m=v]){--p:#14191f;--t:#e6e8e6;--sz:#a5adb5;--v:#f0936e;--k:#74c5c2;--h:#2b333d;--fd:#f4f3ee}}
:root[data-m=s]{--p:#14191f;--t:#e6e8e6;--sz:#a5adb5;--v:#f0936e;--k:#74c5c2;--h:#2b333d;--fd:#f4f3ee}
*{box-sizing:border-box}html{scroll-behavior:smooth;scroll-padding-top:4rem}
body{margin:0;background:var(--p);color:var(--t);font:1.08rem/1.66 Literata,Georgia,serif;overflow-wrap:break-word;hyphens:auto}
a{color:var(--k)}h1,h2{font-family:Overpass,system-ui,sans-serif;font-weight:800;line-height:1.12;text-wrap:balance;hyphens:manual}h3,h4,figcaption,table,nav,.hiv,.biz,.sans,button{font-family:Overpass,system-ui,sans-serif}
.bor{min-height:100svh;display:flex;flex-direction:column;justify-content:flex-start;padding:max(3rem,8vh) 6vw;background:#1c2430 var(--kep) center bottom/cover no-repeat;color:#fbfaf6}
.bor h1{font-size:clamp(3rem,9vw,6.4rem);margin:.4rem 0 .6rem;font-weight:700}.bor p{hyphens:manual;text-wrap:balance;margin:0;font-size:clamp(1.15rem,2.4vw,1.6rem);max-width:28em}
@media(max-aspect-ratio:1/1){.bor{padding-top:2rem;background-image:linear-gradient(#1c2430ee,#1c243099 38%,#1c243000 60%,#1c2430cc),var(--kep)}.bor h1{font-size:clamp(2.6rem,12vw,6.4rem)}.bor h1+p{margin-top:auto}}
@media(min-aspect-ratio:1/1){.bor{background-size:auto 100%;background-position:right center;justify-content:center;padding-right:calc(72svh + 3vw)}.bor h1{font-size:clamp(2.4rem,min(8vw,calc((94vw - 72svh)/4.6)),6.4rem)}}
.sav{position:sticky;top:0;z-index:5;background:var(--p);border-bottom:1px solid var(--h);display:flex;gap:.8rem;align-items:center;padding:.4rem 1rem}
.sav b{font-family:Overpass,sans-serif;flex:1;min-width:0;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
button{font-size:1rem;color:var(--t);background:none;border:1px solid var(--sz);border-radius:.4rem;padding:.45rem .8rem;min-height:2.75rem;cursor:pointer}
:focus-visible{outline:3px solid var(--k);outline-offset:2px}
.lap{display:grid;grid-template-columns:minmax(0,1fr);max-width:78rem;margin:auto;gap:3rem;padding:0 1.2rem}
nav{font-size:1.02rem;line-height:1.35;padding:1rem 0}nav ol{list-style:none;margin:0;padding:0}nav li a{display:block;padding:.32rem .4rem;text-decoration:none;color:var(--t);border-radius:.3rem}nav li a:hover,nav a.itt{background:var(--h)}nav h2{font:700 1.02rem Overpass,sans-serif;color:var(--k);margin:1.1rem .4rem .3rem}nav span{display:inline-block;min-width:1.9em;color:var(--v);font-weight:700}
main{max-width:43rem;min-width:0;padding-bottom:6rem}
@media(max-width:62rem){nav{display:none}nav.ny{display:block}}
@media(min-width:62rem){.lap{grid-template-columns:17rem minmax(0,1fr)}nav{position:sticky;top:3.8rem;height:calc(100vh - 3.8rem);overflow:auto}#tb{display:none}}
.resz{background:var(--c);color:#fbfaf6;padding:4rem 2rem;margin:5rem 0 0;border-radius:.5rem}.resz h2{font-size:clamp(2.2rem,6vw,3.4rem);margin:.3rem 0 0}.resz p{margin:1rem 0 0}
article{padding-top:4.5rem}article>h2{font-size:clamp(2rem,5.4vw,2.9rem);margin:.5rem 0 .6rem}.lead{font-style:italic;font-size:1.3rem;line-height:1.45;color:var(--sz);margin:0 0 2rem}.sz{font-family:Overpass,sans-serif;font-weight:700;color:var(--v);margin:.7rem 0 0}
h3{font-size:1.4rem;line-height:1.25;color:var(--v);margin:2.4rem 0 .6rem;hyphens:manual}p{margin:0 0 1rem}
figure{margin:2.2rem 0}figure img{display:block;max-width:100%;height:auto;cursor:zoom-in}.rajz img{width:100%;background:#fbfaf6;padding:.7rem;border-radius:.3rem}.gorg{overflow-x:auto}@media(max-width:40rem){.rajz img{width:40rem;max-width:none}}.allo img{max-height:80vh;width:auto}figcaption{font-size:1rem;line-height:1.42;margin-top:.6rem}figcaption b{color:var(--v)}.szerzo{color:var(--sz)}
.hiv{font-size:.84em}.hiv a{text-decoration:none}
.tk{overflow-x:auto;margin:1.8rem 0}table{border-collapse:collapse;width:100%;font-size:1.02rem;line-height:1.35;hyphens:manual}caption{text-align:left;font-weight:700;padding:0 0 .5rem}th{background:#0f6468;color:#fff;text-align:left}th,td{padding:.5rem .65rem;vertical-align:top}tbody tr:nth-child(odd){background:color-mix(in srgb,var(--h) 45%,transparent)}.urlap td,.urlap th{border:1px solid var(--h)}.urlap td{height:3.4rem}.urlap td:first-child{width:46%}.leny td,.leny code{font:.86rem/1.4 "Overpass Mono",monospace;word-break:break-all}code,.leny td{font-variant-ligatures:none}.leny td{padding:.3rem .65rem}.napok img{background:#fbfaf6;border-radius:.3rem;padding:2px;width:3rem;height:3rem;max-width:none}
.biz{border-top:3px solid var(--t);margin-top:3rem;padding-top:.6rem;font-size:1.06rem;line-height:1.42}.biz h3{color:var(--t);margin:.3rem 0 1rem}.biz span a{color:inherit;text-decoration:none}.biz h4{margin:0;color:#fff;padding:.2rem .7rem;border-radius:.3rem;font-size:1rem;display:inline-block}.bz h4{background:#0f6468}.vz h4{background:#80600f}.ny h4{background:#a63a15}.lep{background:color-mix(in srgb,var(--h) 45%,transparent);padding:1.1rem 1.3rem;margin:1.8rem 0;border-radius:.3rem;font-family:Overpass,sans-serif;font-size:1.02rem;line-height:1.42}.lep h4{margin:0 0 .6rem;font-size:1.12rem;color:var(--k)}.lep ol{margin:0;padding-left:1.7rem}.lep li{margin:.4rem 0}.lep li::marker{font-family:"Overpass Mono",monospace;font-weight:700;color:var(--k)}.fsav{display:block;width:100%;height:auto;border-radius:.3rem;margin-bottom:1.6rem}.biz ol{list-style:none;padding:0;margin:.5rem 0 1.2rem}.biz li{padding-left:3.2rem;text-indent:-3.2rem;margin:.35rem 0}.biz li span{display:inline-block;width:3.2rem;text-indent:0;font-weight:700}
.tn{font:700 1.4rem/1.3 "Overpass Mono",sans-serif;color:var(--v)}.tev{display:grid;grid-template-columns:2.2rem 1fr;gap:.8rem;margin:1.8rem 0}.tev h3{margin:0 0 .3rem;color:var(--t)}.tev p{margin:0}
.reg{font-size:1.02rem;padding:0;list-style:none}.reg li{margin:.55rem 0;padding-left:3.2rem;text-indent:-3.2rem;line-height:1.42}.reg li>b{display:inline-block;width:3.2rem;text-indent:0;color:var(--k);font-family:Overpass,sans-serif}
dialog{border:0;padding:0;background:#fbfaf6;max-width:96vw;max-height:96vh}dialog img{display:block;max-width:96vw;max-height:92vh;width:auto;height:auto}dialog::backdrop{background:#000c}
@media(prefers-reduced-motion:reduce){html{scroll-behavior:auto}}
@media print{nav,.sav{display:none!important}.lap{display:block}article{break-before:page}figure,.biz .fk{break-inside:avoid}}
"""
JS = """
const n=document.querySelector('nav'),tb=document.getElementById('tb'),mb=document.getElementById('mb'),R=document.documentElement;
tb.onclick=()=>{const o=n.classList.toggle('ny');tb.setAttribute('aria-expanded',o);if(o)scrollTo({top:n.getBoundingClientRect().top+scrollY-70})};
n.addEventListener('click',e=>{if(e.target.closest('a')){n.classList.remove('ny');tb.setAttribute('aria-expanded',false)}});
const s=()=>R.dataset.m?R.dataset.m=='s':matchMedia('(prefers-color-scheme:dark)').matches;
const f=()=>mb.textContent=s()?'Világos':'Sötét';f();
mb.onclick=()=>{R.dataset.m=s()?'v':'s';f()};
const d=document.querySelector('dialog'),di=d.querySelector('img');
document.querySelectorAll('figure img').forEach(i=>{i.tabIndex=0;i.setAttribute('role','button');const g=()=>{di.src=i.src;di.alt=i.alt;const r=i.naturalWidth/i.naturalHeight;di.style.width=i.closest('.rajz')?`min(96vw,${92*r}vh)`:'';d.showModal()};i.onclick=g;i.onkeydown=e=>{if(e.key=='Enter'||e.key==' '){e.preventDefault();g()}}});
d.onclick=()=>d.close();
const c=document.getElementById('hol'),L=[...document.querySelectorAll('article')];
const o=new IntersectionObserver(E=>E.forEach(e=>{if(!e.isIntersecting)return;c.textContent=e.target.dataset.c;n.querySelectorAll('.itt').forEach(a=>a.classList.remove('itt'));const a=n.querySelector(`a[href="#${e.target.id}"]`);if(a)a.classList.add('itt')}),{rootMargin:'-15% 0px -80% 0px'});
L.forEach(a=>o.observe(a));
"""


def betucss():
    from fontTools import subset
    from fontTools.ttLib import TTFont

    ki = ""
    U = [*range(0x20, 0x180), 0x2018, 0x2019, 0x201C, 0x201D, 0x201E, 0x2013, 0x2014, 0x2026, 0xA0, 0x2BC, 0x160, 0x161, 0xD7]
    for f, n, w, st in (
        ("Literata-Regular", "Literata", 400, "normal"),
        ("Literata-Italic", "Literata", 400, "italic"),
        ("Literata-Bold", "Literata", 700, "normal"),
        ("Overpass-Regular", "Overpass", 400, "normal"),
        ("Overpass-Bold", "Overpass", 700, "normal"),
        ("Overpass-ExtraBold", "Overpass", 800, "normal"),
        ("Overpass-Italic", "Overpass", 400, "italic"),
        ("OverpassMono-Bold", "Overpass Mono", 700, "normal"),
    ):
        t = TTFont(f"{GY}/04_FORRAS/betuk/{f}.ttf")
        o = subset.Options(layout_features=["kern", "liga", "lnum", "mark", "mkmk"], flavor="woff2")
        s = subset.Subsetter(o)
        s.populate(unicodes=U)
        s.subset(t)
        t.flavor = "woff2"
        b = io.BytesIO()
        t.save(b)
        ki += f"@font-face{{font-family:'{n}';font-weight:{w};font-style:{st};font-display:swap;src:url({b64(b.getvalue(), 'font/woff2')}) format('woff2')}}"
    return ki


def fhtml():
    e, fej, fug = beolvas()
    J = fotoadat()
    veg = [("I", "Tételek jegyzéke"), ("J", "Források"), ("K", "Képjegyzék"), ("L", "Név- és tárgymutató")]
    nav, m = ["<ol>"], []

    def cikk(i, cim, test, elo=""):
        q = html.escape(szep(cim))
        m.append(f'<article id="{i}" data-c="{q}">{elo}<h2>{q}</h2>{test}</article>')

    for i, x in enumerate(e):
        nav.append(f'<li><a href="#elo{i}">{szep(x["cim"])}</a></li>')
        cikk(f"elo{i}", x["cim"], "".join(hblokk(b, J) for b in x["blokk"]))
    nav.append("</ol>")
    for i, (a, b, k) in enumerate(RESZEK):
        v = RESZEK[i + 1][2] if i < 4 else 99
        nav.append(f"<h2>{a}: {b}</h2><ol>")
        m.append(f'<section class="resz" style="--c:{HSZIN[SZIN[i]]}"><p class="sans">{a}</p><h2>{b}</h2></section>')
        for x in fej:
            if k <= int(x["fej"]) < v:
                nav.append(f'<li><a href="#fej{x["fej"]}"><span>{x["fej"]}</span>{hsor(x["cim"])}</a></li>')
                cikk(f"fej{x['fej']}", x["cim"], f'<p class="lead">{hsor(x["lead"])}</p>' + "".join(hblokk(y, J) for y in x["blokk"]), hsav(int(x["fej"])) + f'<p class="sz">{x["fej"]}. fejezet</p>')
        nav.append("</ol>")
    nav.append("<h2>Függelék</h2><ol>")
    for x in fug:
        nav.append(f'<li><a href="#fug{x["fej"]}"><span>{x["fej"]}</span>{hsor(x["cim"])}</a></li>')
        cikk(f"fug{x['fej']}", x["cim"], f'<p class="lead">{hsor(x["lead"])}</p>' + "".join(hblokk(y, J) for y in x["blokk"]), f'<p class="sz">{x["fej"]} függelék</p>')
    te_ = "".join(
        f'<div class="biz"><div class="fk {k}"><h4>{n}</h4><ol>{"".join(f"<li><span><a href='#fej{int(a.split('.')[0])}'>{a}</a></span>{hsor(b)}</li>" for _, _, G in tetelek(fej) for a, b in G[i])}</ol></div></div>'
        for i, (n, k) in enumerate((("Biztos", "bz"), ("Valószínű", "vz"), ("Nyitott", "ny")))
    )
    fo_ = (
        '<ul class="reg">'
        + "".join(f'<li id="f{FSZAM[k]}"><b>{FSZAM[k]}.</b> {hsor(F[k])}</li>' for k in FKULCS)
        + "</ul><h3>Amit még érdemes elolvasni</h3>"
        + "".join(f"<p>{hsor(x)}</p>" for x in AJANLOTT)
    )
    ke_ = (
        '<p class="lead">A fényképek a Wikimedia Commons gyűjteményéből valók, a cím a kép saját oldalára visz. A méretüket igazítottuk, a tartalmukon nem változtattunk. A többi ábra ehhez a könyvhöz készült.</p><ul class="reg">'
        + "".join(
            f'<li><b><a href="#k{b[4]}">{b[4]}</a></b> <a href="{html.escape(J[b[2]]["lap"])}">{html.escape(J[b[2]]["cim"])}</a>, {html.escape(J[b[2]]["szerzo"])}, {J[b[2]]["lic"]}.</li>'
            for x in fej
            for b in x["blokk"]
            if b[0] == "kep" and b[1] == "F"
        )
        + "</ul>"
        + htabla("Az ábrák adatai", ["ábra", "adat", "forrás és licenc"], ADATOK)
        + "<p>Betűtípus: Literata (TypeTogether), Overpass és Overpass Mono (Delve Fonts), mind SIL Open Font License.</p>"
    )
    sz = {x["fej"]: re.sub(r"\s+", " ", " ".join(str(b) for b in x["blokk"]) + x["lead"]).replace("\\'", "'") for x in [*fej, *fug]}
    ne_ = (
        '<ul class="reg">'
        + "".join(f"<li>{html.escape(szep(n))}: " + ", ".join(f'<a href="#{"fej" if k.isdigit() else "fug"}{k}">{k}</a>' for k, s in sz.items() if re.search(p, s)) + "</li>" for n, p in NEVEK)
        + "</ul>"
    )
    for (a, b), t in zip(veg, (te_, fo_, ke_, ne_), strict=True):
        nav.append(f'<li><a href="#fug{a}"><span>{a}</span>{b}</a></li>')
        cikk(f"fug{a}", b, t, f'<p class="sz">{a} függelék</p>')
    nav.append("</ol>")
    cim = f"{CIM}: {ALCIM.lower()}"
    t = f'<!DOCTYPE html>\n<html lang="hu"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>{CIM}</title><meta name="author" content="{SZERZO}"><meta name="description" content="{html.escape(cim)}"><style>{betucss()}{CSS}</style></head><body>'
    t += f'<header class="bor" style="--kep:url({hkep("/01_BORITO_ELOZEK/boritokep_meressel.jpg", 1900, 82)})"><p>{SZERZO}</p><h1>{CIM}</h1><p>{ALCIM}</p><p class="sans" style="margin-top:1.4rem;font-size:1.05rem">Minősítés: doktrína</p></header>'
    t += f'<div class="sav"><button id="tb" aria-expanded="false" aria-controls="tart">Tartalom</button><b id="hol">{CIM}</b><button id="mb">Sötét</button></div>'
    t += f'<div class="lap"><nav id="tart" aria-label="Tartalom">{"".join(nav)}</nav><main>{"".join(m)}</main></div><dialog aria-label="Nagyított kép"><img src="data:," alt=""></dialog><script>{JS}</script></body></html>'
    ut = f"{GY}/00_KESZ_KONYV/{FNEV}.html"
    with open(ut, "w", encoding="utf-8") as f:
        f.write(t)
    print("HTML:", round(os.path.getsize(ut) / 1e6, 1), "MB")


if __name__ == "__main__":
    mit = sys.argv[1] if len(sys.argv) > 1 else "minden"
    if mit in ("pdf", "minden"):
        pdf()
    if mit in ("html", "minden"):
        fhtml()
    print("HIÁNYZÓ KÉPEK:", len(HIANY), sorted(HIANY))
