"""Szócikkek letöltése szövegként (Wikipédia API), forrásjegyzékkel. A PROXY változóval helyi proxy adható meg."""

import json
import os
import subprocess
import sys
import time
import urllib.parse

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/wiki")
NYELVEK = {
    "en": """Open-source intelligence|Open Source Center|Foreign Broadcast Information Service|BBC Monitoring|Bellingcat|Eliot Higgins
Malaysia Airlines Flight 17|Berkeley Protocol|Geolocation|Chronolocation|List of intelligence gathering disciplines|Intelligence cycle
Intelligence analysis|Sherman Kent|Words of estimative probability|Richards Heuer|Analysis of competing hypotheses|Structured analytic technique
Admiralty code|Intelligence source and information reliability|Traffic Light Protocol|Chain of custody|Circular reporting|Niger uranium forgeries
Curveball (informant)|Confirmation bias|Base rate fallacy|Berthold Jacob|Helmuth von Moltke the Elder|Battle of Sedan|Patrice de MacMahon
Research and Analysis Branch|Office of Strategic Services|William J. Donovan|Deadline (science fiction story)|Georgy Flyorov|Kremlinology
Emmanuel Todd|Corona (satellite)|Landsat program|Sentinel-2|Sentinel-1|Synthetic-aperture radar|Maxar Technologies|Planet Labs
Fire Information for Resource Management System|Automatic identification system|Automatic Dependent Surveillance–Broadcast|Flightradar24|OpenSky Network
2021 Suez Canal obstruction|Global Fishing Watch|Dark ship|2020 Beirut explosion|Bucha massacre|Forensic Architecture|Airwars
Xinjiang internment camps|Strava|Exif|Error level analysis|Digital watermarking|Content Authenticity Initiative|Deepfake|Generative adversarial network
Photo manipulation|Cottingley Fairies|Censorship of images in the Soviet Union|Valley of the Shadow of Death (Roger Fenton)|Roger Fenton|Loch Ness Monster
Reverse image search|TinEye|Google hacking|Robots.txt|Web archiving|Wayback Machine|Internet Archive|Internet Memory Foundation|WARC (file format)
SHA-2|Cryptographic hash function|Trusted timestamping|WHOIS|Registration Data Access Protocol|Certificate Transparency|Domain Name System|Shodan (website)
Panama Papers|Pandora Papers|International Consortium of Investigative Journalists|OpenCorporates|Beneficial ownership|Organized Crime and Corruption Reporting Project
Benford's law|Social network analysis|Six degrees of separation|Astroturfing|Internet Research Agency|Doxing|Boston Marathon bombing|Suicide of Sunil Tripathi
Right to be forgotten|General Data Protection Regulation|HiQ Labs v. LinkedIn|Clearview AI|Freedom of information laws by country|Ushahidi|Humanitarian OpenStreetMap Team
OpenStreetMap|ProMED-mail|Global Public Health Intelligence Network|Epidemic intelligence|John Snow|Eratosthenes|Sun path|Sundial|Solar azimuth angle
Impression, Sunrise|Moonrise, Hernandez, New Mexico|Donald W. Olson|HWNDU|LaBeouf, Rönkkö & Turner|John McAfee|Benjamin Strick|Poisoning of Sergei and Yulia Skripal|Poisoning of Alexei Navalny
International Criminal Court|Mahmoud al-Werfalli|Eyewitness Media Hub|Mnemonic (organization)|Syrian Archive|Citizen Lab|Crowdsourcing|Collective intelligence
Philip E. Tetlock|The Good Judgment Project|Superforecasting: The Art and Science of Prediction|Brier score|Daily Telegraph|D-Day Daily Telegraph crossword security alarm
Radio Free Europe/Radio Liberty|Samizdat|Vasili Mitrokhin|George Orwell|Radio direction finder|Caversham Park|Evesham|WikiLeaks|Edward Snowden
Aspin–Brown Commission|Robert David Steele|Intelligence Reform and Terrorism Prevention Act|9/11 Commission Report|Office of the Director of National Intelligence|Stalin's shadow
Citizen journalism|Verification Handbook|First Draft News|Fact-checking|Misinformation|Disinformation|Operation Denver|Pizzagate conspiracy theory|QAnon
Pegasus (spyware)|Social media intelligence|Human intelligence (intelligence gathering)|Signals intelligence|Imagery intelligence|Measurement and signature intelligence|Geospatial intelligence
Kerch Strait incident|Little green men (Russo-Ukrainian War)|2014 Ukrainian crisis|Buk missile system|53rd Anti-Aircraft Missile Brigade|Joint Investigation Team
Ghost Army|Operation Fortitude|Potemkin village|Dazzle camouflage|Maskirovka|Metadata|Steganography|Stylometry|Speaker recognition|Optical character recognition
Google Earth|Google Street View|Mapillary|Wikimapia|Nominatim|Digital elevation model|Shuttle Radar Topography Mission|Copernicus Programme|Volunteered geographic information
Bletchley Park|Zimmermann Telegram|Kodak|Trinity (nuclear test)|Yalta Conference|Murray Feshbach|Mausoleum|Pravda|Lenin's Mausoleum|Cambridge Analytica|Common Crawl""",
    "hu": """Nyílt forrású hírszerzés|Hírszerzés|OSINT|Bellingcat|Magyar Távirati Iroda|Szabad Európa Rádió|Fortepan|Arcanum Adatbázis|Hungaricana|Átlátszó.hu|Direkt36
Információs önrendelkezési jog|Általános adatvédelmi rendelet|Nemzeti Adatvédelmi és Információszabadság Hatóság|Közérdekű adat|Evidenzbureau|Nemzetbiztonsági Szakszolgálat
Információs Hivatal|Max Ronge|Légifénykép|Távérzékelés|Napóra|Eratoszthenész|Deepfake|Álhír|Tényellenőrzés|K-Monitor|Malaysia Airlines 17-es járata
Nyílt Társadalom Archívum|NAVA|Magyar Elektronikus Könyvtár|Elektronikus Periodika Archívum|Országos Széchényi Könyvtár|Napállás|Időegyenlet|Csillagászati szürkület""",
    "es": """Inteligencia de fuentes abiertas|Ciclo de inteligencia|Bellingcat|Verificación de hechos|Bulo|Geolocalización|Dirección Nacional de Inteligencia|Centro Nacional de Inteligencia
Maldita.es|Newtral|Papeles de Panamá|Sistema de Identificación Automática|Metadatos|Teledetección|Vuelo 17 de Malaysia Airlines|Ultrafalso""",
}


def curl(url, via=True):
    cmd = ["curl", "-sL", "--max-time", "60", "-A", "research-client/1.0"]
    if via and os.environ.get("PROXY"):
        cmd += ["-x", os.environ["PROXY"], "--cacert", os.environ["CA"]]
    return subprocess.run([*cmd, url], capture_output=True, check=False).stdout


def main():
    os.makedirs(KI, exist_ok=True)
    kesz = 0
    for lang, lista in NYELVEK.items():
        for i in lista.replace("\n", "|").split("|"):
            ut = os.path.join(KI, f"{lang}_{i.replace(' ', '_').replace('/', '_')}.txt")
            if os.path.exists(ut):
                kesz += 1
                continue
            u = f"https://{lang}.wikipedia.org/w/api.php?action=query&format=json&prop=extracts|revisions&rvprop=ids|timestamp&explaintext=1&redirects=1&titles={urllib.parse.quote(i)}"
            p = None
            for proba in range(5):
                time.sleep(1.2 + 20 * proba)
                try:
                    p = next(iter(json.loads(curl(u))["query"]["pages"].values()))
                    break
                except (json.JSONDecodeError, KeyError):
                    continue
            if not p or not p.get("extract"):
                print("NINCS", lang, i, file=sys.stderr, flush=True)
                continue
            r = p["revisions"][0]
            with open(ut, "w", encoding="utf-8") as f:
                f.write(f"# {p['title']} | rev {r['revid']} | {r['timestamp']}\n{p['extract']}")
            kesz += 1
    print(kesz, "szócikk")


if __name__ == "__main__":
    main()
