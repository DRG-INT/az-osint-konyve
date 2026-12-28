"""A név- és tárgymutató szócikkei: megjelenített alak = keresőminta; minta nélkül a szó maga."""

import re

_E = """ACH, versengő magyarázatok=\\bACH\\b, [Vv]ersengő magyaráz
Adams, Ansel=\\bAdams
Admiralty-kód=Admiralty
ADS-B
AIS=\\bAIS
Aláírt kép (C2PA)=C2PA, aláírt kép
Alapgyakoriság=[Aa]lapgyakoris
Al-Werfalli, Mahmúd=Werfalli
Arcfelismerés=[Aa]rcfelismer
Argentína=Argentín
Árnyék=[Áá]rnyék
Átlátszó=\\bÁtlátszó\\b
Badacsony
Bejrút
Belgorod
Bellingcat
Benford-törvény=Benford
Berkeley-jegyzőkönyv=Berkeley-jegyz
Big Ben
Boston
Brier-pont=Brier
Bucsa=\\bBucs[aá](?!lád)
Caracas
Cartmill, Cleve=Cartmill, uránbomb
Caversham
Cégjegyzék=[Cc]égjegyz
Corona=\\bCorona
Cottingley
Csempe=\\b[Cc]semp[eé]
Csobánc
Dawe, Leonard=\\bDawe\\b
Dewey, Thomas=\\bDewey
Doktrína=[Dd]oktrín
Domborzat=[Dd]omborzat
Donovan, William=Donovan
Drón=\\b[Dd]rón
Exif
Explorer VI
Farid, Hany=\\bFarid
FBIS
Felhő=\\b[Ff]elhő
Fenton, Roger=Fenton
Fentrol=[Ff]entrol
Fljorov, Georgij=Fljorov
Fortepan
Galambfényképezés=[Gg]alamb
GDPR=GDPR, adatvédelmi rendelet
Google Earth
Grant, Ulysses=\\bGrant\\b
Haiti
Heuer, Richards=Heuer
Higgins, Eliot=Higgins
Hszincsiang
Hulnick, Arthur=Hulnick
Időbélyeg=[Ii]dőbélyeg
IMO-szám=IMO
Iránymérő=[Ii]ránymér
Jacob, Berthold=Berthold Jacob, Jacobot
Jezsov, Nyikolaj=Jezsov
Kamerun, Zelevet=Zelevet, [Kk]amerun
Kék golyó (Blue Marble)=Kék golyó, Blue Marble
Kent, Sherman=\\bKent\\b
Képkereső=[Kk]épkeres
Kérdésfa=[Kk]érdésfa
Kolera=[Kk]oler[aá]
Közérdekű adat=[Kk]özérdekű adat
Köztesség=[Kk]öztes
Landsat
Lánchíd
Lenyomat=[Ll]enyomat
Lewis, Jeffrey=\\bLewis\\b
Loch Ness-i szörny=Loch Ness
Lóversenyfogadók=[Ll]óverseny
Mac-Mahon
Mentés=\\b[Mm]entés
Metaadat=[Mm]etaadat
Meteorológia=[Mm]eteorol, időjárás
MH17
Mikrofilm=[Mm]ikrofilm
Moltke, Helmuth von=Moltke
Monet, Claude=Monet
Moonrise=Moonrise, holdkelt
MTI, Távirati Iroda=\\bMTI, Távirati Irod
Nadar
NATO
Névrendszer (DNS)=\\bDNS\\b, [Nn]évrendszer
Newcomb, Simon=Newcomb
Niger
Olson, Donald=\\bOlson
OpenStreetMap
Oldalra olvasás=[Oo]ldalra olvas
Orvosok levelezőlistája (ProMED)=ProMED
OSA Archívum=\\bOSA\\b
Panamai iratok=[Pp]anama
Pearl Harbor
Pentagon
Pizza=\\b[Pp]izza
Polgári Törvénykönyv=\\bPtk\\b, Polgári Törvénykönyv
Radarműhold=[Rr]adarműhold, \\bradar
Rádiófigyelés=[Rr]ádiófigyel
Rhosus
Ruser, Nathan=Ruser
SARS
Schmitt, Harrison=Schmitt
Sedan
Sentinel
SHA-256
Sherlock Holmes=Holmes
Snow, John=\\bSnow
SOCMINT
SRTM
Stevenson, Adlai=Stevenson
Strava
Sweeney, Latanya=Sweeney
Szabad Európa Rádió=Szabad Európa
Szankció=[Ss]zankci
Szuezi-csatorna=[Ss]zuezi
Takarás=\\b[Tt]akarás
Tanúsítványnapló=[Tt]anúsítvány
Tapolcai-medence=[Tt]apolcai
Tényleges tulajdonos=[Tt]ényleges tulajdonos
Tetlock, Philip=Tetlock
Titanic
TLP, közlekedési lámpa=\\bTLP\\b, közlekedési lámpa
Todd, Emmanuel=\\bTodd\\b
Tripathi, Sunil=Tripathi
Truman, Harry S.=Truman
Tündérképek=[Tt]ündér
Twitter
Vandenberg, Hoyt=Vandenberg
Visszhang=[Vv]isszhang
Wayback Machine=Wayback
Webarchívum=web\\.archive, Internet Archive, [Ww]ebarchív
WHOIS, RDAP=WHOIS, \\bRDAP
Wikipédia=Wikip[eé]di
Williams, Robert=Robert Williams
Wohlstetter, Roberta=Wohlstetter
Yale
Zajló adat, zaj=\\b[Zz]aj\\b, \\bzajb
Zaklatás=[Zz]aklat"""


def _lista():
    ki = []
    for d in _E.split("\n"):
        nev, _, minta = d.partition("=")
        ki.append((nev, "|".join(minta.split(", ")) if minta else re.escape(nev)))
    r = str.maketrans("áéíóöőúüűÁÉÍÓÖŐÚÜŰ", "aeiooouuuAEIOOOUUU")
    return sorted(ki, key=lambda x: re.sub(r"[^a-z0-9 ]", "", x[0].translate(r).lower()))


NEVEK = _lista()
