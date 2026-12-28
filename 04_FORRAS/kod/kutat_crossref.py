"""Szakirodalmi adatok ellenőrzése a Crossref és az Europe PMC felületén."""

import json
import os
import subprocess
import urllib.parse
from pathlib import Path

KI = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../05_KUTATAS/web/tudomany")
KERD = [
    "Block The long history of OSINT Journal of Intelligence History 2024",
    "Hulnick The downside of open source intelligence International Journal of Intelligence and CounterIntelligence 2002",
    "Omand Bartlett Miller Introducing social media intelligence SOCMINT Intelligence and National Security 2012",
    "Brier Verification of forecasts expressed in terms of probability Monthly Weather Review 1950",
    "Mandel Barnes Accuracy of forecasts in strategic intelligence PNAS 2014",
    "Dhami Belton Mandel The analysis of competing hypotheses in intelligence analysis Applied Cognitive Psychology 2019",
    "Tetlock Expert Political Judgment Princeton 2005",
    "Mellers Psychological strategies for winning a geopolitical forecasting tournament Psychological Science 2014",
    "Park Illuminating dark fishing fleets in North Korea Science Advances 2020",
    "Rigby Preliminary yield estimation of the 2020 Beirut explosion using video footage from social media Shock Waves",
    "Madoff ProMED-mail an early warning system for emerging diseases Clinical Infectious Diseases 2004",
    "Zook Volunteered geographic information and crowdsourcing disaster relief Haitian earthquake 2010",
    "Munro Crowdsourcing and the crisis-affected community Mission 4636 Information Retrieval 2013",
    "Soden Palen From crowdsourced mapping to community mapping OpenStreetMap Haiti 2014",
    "Klein Scholarly context not found one in five articles suffers from reference rot PLOS ONE 2014",
    "Zittrain Albert Lessig Perma scoping and addressing the problem of link and reference rot 2014",
    "Benford The law of anomalous numbers Proceedings of the American Philosophical Society 1938",
    "Newcomb Note on the frequency of use of the different digits in natural numbers American Journal of Mathematics 1881",
    "Freeman A set of measures of centrality based on betweenness Sociometry 1977",
    "Granovetter The strength of weak ties American Journal of Sociology 1973",
    "Nightingale Farid AI-synthesized faces are indistinguishable from real faces and more trustworthy PNAS 2022",
    "Groh Deepfake detection by human crowds machines and machine-informed crowds PNAS 2022",
    "Kee O'Brien Farid Exposing photo manipulation with inconsistent shadows ACM Transactions on Graphics 2013",
    "Farr The Shuttle Radar Topography Mission Reviews of Geophysics 2007",
    "Starbird Rumors false flags and digital vigilantes misinformation on Twitter after the 2013 Boston marathon bombing",
    "Vosoughi Roy Aral The spread of true and false news online Science 2018",
    "Wineburg McGrew Lateral reading and the nature of expertise Teachers College Record 2019",
    "Kahneman Tversky On the psychology of prediction Psychological Review 1973",
    "Gigerenzer Helping doctors and patients make sense of health statistics 2007",
    "Nickerson Confirmation bias a ubiquitous phenomenon in many guises Review of General Psychology 1998",
    "de Montjoye Unique in the crowd the privacy bounds of human mobility Scientific Reports 2013",
    "Sweeney k-anonymity a model for protecting privacy 2002",
    "Farid Photo Forensics MIT Press 2016",
    "Dubberley Koenig Murray Digital Witness Oxford University Press 2020",
    "Holloway Stalin and the Bomb Yale University Press 1994",
    "Todd The final fall an essay on the decomposition of the Soviet sphere 1979",
    "Wohlstetter Pearl Harbor Warning and Decision Stanford 1962",
    "Olson Celestial Sleuth Springer 2014",
    "Rhodes The Making of the Atomic Bomb 1986",
    "Heuer Pherson Structured Analytic Techniques for Intelligence Analysis",
    "Kahn The Codebreakers 1967",
    "Casana Declassified U-2 spy plane photographs Corona archaeology Antiquity",
    "Freifeld HealthMap global infectious disease monitoring Journal of the American Medical Informatics Association 2008",
    "Koettl Murray Dubberley Open source investigation for human rights reporting",
    "Higgins We Are Bellingcat Bloomsbury 2021",
    "Hayden McGlynn Reverse image search accuracy provenance fact-checking images",
    "Moran Ford Gioe Open-source intelligence digital age Intelligence and National Security",
    "Pastor-Galindo The not yet exploited goldmine of OSINT IEEE Access 2020",
    "Kruger Dunning Unskilled? overconfidence calibration Lichtenstein Fischhoff",
    "Johnson Assigned to Listen BBC Monitoring Service history wartime",
]


def curl(u):
    c = ["curl", "-sL", "--max-time", "45", "-A", "research-client/1.0"]
    if os.environ.get("PROXY"):
        c += ["-x", os.environ["PROXY"], "--cacert", os.environ["CA"]]
    return subprocess.run([*c, u], capture_output=True, check=False).stdout


os.makedirs(KI, exist_ok=True)
ki = []
for k in KERD:
    q = urllib.parse.quote(k)
    try:
        t = json.loads(curl(f"https://api.crossref.org/works?rows=2&select=DOI,title,author,issued,container-title,volume,issue,page,publisher&query.bibliographic={q}"))["message"]["items"]
    except (json.JSONDecodeError, KeyError):
        t = []
    print("Q", k[:60])
    for x in t:
        a = ", ".join(z.get("family", "?") for z in x.get("author", [])[:4])
        print(
            "   ",
            a,
            x["issued"]["date-parts"][0][0],
            "|",
            x.get("title", [""])[0][:120],
            "|",
            (x.get("container-title") or [x.get("publisher")])[0],
            x.get("volume"),
            x.get("issue"),
            x.get("page"),
            x["DOI"],
        )
        if x.get("DOI", "").startswith(("10.1126", "10.1038", "10.1073", "10.1371")) and x is t[0]:
            try:
                e = json.loads(curl(f"https://www.ebi.ac.uk/europepmc/webservices/rest/search?format=json&resultType=core&query=DOI:{x['DOI']}"))["resultList"]["result"]
                x["abstract"] = e[0].get("abstractText") if e else None
            except (json.JSONDecodeError, KeyError, IndexError):
                pass
    ki.append({"kerdes": k, "talalat": t})
Path(os.path.join(KI, "crossref.json")).write_text(json.dumps(ki, ensure_ascii=False, indent=1), encoding="utf-8")
