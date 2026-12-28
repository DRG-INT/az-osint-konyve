# Az OSINT könyve

Hogyan lesz nyilvános adatból igazolható tudás. Írta: Lizicska Péter Pál. Minősítés: doktrína.

## Mit nyiss meg?

| fájl | mire való |
| --- | --- |
| `00_KESZ_KONYV/Az_OSINT_konyve.pdf` | olvasásra, borítóval és előzékekkel |
| `00_KESZ_KONYV/Az_OSINT_konyve.html` | egyetlen fájl, hálózat nélkül is működik, telefonon is |
| `00_KESZ_KONYV/Az_OSINT_konyve_nyomdai_belivek.pdf` | nyomdának, 3 mm kifutóval |
| `01_BORITO_ELOZEK/borito_puha.pdf`, `borito_kemenytablas.pdf` | borítóív, gerinccel |
| `01_BORITO_ELOZEK/elozek_elso.pdf`, `elozek_hatso.pdf` | előzékek |

A lap mérete 170 × 240 mm. A gerinc vastagsága 115 grammos papírral számolva készült; más papírnál a nyomda adatával újra kell számolni.

## Mappák

- `02_ILLUSZTRACIOK`: a könyv rajzai, SVG-ben.
- `03_KEPEK_RENDEREK`: fényképek a szerzőjükkel és a licencükkel (`fotok/fotok.json`), számítógépes jelenetek.
- `04_FORRAS/szoveg`: a kézirat, fejezetenként egy fájl.
- `04_FORRAS/kod`: a tördelés, az ábrák, a borító és az ellenőrzés programjai.
- `05_KUTATAS`: az ábrákhoz használt nyilvános adatok. A kutatási jegyzetek és a letöltött írások nem részei a nyilvános tárnak, mert az írások másokéi; a könyv J függeléke sorolja föl őket.

## Újraépítés

```sh
cd 04_FORRAS/kod
python3 -m venv .venv && .venv/bin/pip install -r requirements.txt
.venv/bin/python epit.py          # minden
.venv/bin/python epit.py gyors    # az ábrák újrarajzolása nélkül
.venv/bin/python lint_szoveg.py   # helyesírás, források, jelölés
.venv/bin/python lint_kesz.py     # a kész PDF és HTML
.venv/bin/ruff check . && .venv/bin/ruff format --check .
```

Ha a szöveg változik, a hátsó előzék és a H függelék lenyomata is változik, ezért ilyenkor mindig az egész könyvet kell újraépíteni.

## Licencek

A szöveg és a rajzok: © Lizicska Péter Pál, 2026. A fényképek szerzője és licence a K függelékben áll. Betűk: Literata, Overpass, Overpass Mono, SIL Open Font License. A helyesírási szótár (`04_FORRAS/szotar`) a LibreOffice magyar szótára, GPL/LGPL/MPL.

Az ábrákhoz használt nyilvános adatok (`05_KUTATAS`):

- `web/ne_*.json`: Natural Earth, közkincs.
- `dem/`: SRTM, NASA és USGS, közkincs.
- `adat/adsb.json`: adsb.lol, ODbL 1.0.
- `adat/HU.zip`: GeoNames, CC BY 4.0.
- `adat/orank_*.json`: Wikimedia Alapítvány, CC0.
- `adat/snow_*.csv`: Snow térképéről R. Dodson, NCGIA, 1992; a HistData-gyűjteményből.
