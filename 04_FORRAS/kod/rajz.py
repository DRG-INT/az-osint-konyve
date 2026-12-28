"""A könyv rajzai, első fele (alapok és módszer). rajz.py [név …]; név nélkül mindet elkészíti."""

import hashlib
import os
import sys

from svg import ARANY, CINOBER, HARANY, HCINOBER, HOMOK, HPETROL, KO, LILA, PAPIR, PETROL, SZURKE, TINTA, S
from terkepek import Terkep

ITT = os.path.dirname(os.path.abspath(__file__))
KI = os.path.join(ITT, "../../02_ILLUSZTRACIOK")
ADAT = os.path.join(ITT, "../../05_KUTATAS/adat")
OKKER = "#85620f"


def doboz(s, x, y, w, h, fill, cim, test="", csz=9.6, tsz=8, szin=TINTA, st=None, pad=2.6, r=0.8, lw=0.3):
    """Címkés doboz tördelt szöveggel; visszaadja az utolsó sor alját."""
    s.rect(x, y, w, h, fill, st, lw, r)
    yy = y + pad + csz * 0.27
    if cim:
        yy = s.tor(x + pad, yy, cim, w - 2 * pad, csz, "B", szin=szin) + 0.5
    if test:
        yy = s.tor(x + pad, yy, test, w - 2 * pad, tsz, "R", szin=szin)
    if yy - tsz * 0.35 > y + h + 0.3:
        print("TÚLLÓG a doboz szövege:", cim, round(yy - y - h, 1))
    return yy


def sorok(s, x, y, L, sz=8, f="R", al="l", szin=TINTA, sk=1.24, halo=None):
    for i, q in enumerate(L):
        s.txt(x, y + i * sz * 25.4 / 72 * sk, q, sz, f, al, szin, halo=halo)


# ---------- 1. fejezet ----------
def lepcsok():
    s = S(126, 66)
    a = "#8dbbb9"
    doboz(s, 0, 38, 39, 28, HPETROL, "Nyers adat", "Fénykép, cégadat, hajójel, útlezárás. Önmagában még semmit sem állít.")
    doboz(s, 43.5, 23, 39, 43, a, "Közölt információ", "Cikk, hivatali jelentés, adatbázis. Valaki már válogatott belőle és szerkesztette, a saját szempontja szerint.")
    doboz(
        s,
        87,
        8,
        39,
        58,
        PETROL,
        "Igazolt tudás",
        "Válasz egy előre föltett kérdésre, annak, akinek szüksége van rá. Megmondja, miből tudjuk, mennyire biztos, mi hiányzik, és mi cáfolná meg.",
        szin=PAPIR,
    )
    s.iv(20, 37, 42.4, 26, -0.28, CINOBER, 0.6, 2.6)
    s.iv(63, 22, 86, 11, -0.28, CINOBER, 0.6, 2.6)
    sorok(s, 1, 17.5, ["fölkutatás,", "válogatás"], 9, "M", szin="#94330f")
    sorok(s, 44.5, 4.2, ["lepárlás,", "átadás"], 9, "M", szin="#94330f")
    return s


# ---------- 2. fejezet ----------
def sedan():
    t = Terkep(-185, 92, 330, 80, (4.6, 49.2), viz="#f6f4ec")
    t.reteg("ne_10m_folyo.json", None, "#9cc0c0", 0.45)
    s = t.s
    t.ut([(4.36, 48.96), (4.03, 49.26), (4.37, 49.51), (4.77, 49.52), (4.94, 49.70)], CINOBER, 1.1, None, 3)
    t.ut([(5.75, 48.70), (5.16, 48.77), (4.95, 48.80)], PETROL, 1.1, "2.2 1.4", 0)
    t.ut([(5.12, 48.82), (5.16, 49.10), (5.02, 49.42), (4.97, 49.64)], PETROL, 1.1, None, 3)
    x, y = t.p(6.18, 49.12)
    s.circ(x, y, 4.4, None, PETROL, 0.9, "1.4 1.1")
    t.pontok(
        [
            ("Párizs", 2.35, 48.86, "l", 0, 0),
            ("Reims", 4.03, 49.26, "r", 0, 0),
            ("Châlons", 4.36, 48.96, "r", 0, 1),
            ("Rethel", 4.37, 49.51, "r", 0, -0.6),
            ("Sedan", 4.94, 49.70, "l", 1.6, -1),
            ("Metz", 6.18, 49.12, "c", 0, 7.4),
            ("Verdun", 5.38, 49.16, "l", 0, 0),
            ("Bar-le-Duc", 5.16, 48.77, "l", 0, 4.4),
        ],
        TINTA,
    )
    sorok(s, 2.5, 7, ["1. A Le Temps augusztus 23-án", "megírja: Mac-Mahon elindult.", "2. A londoni távirat 25-én", "Moltkénál van."], 8.2, "M", halo="#f6f4ec")
    sorok(s, 47, 27, ["Mac-Mahon serege"], 8, "I", szin="#94330f", halo=PAPIR)
    sorok(s, 80, 70.5, ["német seregek: nyugat felé,", "aztán jobbra kanyarodva"], 8, "I", szin="#0a4a4d", halo=PAPIR)
    sorok(s, 104, 29, ["Bazaine", "bekerítve"], 8, "I", szin="#0a4a4d", halo=PAPIR)
    t.lepték(4, 76, 50)
    s.vege()
    s.rect(0.15, 0.15, 125.7, 79.7, None, KO, 0.3)
    return s


# ---------- 3. fejezet ----------
def yale():
    s = S(126, 56)
    L = [
        ("90%", "Sherman Kent becslése, 1951 ősze", "A tanulmány valószínűleg nagyjából 90 százalékban helytálló.", HPETROL, "mennyire pontos a munka"),
        ("95%", "Truman, 1951. október 4.", "Minden információnk 95 százaléka köztulajdon volt.", HARANY, "mennyi a nyilvános adat"),
        ("95%", "Truman, percekkel később", "A titkos információink 95 százalékát kiadták az újságok.", HCINOBER, "mennyi a kiszivárgott titok"),
    ]
    for i, (n, c, t, f, m) in enumerate(L):
        x = i * 43.5
        s.rect(x, 0, 39, 44, f, r=0.8)
        s.txt(x + 3, 11.5, n, 27, "X")
        y = s.tor(x + 3, 17.5, c, 34, 8, "B")
        s.tor(x + 3, y + 1, t, 34, 8.4, "SI")
        s.tor(x + 3, 49, "A szám arról szól, " + m + ".", 36, 7.8, "R", szin=SZURKE)
        if i < 2:
            s.nyil(x + 39.4, 22, x + 43.2, 22, CINOBER, 0.7, 2.2)
    return s


# ---------- 4. fejezet ----------
def fordulat():
    L = [
        ("1995", "megnyílik az 1960-as évek kémműholdjainak képtára", "a"),
        ("2005", "megjelenik a Google Earth", "a"),
        ("2005", "az FBIS utóda, az Open Source Center megkezdi a működését", "s"),
        ("2006", "amerikai törvény határozza meg az OSINT fogalmát", "s"),
        ("2008", "ingyenessé válnak a Landsat műholdképei", "a"),
        ("2010", "Haiti: távoli önkéntesek térképezik a földrengés városát", "e"),
        ("2014", "az első Sentinel műhold; megalakul a Bellingcat; lelövik az MH17-et", "e"),
        ("2016", "Panama-iratok: 107 szerkesztőség egyetlen adathalmazon", "e"),
        ("2017", "a hágai bíróság videófelvételekre alapoz elfogatóparancsot", "s"),
        ("2018", "Zelevet: a BBC egy hegygerincből és árnyékból találja meg a helyet", "e"),
        ("2020", "Berkeley-jegyzőkönyv: szabályok a digitális nyílt forráshoz", "s"),
        ("2022", "Ukrajna: a háború kezdete a forgalmi térképen látszik", "e"),
        ("2023", "egy gépi álkép percekre megmozdítja a tőzsdét", "e"),
        ("2024", "az amerikai hírszerzés stratégiája: az OSINT az első lépés", "s"),
        ("2025", "a WHOIS helyére az RDAP lép", "a"),
    ]
    c = {"a": PETROL, "s": LILA, "e": CINOBER}
    s = S(126, 8 + len(L) * 6.3)
    x = 1.4
    for k, n in (("a", "adat és eszköz"), ("s", "szervezet és szabály"), ("e", "eset")):
        s.circ(x, 2.4, 1.3, c[k])
        x += 3 + s.txt(x + 2.6, 3.4, n, 8.4, "M") + 6
    s.line(17, 8, 17, s.h - 1, KO, 0.6)
    for i, (e, t, k) in enumerate(L):
        y = 11 + i * 6.3
        s.txt(1, y + 1.1, e, 9.4, "KB")
        s.circ(17, y, 1.5, c[k], PAPIR, 0.5)
        s.txt(21.5, y + 1.1, t, 8.6)
    return s


# ---------- 5. fejezet ----------
def jogfa():
    s = S(126, 108)

    def kerdes(x, y, w, h, t):
        s.rect(x, y, w, h, HPETROL, PETROL, 0.35, 1.6)
        s.tor(x + 3, y + 5, t, w - 6, 8.6, "M")

    def vege(x, y, w, h, c, t, f=HCINOBER):
        doboz(s, x, y, w, h, f, c, t, 9, 7.8, pad=2.4)

    K = [
        (0, "Zár, jelszó vagy tiltás megkerülése nélkül jutottál hozzá?"),
        (27, "Élő, azonosítható emberről szól?"),
        (54, "Van rá jogalapod? Leírtad az érdekmérlegelést, vagy újságírói, tudományos célod van?"),
        (81, "Különleges adat? Egészség, vallás, politikai vélemény, szexuális élet, biometria."),
    ]
    for y, t in K:
        kerdes(0, y, 68, 15 if y < 50 else 17, t)
    for y, u, igen in ((15, 27, "igen"), (42, 54, "igen"), (71, 81, "igen")):
        s.nyil(20, y + 0.4, 20, u - 0.4, PETROL, 0.6, 2.4)
        s.txt(23, (y + u) / 2 + 1, igen, 8.4, "B", szin=PETROL)
    J = [
        (0, 21, "Állj meg", "Tiltott adatszerzés vagy jogosulatlan belépés lehet. A cél nem menti.", "nem", HCINOBER),
        (27, 21, "Más kérdés jön", "Szerzői jog, adatbázis-védelem, üzleti titok. Idézni szabad, átmásolni nem mindig.", "nem", HARANY),
        (54, 21, "Ne gyűjtsd", "A nyilvános nem azonos a szabadon felhasználhatóval.", "nem", HCINOBER),
        (81, 27, "Szűk kivétel", "Csak a GDPR 9. cikkének kivételeivel, például ha az érintett maga hozta nyilvánosságra.", "igen", HCINOBER),
    ]
    for y, h, c, t, m, f in J:
        s.nyil(68.4, y + 7, 81.6, y + 7, CINOBER, 0.6, 2.4)
        s.txt(74.6, y + 5.4, m, 8.4, "B", "c", "#94330f")
        vege(82, y, 44, h, c, t, f)
    s.tor(0, 102.6, "Ha nem: csak annyit tegyél el, amennyi a kérdéshez kell, és írd le, meddig őrzöd.", 74, 8.6, "M")
    return s


# ---------- 6. fejezet ----------
def karmatrix():
    s = S(126, 78)
    x0, y0, w, h = 25, 9, 32.6, 20
    F = [
        [("Közöld", HPETROL), ("Közöld, kitakarva", HPETROL), ("Előbb a védelem,\naztán a közlés", HARANY)],
        [("Közöld, ha pontos", HPETROL), ("Kérdezd meg\naz érintettet", HARANY), ("Ne közöld,\nadd át illetékesnek", HCINOBER)],
        [("Fölösleges", HOMOK), ("Ne közöld", HCINOBER), ("Ne is gyűjtsd", HCINOBER)],
    ]
    P = [
        ["cég tulajdonosa,", "középület állapota"],
        ["tanú arca a", "háttérben"],
        ["menedékhely,", "forrás kiléte"],
        ["vita egy", "üzletben"],
        ["névtelen hozzá-", "szóló kiléte"],
        ["gyanúsított neve", "ítélet előtt"],
        ["nyaralási kép", ""],
        ["volt házastárs", "új lakcíme"],
        ["valaki napi", "útvonala"],
    ]
    for j, t in enumerate(["alig árthat", "kellemetlen", "súlyos veszély"]):
        s.txt(x0 + j * (w + 1) + w / 2, 5.6, t, 8.2, "M", "c")
    for i, t in enumerate([("fontos", "közügy"), ("részben", "közügy"), ("puszta", "kíváncsiság")]):
        sorok(s, 21, y0 + i * (h + 1.2) + 9, t, 8.6, "M", "r")
        for j in range(3):
            c, f = F[i][j]
            x, y = x0 + j * (w + 1), y0 + i * (h + 1.2)
            s.rect(x, y, w, h, f, r=0.8)
            sorok(s, x + 2.2, y + 4.6, c.split("\n"), 8.8, "B")
            sorok(s, x + 2.2, y + 13.2, [q for q in P[i * 3 + j] if q], 7.8, "I", szin="#3c4553")
    s.txt(x0 + 51, 77.4, "mekkora kárt okozhat a közlés", 8.4, "R", "c", SZURKE)
    return s


# ---------- 7. fejezet ----------
def kor():
    s = S(126, 90)
    w, h = 36, 15
    L = [
        ("Kérdés", "mit akarunk, és miért", 63, 8),
        ("Gyűjtés", "hol maradhatott nyoma", 107, 21),
        ("Megőrzés", "mentés, lenyomat, napló", 107, 50),
        ("Ellenőrzés", "forrás és állítás külön", 87, 81),
        ("Elemzés", "több magyarázat verseng", 39, 81),
        ("Jelentés", "válasz, bizonyosság, hiány", 19, 50),
        ("Felülvizsgálat", "mi változott azóta", 19, 21),
    ]
    K = [
        ((81.4, 7), (107, 13), 0.24),
        ((110, 29), (110, 42), 0),
        ((107, 58), (96, 73), 0.12),
        ((68.6, 81), (57.4, 81), 0),
        ((30, 73), (19, 58), 0.12),
        ((16, 42), (16, 29), 0),
        ((19, 13), (44.6, 7), 0.24),
    ]
    for a, b, q in K:
        s.iv(*a, *b, q * -1, CINOBER, 0.8, 2.8)
    for i, (c, t, x, y) in enumerate(L):
        f, sz = (PETROL, PAPIR) if i == 0 else (HPETROL, TINTA)
        s.rect(x - w / 2, y - h / 2, w, h, f, r=1.2)
        s.txt(x - w / 2 + 2.4, y - 1.6, f"{i + 1}", 9.6, "KB", szin=sz)
        s.txt(x - w / 2 + 6.4, y - 1.6, c, 9.8, "B", szin=sz)
        s.tor(x - w / 2 + 2.4, y + 3.4, t, w - 3, 7.8, szin=sz)
    s.txt(63, 43, "Napló", 12, "B", "c", PETROL)
    sorok(s, 63, 48.6, ["minden lépés", "visszakereshető"], 8.8, "R", "c")
    return s


def kerdesfa():
    s = S(126, 74)
    s.rect(18, 0, 90, 12, PETROL, r=1.2)
    s.txt(63, 7.4, "Az látszik a felvételen, amit állítanak róla?", 10.4, "B", "c", PAPIR)
    L = [
        ("Hol?", "Állja-e a helyszín az összevetést a térképpel?", ["gerincvonal", "épületek, utak", "feliratok, nyelv"]),
        ("Mikor?", "Belefér-e az állított időbe?", ["árnyék, időjárás", "növényzet, talaj", "építkezés, bontás"]),
        ("Ki és mi?", "Azonosítható, amit mutat?", ["egyenruha, jármű", "típusjelek", "jellegzetes tárgyak"]),
        ("Honnan?", "Ki tette föl először, és mikor?", ["legkorábbi példány", "a feltöltő előélete", "vágás, ismétlés"]),
    ]
    for i, (c, t, e) in enumerate(L):
        x, w = i * 32.2, 29.4
        s.path(f"M63 12V17H{x + w / 2:.1f}V22", None, PETROL, 0.5)
        s.rect(x, 22, w, 24, HPETROL, r=0.8)
        s.txt(x + 2.4, 27.4, c, 10.4, "B")
        s.tor(x + 2.4, 32.2, t, w - 4.4, 8)
        s.line(x + w / 2, 46, x + w / 2, 50, PETROL, 0.5)
        s.rect(x, 50, w, 24, HOMOK, r=0.8)
        s.txt(x + 2.4, 54.8, "miből tudható", 7.6, "I", szin=SZURKE)
        sorok(s, x + 2.4, 60, e, 8.2, "M", sk=1.45)
    return s


# ---------- 8. fejezet ----------
def nyom():
    s = S(126, 74)
    L = [
        ("Archív példány", "Az eredeti oldal nem tud rólad.", 5, PETROL),
        ("Kereső találata", "A kereső tudja, mit kérdeztél.", 14, PETROL),
        ("Az oldal megnyitása", "A gazda naplójában ott a címed, az idő, a géped.", 24, ARANY),
        ("Bejelentkezve", "Megjelenhet a neved a megtekintők közt.", 34, ARANY),
        ("Kapcsolatfelvétel", "Ez már nem csendes gyűjtés. Külön döntés kell.", 42, CINOBER),
    ]
    w = 23.6
    for i, (c, t, h, f) in enumerate(L):
        x = i * 25.6
        s.rect(x, 46 - h, w, h, f, r=0.5)
        s.tor(x, 51.4, c, w + 1.4, 8, "B", sk=1.2)
        s.tor(x, 59.6, t, w + 0.6, 7.7)
    s.line(0, 46, 126, 46, TINTA, 0.4)
    sorok(s, 0, 5, ["mennyit árulsz el magadról"], 8.6, "M")
    s.nyil(0, 8.4, 40, 8.4, TINTA, 0.4, 2)
    return s


# ---------- 9. fejezet ----------
A_MONDAT = "A felvétel 2015. március 28-án készült."
B_MONDAT = "A felvétel 2015. március 29-én készült."


def bitracs(s, x, y, b, szin, a=1.9):
    d = "".join(f"M{x + (k % 16) * a:.2f} {y + (k // 16) * a:.2f}h{a - 0.18:.2f}v{a - 0.18:.2f}h-{a - 0.18:.2f}z" for k, c in enumerate(b) if c == "1")
    s.rect(x - 0.6, y - 0.6, 16 * a + 1, 16 * a + 1, "#ffffff", KO, 0.25)
    s.path(d, szin)


def lavina():
    s = S(126, 47)
    h = [hashlib.sha256(m.encode()).hexdigest() for m in (A_MONDAT, B_MONDAT)]
    b = [bin(int(q, 16))[2:].zfill(256) for q in h]
    k = "".join("1" if p != q else "0" for p, q in zip(*b, strict=True))
    for i, (bb, c, m, q) in enumerate(
        ((b[0], PETROL, "… március 28-án …", h[0][:16]), (b[1], PETROL, "… március 29-én …", h[1][:16]), (k, CINOBER, "ami a kettő közt eltér", f"{k.count('1')} bit a 256-ból"))
    ):
        x = 1 + i * 46
        s.txt(x - 0.4, 5, m, 9, "B")
        bitracs(s, x + 0.2, 9, bb, c)
        s.txt(x - 0.4, 45, q, 8.4, "K", szin=SZURKE)
        if i < 2:
            s.txt(x + 38.2, 26, "≠" if i == 0 else "=", 16, "B", "c", SZURKE)
    return s


def mentolap():
    f = f"{ADAT}/rdap_wikipedia.json"
    with open(f, "rb") as g:
        b = g.read()
    h = hashlib.sha256(b).hexdigest()
    s = S(126, 92)
    s.rect(0.2, 0.2, 125.6, 91.6, "#ffffff", KO, 0.4, 0.8)
    s.rect(0.2, 0.2, 125.6, 10, PETROL, r=0.8)
    s.txt(4, 6.8, "Mentőlap", 11, "B", szin=PAPIR)
    s.txt(122, 6.8, "2026/12-0147", 9.4, "KB", "r", PAPIR)
    L = [
        ("Kérdés", ["Mióta létezik a wikipedia.org tartomány?"], "R"),
        ("Cím", ["https://rdap.publicinterestregistry.org/rdap/", "domain/wikipedia.org"], "K"),
        ("Mentve", ["2026-12-28T03:32:52Z (UTC), az órát hálózati idő igazítja"], "R"),
        ("Hogyan", ["parancssorból, egyetlen lekéréssel, bejelentkezés nélkül"], "R"),
        ("Fájl", ["rdap_wikipedia.json, " + f"{len(b):,} bájt".replace(",", " ")], "R"),
        ("SHA-256", [h[:32], h[32:]], "K"),
        ("Amit állít", ["Bejegyezve: 2001. január 13. Lejár: 2028. január 13."], "R"),
        ("Amit nem", ["Hogy ki használta a nevet 2001 előtt, és ki szerkesztette az oldalt."], "R"),
        ("Másodpéldány", ["külső lemezen, a lenyomat külön papíron"], "R"),
    ]
    y = 16.4
    for c, t, b_ in L:
        s.txt(4, y, c, 8.6, "B", szin=PETROL)
        sorok(s, 31, y, t, 8.4, b_)
        y += 4.4 * len(t) + 2.6
        s.line(4, y - 4.6, 122, y - 4.6, HOMOK, 0.35)
    return s


# ---------- 10. fejezet ----------
def admiralty():
    s = S(126, 88)
    R = ["teljesen megbízható", "rendszerint megbízható", "elég megbízható", "rendszerint nem megbízható", "megbízhatatlan", "nem ítélhető meg"]
    x0, y0, w, h = 45, 15, 13.2, 9.4
    s.txt(0, 5, "a forrás", 9.4, "B", szin=PETROL)
    s.txt(x0, 4.4, "az állítás", 9.4, "B", szin="#94330f")
    for j in range(6):
        s.txt(x0 + j * (w + 0.4) + w / 2, 9.4, str(j + 1), 10, "KB", "c", "#94330f")
    for i in range(6):
        y = y0 + i * (h + 0.4)
        s.txt(0, y + 6, "ABCDEF"[i], 11, "KB", szin=PETROL)
        s.txt(6, y + 5.8, R[i], 8.2)
        for j in range(6):
            q = i + j
            f = "#d9d6cc" if 5 in (i, j) else ["#0f6468", "#3f8386", "#72a4a5", "#a5c5c4", "#d3b9a8", "#cf8a6a", "#c96a42", "#bb431a", "#bb431a"][q]
            x = x0 + j * (w + 0.4)
            s.rect(x, y, w, h, f, r=0.6)
            v = PAPIR if f in ("#0f6468", "#3f8386", "#c96a42", "#bb431a") else TINTA
            s.txt(x + w / 2, y + 5.9, "ABCDEF"[i] + str(j + 1), 8.6, "K", "c", v)
    y = y0 + 6 * (h + 0.4) + 4.6
    for k, t in enumerate(["1  más, független források megerősítik", "2  valószínűleg igaz", "3  lehetséges, hogy igaz", "4  kétséges", "5  valószínűtlen", "6  nem ítélhető meg"]):
        s.txt([0, 58, 92][k % 3], y + (k // 3) * 4.6, t, 8.2, "M" if k == 0 else "R")
    return s


def visszhang():
    s = S(126, 86)
    E = (12, 43)
    A = [(47, 13, "hírügynökség"), (47, 43, "politikus"), (47, 73, "névtelen csatorna")]
    B = [(82, 4 + i * 11.2) for i in range(8)]
    N = ["országos lap", "rádió", "megyei portál", "elemző blog", "tévéhíradó", "gyűjtőoldal", "külföldi lap", "vitafórum"]
    kapcs = [(0, 0), (0, 1), (0, 2), (1, 3), (1, 4), (2, 5), (2, 6), (2, 7), (0, 4), (1, 1)]
    for x, y, _ in A:
        s.iv(E[0] + 8, E[1] + (y - 43) * 0.08, x - 12.5, y, 0.0, CINOBER, 0.7, 2.4)
    for i, j in kapcs:
        s.line(A[i][0] + 12.6, A[i][1], B[j][0] - 0.4, B[j][1] + 0.2, KO, 0.45)
    s.circ(*E, 8, CINOBER)
    sorok(s, E[0], E[1] - 0.4, ["egyetlen", "bejegyzés"], 7.8, "B", "c", PAPIR)
    for x, y, t in A:
        s.rect(x - 12.5, y - 4, 25, 8, HCINOBER, r=1)
        s.txt(x, y + 1.1, t, 8.2, "M", "c")
    for (x, y), t in zip(B, N, strict=True):
        s.rect(x, y - 3.4, 24, 7, HOMOK, r=0.8)
        s.txt(x + 12, y + 1, t, 8, "R", "c")
        s.line(x + 24.4, y, 109.5, y, KO, 0.4)
    s.line(109.5, 4, 109.5, 82.4, KO, 0.4)
    sorok(s, 112, 30, ["aki csak", "ezt látja,", "nyolc", "forrást", "számol"], 8.6, "M")
    sorok(s, 1, 60, ["Valójában", "egy forrás", "van."], 8.6, "M", szin="#94330f")
    return s


# ---------- 11. fejezet ----------
def tolcser():
    s = S(126, 56)
    L = [("robbanás", 2541), ("robbanás raktár", 177), ("robbanás raktár kikötő", 64), ("robbanás raktár kikötő Bejrút", 3), ("„ammónium-nitrát” kikötő Bejrút", 1)]
    for i, (q, n) in enumerate(L):
        y = i * 11.2
        s.txt(0, y + 3.8, q, 9.4, "KB")
        w = max(0.5, 104 * n / 2541)
        s.rect(0, y + 5.4, w, 3.6, PETROL if i < 4 else CINOBER, r=0.4)
        s.txt(w + 1.6, y + 8.5, f"{n:,} találat".replace(",", " "), 8.6, "M")
    return s


# ---------- 12. fejezet ----------
def ach():
    s = S(126, 88)
    H = [["szándékosan", "kikapcsolta"], ["nem volt ott", "vevőállomás"], ["elromlott", "az adója"]]
    E = [
        ("Ugyanott, ugyanakkor más hajók jele megvan.", "+", "-", "+"),
        ("Nyolc óra múlva tűnt föl, száztíz kilométerrel odébb.", "+", "+", "+"),
        ("Radarkép szerint közben megállt egy másik hajó mellett.", "+", "0", "0"),
        ("Fél év alatt négyszer történt meg, mindig itt.", "+", "+", "-"),
        ("Műszaki hibát sem a kikötő, sem a lajstrom nem jelez.", "+", "0", "-"),
    ]
    x0, w = 66, 20
    s.txt(0, 5.4, "Miért tűnt el egy hajó jele nyolc órára?", 9, "B")
    for j, t in enumerate(H):
        sorok(s, x0 + j * w + w / 2, 4.6, t, 8.2, "B", "c")
    ossz = [0, 0, 0]
    for i, (t, *j) in enumerate(E):
        y = 12 + i * 12.2
        s.rect(0, y, 126, 11.4, HOMOK if i % 2 == 0 else PAPIR, r=0.5)
        s.tor(2, y + 4.7, t, 60, 8.4)
        for k, q in enumerate(j):
            cx, cy = x0 + k * w + w / 2, y + 5.7
            if q == "+":
                s.circ(cx, cy, 2.7, PETROL)
            elif q == "0":
                s.circ(cx, cy, 2.5, None, SZURKE, 0.5)
            else:
                ossz[k] += 1
                s.line(cx - 2.2, cy - 2.2, cx + 2.2, cy + 2.2, CINOBER, 1.1)
                s.line(cx - 2.2, cy + 2.2, cx + 2.2, cy - 2.2, CINOBER, 1.1)
    y = 12 + 5 * 12.2 + 4.6
    s.txt(2, y, "ellentmondás összesen", 8.8, "B")
    for k in range(3):
        s.txt(x0 + k * w + w / 2, y, str(ossz[k]), 11, "KB", "c", "#94330f" if ossz[k] else PETROL)
    y += 7
    s.circ(3, y - 1, 1.7, PETROL)
    x = 6 + s.txt(6, y, "összefér vele", 8) + 6
    s.circ(x, y - 1, 1.6, None, SZURKE, 0.45)
    x += 3 + s.txt(x + 3, y, "nem dönt", 8) + 6
    s.line(x - 1.3, y - 2.3, x + 1.3, y + 0.3, CINOBER, 0.8)
    s.line(x - 1.3, y + 0.3, x + 1.3, y - 2.3, CINOBER, 0.8)
    s.txt(x + 3, y, "ellentmond neki", 8)
    return s


def alaparany():
    """1000 felvétel, 10 hamis; a szűrő 10-ből 9-et megtalál, a valódiak 9 százalékára is riaszt."""
    s = S(126, 64)
    a = 2.02
    for k in range(1000):
        i, j = k % 40, k // 40
        f = CINOBER if k < 9 else "#1c2430" if k == 9 else ARANY if k < 10 + 89 else "#d5dedc"
        s.rect(i * a, j * a, a - 0.24, a - 0.24, f)
    x = 86
    for y, c, n, t in (
        (2, CINOBER, "9", "hamis, és a szűrő szól"),
        (15, TINTA, "1", "hamis, de átcsúszik"),
        (28, ARANY, "89", "valódi, mégis riaszt"),
        (41, "#d5dedc", "901", "valódi, a szűrő hallgat"),
    ):
        s.rect(x, y, 3, 3, c)
        s.txt(x + 5, y + 3, n, 12, "KB")
        s.tor(x + 15, y + 1.4, t, 25, 8, sk=1.16)
    s.txt(0, 56.5, "98 riasztásból 9 igaz: alig minden tizedik.", 10.4, "B")
    s.txt(0, 62, "Pedig a szűrő a hamisítványok 90 százalékát megtalálja.", 8.8)
    return s


# ---------- 13. fejezet ----------
def skalak():
    s = S(126, 104)
    x0, w = 33, 88

    def X(p):
        return x0 + w * p / 100

    def tengely(y):
        for p in range(0, 101, 10):
            s.line(X(p), y, X(p), y + 1.2, SZURKE, 0.25)
            if p % 20 == 0:
                s.txt(X(p), y + 4.6, f"{p}%", 7.6, "K", "c", SZURKE)
        s.line(X(0), y, X(100), y, SZURKE, 0.3)

    s.txt(0, 4, "Kent skálája, 1964", 9.6, "B")
    K = [("majdnem bizonyos", 87, 99), ("valószínű", 63, 87), ("fele-fele", 40, 60), ("valószínűleg nem", 20, 40), ("majdnem biztos, hogy nem", 2, 12)]
    for i, (t, a, b) in enumerate(K):
        y = 7 + i * 5.6
        s.rect(X(a), y, X(b) - X(a), 4, PETROL, r=0.4)
        s.txt(X(a) - 1.4 if a > 45 else X(b) + 1.4, y + 3, t, 8, "R", "r" if a > 45 else "l")
    tengely(36)
    s.txt(0, 47, "Az amerikai elemzési szabvány, ICD 203", 9.6, "B")
    J = [
        ("szinte kizárt", 1, 5),
        ("nagyon valószínűtlen", 5, 20),
        ("valószínűtlen", 20, 45),
        ("nagyjából egyforma esély", 45, 55),
        ("valószínű", 55, 80),
        ("nagyon valószínű", 80, 95),
        ("szinte bizonyos", 95, 99),
    ]
    for i, (t, a, b) in enumerate(J):
        y = 50 + i * 5.6
        s.rect(X(a), y, X(b) - X(a), 4, LILA, r=0.4)
        s.txt(X(a) - 1.4 if a > 40 else X(b) + 1.4, y + 3, t, 8, "R", "r" if a > 40 else "l")
    tengely(90)
    s.rect(X(20), 98.2, X(80) - X(20), 4, CINOBER, r=0.4)
    s.txt(X(20) - 1.4, 101.2, "„komoly esély”", 8, "SI", "r")
    s.txt(X(80) + 1.4, 101.2, "így értették", 8, "R")
    return s


def jelentes():
    s = S(126, 120)
    x0, w = 0, 84
    s.rect(x0 + 0.2, 0.2, w, 119.6, "#ffffff", KO, 0.4)
    s.rect(x0 + 5, 6, 40, 1, PETROL)
    s.txt(5, 13.4, "Mikor készült a hídról keringő kép?", 11, "B")
    s.txt(5, 18.2, "2026. december 28., második változat", 8, "I", szin=SZURKE)
    B = [
        ("Válasz", "A kép valószínűleg 2024 őszén készült, és nem az idei árvizet mutatja."),
        ("Bizonyosság", "Közepes. Két független jel mutat ugyanoda, a harmadik hiányzik."),
        ("Miből tudjuk", "1. A bal parti daru 2024. augusztusban már áll, 2025. márciusban már nincs ott. 2. A fák lombja őszi. 3. A legkorábbi megtalált példány 2024. október 9-i."),
        ("Amit nem tudunk", "Ki készítette. Az első feltöltő fiókja azóta megszűnt."),
        ("Más magyarázat", "Lehet 2023-as is, ha a daru korábban is állt. Erre nincs légi kép."),
        ("Mi döntené el", "A 2023-as önkormányzati légi felvétel. Kikértük, január 12-ig várható."),
    ]
    y = 25
    H = []
    for c, t in B:
        s.txt(5, y, c, 8.8, "B", szin=PETROL)
        H.append(y - 1)
        y = s.tor(5, y + 4, t, w - 10, 8.4, "S") + 2.6
    N = [
        "elöl a válasz",
        "a bizonyosság külön szó, külön mondat",
        "minden állításnak saját forrása van",
        "a hiány is része a jelentésnek",
        "a legerősebb ellenérv, tisztességesen",
        "így lehet később javítani",
    ]
    for yy, t in zip(H, N, strict=True):
        s.line(w + 1.4, yy, w + 5, yy, CINOBER, 0.5)
        s.tor(w + 6.6, yy + 1, t, 34, 8.4, "M", szin="#94330f")
    return s


FUGG = [lepcsok, sedan, yale, fordulat, jogfa, karmatrix, kor, kerdesfa, nyom, lavina, mentolap, admiralty, visszhang, tolcser, ach, alaparany, skalak, jelentes]


def main():
    import rajz2

    kell = set(sys.argv[1:])
    os.makedirs(KI, exist_ok=True)
    for f in FUGG + rajz2.FUGG:
        if not kell or f.__name__ in kell:
            f().ment(f"{KI}/{f.__name__}.svg")
            print(f.__name__)


if __name__ == "__main__":
    main()
