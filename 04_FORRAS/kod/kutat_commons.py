"""Szabad licencű fotók keresése a Wikimedia Commonson; csak ellenőrizhető licencű képet jegyez fel."""

import json
import os
import re
import subprocess
import time
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/commons")
KERD = {
    "ujsagos": "Newspaper",
    "kioszk": "Newsagent's shop",
    "olvasoterem": "British Museum Reading Room",
    "katalogus": "Library catalog",
    "caversham": "Caversham Park",
    "woodnorton": "Wood Norton, Worcestershire",
    "bbcm": "BBC Monitoring",
    "fbis": "Foreign Broadcast Information Service",
    "gombrich": "Ernst Gombrich",
    "rferl": "Radio Free Europe/Radio Liberty",
    "moltke": "Helmuth von Moltke the Elder",
    "sedan": "Battle of Sedan",
    "macmahon": "Patrice de MacMahon, Duke of Magenta",
    "donovan": "William J. Donovan",
    "oss": "Office of Strategic Services",
    "kent": "Sherman Kent",
    "truman": "Harry S. Truman",
    "flyorov": "Georgy Flyorov",
    "kreml": "Lenin's Mausoleum",
    "voroster": "Red Square",
    "parade": "1953 October Revolution Parade",
    "radio": "Radio receiver",
    "rovidhullam": "Shortwave radio",
    "iranymero": "Direction finding",
    "web": "World Wide Web",
    "next": "NeXT Computer",
    "cern": "CERN httpd",
    "okostelefon": "Smartphone",
    "higgins": "Eliot Higgins",
    "bellingcat": "Bellingcat",
    "macska": "Belling the Cat",
    "luxbirosag": "European Court of Justice",
    "kuria": "Curia of Hungary",
    "strasbourg": "European Court of Human Rights",
    "boston": "Boston Marathon bombing",
    "bostonmar": "Boston Marathon",
    "hagaibuntet": "International Criminal Court",
    "iarchive": "Internet Archive",
    "szerver": "Data center",
    "szerver2": "Server room",
    "biblalex": "Bibliotheca Alexandrina",
    "iaea": "International Atomic Energy Agency",
    "powell": "Colin Powell",
    "powell2": "Colin Powell's presentation to the United Nations Security Council",
    "ujsagkivagat": "Clipping (publications)",
    "mikrofilm": "Microform",
    "keresztrejtveny": "Crossword",
    "omaha": "Omaha Beach",
    "cottingley": "Cottingley Fairies",
    "jezsov": "Nikolai Yezhov",
    "fotomanip": "Photograph manipulation",
    "fotomanip2": "Censorship of images in the Soviet Union",
    "lincoln": "Photo manipulation",
    "exif": "Exif",
    "nessie": "Loch Ness Monster",
    "fenton": "Valley of the Shadow of Death (Roger Fenton)",
    "fenton2": "Roger Fenton",
    "monet": "Impression, Sunrise",
    "lehavre": "Le Havre",
    "napora": "Sundial",
    "napora2": "Gnomon",
    "eratosz": "Eratosthenes",
    "arnyek": "Shadow",
    "corona": "Corona (satellite)",
    "landsat": "Landsat program",
    "landsat8": "Landsat 8",
    "sentinel2": "Sentinel-2",
    "sentinel1": "Sentinel-1",
    "sar": "Synthetic-aperture radar",
    "muhold": "Satellite imagery",
    "legifoto": "Aerial photography",
    "legifoto2": "Aerial reconnaissance in World War II",
    "nadar": "Nadar",
    "galamb": "Pigeon photography",
    "evergiven": "2021 Suez Canal obstruction",
    "evergiven2": "Ever Given",
    "suez": "Suez Canal",
    "ais": "Automatic identification system",
    "adsb": "Automatic Dependent Surveillance–Broadcast",
    "radar": "Radar",
    "torony": "Air traffic control",
    "tintahal": "Squid",
    "tintahal2": "Fishing light attractor",
    "yamato": "Yamato Bank",
    "kontener": "Container ship",
    "tanker": "Oil tanker",
    "panama": "Panama City",
    "panama2": "Panama Papers",
    "malta": "Daphne Caruana Galizia",
    "bank": "Offshore financial centre",
    "kabel": "Submarine communications cable",
    "dns": "Domain Name System",
    "halozat": "Computer network",
    "rack": "19-inch rack",
    "gan": "Generative adversarial network",
    "deepfake": "Deepfake",
    "gan2": "StyleGAN",
    "arc": "Facial recognition system",
    "kamera": "Closed-circuit television",
    "mh17": "Malaysia Airlines Flight 17",
    "buk": "Buk missile system",
    "mh17per": "Malaysia Airlines Flight 17 trial",
    "hrabove": "Hrabove, Donetsk Oblast",
    "mandara": "Mandara Mountains",
    "rhumsiki": "Rhumsiki",
    "kamerun": "Far North Region (Cameroon)",
    "bejrut": "2020 Beirut explosion",
    "bejrut2": "Port of Beirut",
    "bucsa": "Bucha massacre",
    "bucsa2": "Bucha, Kyiv Oblast",
    "hszincsiang": "Xinjiang internment camps",
    "kasgar": "Kashgar",
    "turpan": "Turpan",
    "haiti": "2010 Haiti earthquake",
    "osm": "OpenStreetMap",
    "hot": "Humanitarian OpenStreetMap Team",
    "snow": "John Snow",
    "kolera": "1854 Broad Street cholera outbreak",
    "ushahidi": "Ushahidi",
    "tuz": "Wildfire",
    "firms": "Moderate Resolution Imaging Spectroradiometer",
    "strava": "Strava",
    "futas": "Trail running",
    "budapest": "Budapest",
    "parlament": "Hungarian Parliament Building",
    "oszk": "National Széchényi Library",
    "leveltar": "National Archives of Hungary",
    "hosok": "Heroes' Square, Budapest",
    "lanchid": "Széchenyi Chain Bridge",
    "badacsony": "Badacsony (mountain)",
    "balaton": "Lake Balaton",
    "tapolca": "Szigliget",
    "somlo": "Somló",
    "matra": "Mátra",
    "tokaj": "Tokaj",
    "hu_fortepan": "hu:Fortepan",
    "hu_badacsony": "hu:Badacsony (hegy)",
    "hu_tapolcai": "hu:Tapolcai-medence",
    "hu_tanuhegy": "hu:Balaton-felvidék",
    "hu_leveltar": "hu:Magyar Nemzeti Levéltár Országos Levéltára",
    "hu_oszk": "hu:Országos Széchényi Könyvtár",
    "hu_mti": "hu:Magyar Távirati Iroda",
    "hu_radio": "hu:Magyar Rádió",
    "hu_arcanum": "hu:Arcanum Adatbázis",
    "hu_katonai": "hu:Harmadik katonai felmérés",
    "hu_kuria": "hu:Kúria (Magyarország)",
    "hu_szer": "hu:Szabad Európa Rádió",
    "hu_somlo": "hu:Somló",
    "hu_csobanc": "hu:Csobánc",
    "hu_szgyorgy": "hu:Szent György-hegy",
    "hu_gulacs": "hu:Gulács (hegy)",
    "everest": "Tryfan",
    "matterhorn": "Matterhorn",
    "fuji": "Thirty-six Views of Mount Fuji",
    "kakadu": "Hollow Face illusion",
    "tetlock": "Philip E. Tetlock",
    "bayes": "Thomas Bayes",
    "titanic": "RMS Titanic",
    "wegener": "Aerial photograph interpretation",
    "medmenham": "RAF Medmenham",
    "peenemunde": "Peenemünde",
    "kuba": "Cuban Missile Crisis",
    "u2": "Lockheed U-2",
    "tanu": "Rashomon",
    "holmes": "Sherlock Holmes",
    "nagyito": "Magnifying glass",
    "irogep": "Typewriter",
    "hash": "Fingerprint",
    "pecset": "Seal (emblem)",
    "naplo": "Ship's log",
}
LIC = re.compile(r"^(cc0|cc by( |-)(sa )?|cc by-sa|cc-by|public domain|pd)", re.I)


def get(u):
    """Lekérés; ha a kiszolgáló várakozást kér, kivárja."""
    for n in range(7):
        r = subprocess.run(["curl", "-sL", "-i", "--max-time", "50", "-A", "research-client/1.0 (offline book, single thread)", u], capture_output=True, check=False).stdout.decode("utf-8", "replace")
        fej, _, test = r.partition("\r\n\r\n")
        try:
            d = json.loads(test)
            if "error" not in d:
                return d
        except json.JSONDecodeError:
            pass
        m = re.search(r"(?im)^retry-after:\s*(\d+)", fej)
        v = min(int(m[1]) + 5, 600) if m else 20 * (n + 1)
        print("  várakozás", v, fej.split("\r\n")[0], flush=True)
        time.sleep(v)
    return {}


def main():
    os.makedirs(KI, exist_ok=True)
    ut = os.path.join(KI, "jeloltek.json")
    ki = json.loads(Path(ut).read_text(encoding="utf-8")) if os.path.exists(ut) else {}
    for k, q in KERD.items():
        if ki.get(k):
            continue
        nyelv, q = q.split(":", 1) if q.startswith("hu:") else ("en", q)
        u = (
            f"https://{nyelv}.wikipedia.org/w/api.php?action=query&format=json&generator=images&redirects=1&gimlimit=40&titles="
            + urllib.parse.quote(q)
            + "&prop=imageinfo&iiprop=url|size|extmetadata|mime&iiurlwidth=330"
        )
        L = []
        for p in sorted(get(u).get("query", {}).get("pages", {}).values(), key=lambda x: x.get("index", 99)):
            i = p.get("imageinfo", [None])[0]
            if not i:
                continue
            m = i.get("extmetadata", {})
            lic = m.get("LicenseShortName", {}).get("value", "")
            if not LIC.match(lic) or i["width"] < 900 or i["mime"] != "image/jpeg":
                continue

            def tiszta(s):
                return re.sub(r"\s+", " ", re.sub(r"<[^>]+>", "", s)).strip()

            L.append(
                {
                    "cim": p["title"],
                    "w": i["width"],
                    "h": i["height"],
                    "lic": lic,
                    "szerzo": tiszta(m.get("Artist", {}).get("value", ""))[:120],
                    "lap": i["descriptionurl"],
                    "url": i["url"],
                    "kis": i["thumburl"],
                    "leiras": tiszta(m.get("ImageDescription", {}).get("value", ""))[:200],
                }
            )
        ki[k] = L
        Path(ut).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
        print(k, len(L), flush=True)
        time.sleep(6)


if __name__ == "__main__":
    main()
