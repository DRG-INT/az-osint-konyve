"""A Nap helye az égen (a NOAA egyenletei, Meeus nyomán). Pontossága századfok; a könyv minden árnyéka innen jön."""

import math
from datetime import UTC, datetime, timedelta

BP = (47.4979, 19.0402)


def nap(lat, lon, t):
    """(azimut északtól keletre, magasság) fokban; t: időpont UTC-ben."""
    jd = t.timestamp() / 86400 + 2440587.5
    c = (jd - 2451545) / 36525
    r = math.radians
    l0 = (280.46646 + c * (36000.76983 + 0.0003032 * c)) % 360
    m = 357.52911 + c * (35999.05029 - 0.0001537 * c)
    e = 0.016708634 - c * (0.000042037 + 0.0000001267 * c)
    k = math.sin(r(m)) * (1.914602 - c * (0.004817 + 0.000014 * c)) + math.sin(r(2 * m)) * (0.019993 - 0.000101 * c) + math.sin(r(3 * m)) * 0.000289
    om = r(125.04 - 1934.136 * c)
    la = l0 + k - 0.00569 - 0.00478 * math.sin(om)
    ep = 23 + (26 + (21.448 - c * (46.815 + c * (0.00059 - c * 0.001813))) / 60) / 60 + 0.00256 * math.cos(om)
    d = math.asin(math.sin(r(ep)) * math.sin(r(la)))
    y = math.tan(r(ep) / 2) ** 2
    eq = 4 * math.degrees(y * math.sin(2 * r(l0)) - 2 * e * math.sin(r(m)) + 4 * e * y * math.sin(r(m)) * math.cos(2 * r(l0)) - 0.5 * y * y * math.sin(4 * r(l0)) - 1.25 * e * e * math.sin(2 * r(m)))
    perc = t.hour * 60 + t.minute + t.second / 60
    ha = r((perc + eq + 4 * lon) / 4 - 180)
    f = r(lat)
    h = math.asin(math.sin(f) * math.sin(d) + math.cos(f) * math.cos(d) * math.cos(ha))
    az = math.degrees(math.atan2(math.sin(ha), math.cos(ha) * math.sin(f) - math.tan(d) * math.cos(f))) + 180
    hf = math.degrees(h)
    if hf > -1:  # légköri fénytörés (Bennett)
        hf += 1 / math.tan(r(hf + 7.31 / (hf + 4.4))) / 60
    return az % 360, hf


def fejezetjel(i, n=33):
    """A fejezetjelek ideje: Budapest, 2026. június 21., 5:30-tól 27 percenként, nyári időszámítás."""
    t = datetime(2026, 6, 21, 3, 30, tzinfo=UTC) + timedelta(minutes=27 * (i - 1) * 32 / (n - 1))
    return t, *nap(*BP, t)


def arnyek(az, mag, h=1.0):
    """Egy h magas függőleges rúd árnyékának vége: (kelet, észak)."""
    q = h / math.tan(math.radians(mag))
    return -q * math.sin(math.radians(az)), -q * math.cos(math.radians(az))


if __name__ == "__main__":
    for nev, a, b, t in (
        ("Budapest, napforduló, delelés", *BP, datetime(2026, 6, 21, 10, 45, tzinfo=UTC)),
        ("Le Havre, 1872. november 13., 7:35 helyi középidő", 49.4870, 0.1080, datetime(1872, 11, 13, 7, 34, 34, tzinfo=UTC)),
        ("Hernandez, 1941. november 1., 16:49:20 (UTC-7), Nap", 36.0567, -106.1180, datetime(1941, 11, 1, 23, 49, 20, tzinfo=UTC)),
        ("Zelevet, 2015. március 20., 8:00 UTC", 10.98, 13.98, datetime(2015, 3, 20, 8, 0, tzinfo=UTC)),
    ):
        print(nev, "azimut {:.2f}°, magasság {:.2f}°".format(*nap(a, b, t)))
    for i in (1, 9, 17, 25, 33):
        print(i, fejezetjel(i)[0].strftime("%H:%M UTC"), "{:.1f} {:.1f}".format(*fejezetjel(i)[1:]))
