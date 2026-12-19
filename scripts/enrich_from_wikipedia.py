#!/usr/bin/env python3
"""Enrich Aotearoa Music Makers (Musicians NZ) from Wikipedia & Wikimedia Commons.

Usage:
    python3 scripts/enrich_from_wikipedia.py [--no-cache] [--refresh-images]

Reads all seeded acts from db/seed.sql and:
  1. Batches polite MediaWiki API requests (wikitext infobox, intro extract,
     article byte length, language links, pageimages).
  2. Extracts genre, city, and NZ region with confidence ratings (high/medium/low),
     and detects disambiguation / non-music / broken Wikipedia targets.
  3. Synthesizes conservative, fame-scaled, original-phrasing bio_short copy
     from structured facts and verifies distance from Wikipedia lead text via
     6-gram overlap checks.
  4. Searches Wikipedia & Wikimedia Commons for genuine Public Domain (PD / CC0)
     photographs ONLY — strictly excluding fair-use, local non-free, and
     CC-BY / CC-BY-SA / GFDL images, with strict subject verification.
  5. Writes:
       - db/enrichment_updates.sql          (safe, idempotent UPDATEs for existing schema)
       - db/image_columns_migration.sql     (optional migration + UPDATEs for PD images)
       - reports/enrichment_report.json     (full structured audit data)
       - reports/enrichment_review.md       (human-readable review & flagged items)
"""

from __future__ import annotations

import argparse
import hashlib
import html
import json
import pathlib
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from collections import Counter
from typing import Any

from seed_from_wikipedia import EXCLUDED_SLUGS

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEED_SQL = ROOT / "db" / "seed.sql"
OUT_SQL = ROOT / "db" / "enrichment_updates.sql"
OUT_IMG_MIGRATION = ROOT / "db" / "image_columns_migration.sql"
REPORTS_DIR = ROOT / "reports"
OUT_REPORT_JSON = REPORTS_DIR / "enrichment_report.json"
OUT_REPORT_MD = REPORTS_DIR / "enrichment_review.md"
CACHE_PATH = pathlib.Path("/tmp/amm_enrichment_cache_v1.json")

USER_AGENT = "AotearoaMusicMakers-Enrich/1.0 (https://github.com/bicycular/aotearoa-music-makers)"
ENWIKI_API = "https://en.wikipedia.org/w/api.php"
COMMONS_API = "https://commons.wikimedia.org/w/api.php"

# ---------------------------------------------------------------------------
# New Zealand City / Town / Suburb -> Region Mapping
# ---------------------------------------------------------------------------
NZ_PLACE_TO_REGION: dict[str, tuple[str | None, str]] = {
    # Northland
    "northland": (None, "Northland"),
    "whangarei": ("Whangārei", "Northland"),
    "whangārei": ("Whangārei", "Northland"),
    "kerikeri": ("Kerikeri", "Northland"),
    "kaitaia": ("Kaitaia", "Northland"),
    "kaitāia": ("Kaitaia", "Northland"),
    "paihia": ("Paihia", "Northland"),
    "dargaville": ("Dargaville", "Northland"),
    "kaikohe": ("Kaikohe", "Northland"),
    "russell": ("Russell", "Northland"),
    "waipu": ("Waipū", "Northland"),
    "waipū": ("Waipū", "Northland"),
    "kawakawa": ("Kawakawa", "Northland"),
    "bay of islands": (None, "Northland"),
    "hokianga": ("Hokianga", "Northland"),
    "mangawhai": ("Mangawhai", "Northland"),
    # Auckland
    "auckland": ("Auckland", "Auckland"),
    "tamaki makaurau": ("Auckland", "Auckland"),
    "tāmaki makaurau": ("Auckland", "Auckland"),
    "south auckland": ("Auckland", "Auckland"),
    "west auckland": ("Auckland", "Auckland"),
    "north shore": ("Auckland", "Auckland"),
    "north shore city": ("Auckland", "Auckland"),
    "waitakere": ("Auckland", "Auckland"),
    "waitākere": ("Auckland", "Auckland"),
    "manukau": ("Auckland", "Auckland"),
    "manukau city": ("Auckland", "Auckland"),
    "papakura": ("Auckland", "Auckland"),
    "papatoetoe": ("Auckland", "Auckland"),
    "mangere": ("Auckland", "Auckland"),
    "māngere": ("Auckland", "Auckland"),
    "otara": ("Auckland", "Auckland"),
    "ōtara": ("Auckland", "Auckland"),
    "otahuhu": ("Auckland", "Auckland"),
    "ōtāhuhu": ("Auckland", "Auckland"),
    "devonport": ("Auckland", "Auckland"),
    "takapuna": ("Auckland", "Auckland"),
    "ponsonby": ("Auckland", "Auckland"),
    "grey lynn": ("Auckland", "Auckland"),
    "parnell": ("Auckland", "Auckland"),
    "mt eden": ("Auckland", "Auckland"),
    "mount eden": ("Auckland", "Auckland"),
    "onehunga": ("Auckland", "Auckland"),
    "avondale": ("Auckland", "Auckland"),
    "henderson": ("Auckland", "Auckland"),
    "titirangi": ("Auckland", "Auckland"),
    "glen innes": ("Auckland", "Auckland"),
    "pakuranga": ("Auckland", "Auckland"),
    "howick": ("Auckland", "Auckland"),
    "pukekohe": ("Pukekohe", "Auckland"),
    "waiheke island": ("Waiheke Island", "Auckland"),
    "waiheke": ("Waiheke Island", "Auckland"),
    "warkworth": ("Warkworth", "Auckland"),
    "hibiscus coast": ("Auckland", "Auckland"),
    "orewa": ("Orewa", "Auckland"),
    # Waikato
    "waikato": (None, "Waikato"),
    "hamilton": ("Hamilton", "Waikato"),
    "kirikiriroa": ("Hamilton", "Waikato"),
    "cambridge": ("Cambridge", "Waikato"),
    "te awamutu": ("Te Awamutu", "Waikato"),
    "raglan": ("Raglan", "Waikato"),
    "thames": ("Thames", "Waikato"),
    "coromandel": ("Coromandel", "Waikato"),
    "taupo": ("Taupō", "Waikato"),
    "taupō": ("Taupō", "Waikato"),
    "tokoroa": ("Tokoroa", "Waikato"),
    "huntly": ("Huntly", "Waikato"),
    "morrinsville": ("Morrinsville", "Waikato"),
    "matamata": ("Matamata", "Waikato"),
    "ngaruawahia": ("Ngāruawāhia", "Waikato"),
    "ngāruawāhia": ("Ngāruawāhia", "Waikato"),
    "te kuiti": ("Te Kūiti", "Waikato"),
    "te kūiti": ("Te Kūiti", "Waikato"),
    "paeroa": ("Paeroa", "Waikato"),
    "waihi": ("Waihī", "Waikato"),
    "whitianga": ("Whitianga", "Waikato"),
    "putāruru": ("Putāruru", "Waikato"),
    "putaruru": ("Putāruru", "Waikato"),
    "otorohanga": ("Ōtorohanga", "Waikato"),
    # Bay of Plenty
    "bay of plenty": (None, "Bay of Plenty"),
    "tauranga": ("Tauranga", "Bay of Plenty"),
    "mount maunganui": ("Mount Maunganui", "Bay of Plenty"),
    "rotorua": ("Rotorua", "Bay of Plenty"),
    "whakatane": ("Whakatāne", "Bay of Plenty"),
    "whakatāne": ("Whakatāne", "Bay of Plenty"),
    "te puke": ("Te Puke", "Bay of Plenty"),
    "kawerau": ("Kawerau", "Bay of Plenty"),
    "opotiki": ("Ōpōtiki", "Bay of Plenty"),
    "ōpōtiki": ("Ōpōtiki", "Bay of Plenty"),
    "katikati": ("Katikati", "Bay of Plenty"),
    "maketu": ("Maketū", "Bay of Plenty"),
    # Gisborne
    "gisborne": ("Gisborne", "Gisborne"),
    "ruatoria": ("Ruatoria", "Gisborne"),
    "ruatōria": ("Ruatoria", "Gisborne"),
    "tolaga bay": ("Tolaga Bay", "Gisborne"),
    "east cape": (None, "Gisborne"),
    # Hawke's Bay
    "hawke's bay": (None, "Hawke's Bay"),
    "hawkes bay": (None, "Hawke's Bay"),
    "napier": ("Napier", "Hawke's Bay"),
    "hastings": ("Hastings", "Hawke's Bay"),
    "havelock north": ("Havelock North", "Hawke's Bay"),
    "wairoa": ("Wairoa", "Hawke's Bay"),
    "waipukurau": ("Waipukurau", "Hawke's Bay"),
    "waipawa": ("Waipawa", "Hawke's Bay"),
    # Taranaki
    "taranaki": (None, "Taranaki"),
    "new plymouth": ("New Plymouth", "Taranaki"),
    "hawera": ("Hāwera", "Taranaki"),
    "hāwera": ("Hāwera", "Taranaki"),
    "stratford": ("Stratford", "Taranaki"),
    "waitara": ("Waitara", "Taranaki"),
    "patea": ("Pātea", "Taranaki"),
    "pātea": ("Pātea", "Taranaki"),
    "inglewood": ("Inglewood", "Taranaki"),
    "eltham": ("Eltham", "Taranaki"),
    "opunake": ("Ōpunake", "Taranaki"),
    # Manawatū-Whanganui
    "manawatu-whanganui": (None, "Manawatū-Whanganui"),
    "manawatū-whanganui": (None, "Manawatū-Whanganui"),
    "manawatu": (None, "Manawatū-Whanganui"),
    "manawatū": (None, "Manawatū-Whanganui"),
    "palmerston north": ("Palmerston North", "Manawatū-Whanganui"),
    "whanganui": ("Whanganui", "Manawatū-Whanganui"),
    "wanganui": ("Whanganui", "Manawatū-Whanganui"),
    "feilding": ("Feilding", "Manawatū-Whanganui"),
    "levin": ("Levin", "Manawatū-Whanganui"),
    "marton": ("Marton", "Manawatū-Whanganui"),
    "taihape": ("Taihape", "Manawatū-Whanganui"),
    "dannevirke": ("Dannevirke", "Manawatū-Whanganui"),
    "foxton": ("Foxton", "Manawatū-Whanganui"),
    "taumarunui": ("Taumarunui", "Manawatū-Whanganui"),
    "ohakune": ("Ohakune", "Manawatū-Whanganui"),
    "bulls": ("Bulls", "Manawatū-Whanganui"),
    # Wellington
    "wellington": ("Wellington", "Wellington"),
    "te whanganui-a-tara": ("Wellington", "Wellington"),
    "lower hutt": ("Lower Hutt", "Wellington"),
    "upper hutt": ("Upper Hutt", "Wellington"),
    "hutt valley": ("Lower Hutt", "Wellington"),
    "porirua": ("Porirua", "Wellington"),
    "petone": ("Lower Hutt", "Wellington"),
    "kapiti": ("Kāpiti Coast", "Wellington"),
    "kāpiti": ("Kāpiti Coast", "Wellington"),
    "kapiti coast": ("Kāpiti Coast", "Wellington"),
    "paraparaumu": ("Paraparaumu", "Wellington"),
    "paekakariki": ("Paekākāriki", "Wellington"),
    "paekākāriki": ("Paekākāriki", "Wellington"),
    "waikanae": ("Waikanae", "Wellington"),
    "otaki": ("Ōtaki", "Wellington"),
    "ōtaki": ("Ōtaki", "Wellington"),
    "masterton": ("Masterton", "Wellington"),
    "wairarapa": (None, "Wellington"),
    "martinborough": ("Martinborough", "Wellington"),
    "greytown": ("Greytown", "Wellington"),
    "featherston": ("Featherston", "Wellington"),
    "carterton": ("Carterton", "Wellington"),
    "lyall bay": ("Wellington", "Wellington"),
    "newtown": ("Wellington", "Wellington"),
    "miramar": ("Wellington", "Wellington"),
    # Tasman
    "tasman": (None, "Tasman"),
    "richmond": ("Richmond", "Tasman"),
    "motueka": ("Motueka", "Tasman"),
    "takaka": ("Tākaka", "Tasman"),
    "tākaka": ("Tākaka", "Tasman"),
    "golden bay": ("Golden Bay", "Tasman"),
    # Nelson
    "nelson": ("Nelson", "Nelson"),
    # Marlborough
    "marlborough": (None, "Marlborough"),
    "blenheim": ("Blenheim", "Marlborough"),
    "picton": ("Picton", "Marlborough"),
    # West Coast
    "west coast": (None, "West Coast"),
    "greymouth": ("Greymouth", "West Coast"),
    "hokitika": ("Hokitika", "West Coast"),
    "westport": ("Westport", "West Coast"),
    "reefton": ("Reefton", "West Coast"),
    # Canterbury
    "canterbury": (None, "Canterbury"),
    "christchurch": ("Christchurch", "Canterbury"),
    "otautahi": ("Christchurch", "Canterbury"),
    "ōtautahi": ("Christchurch", "Canterbury"),
    "lyttelton": ("Lyttelton", "Canterbury"),
    "timaru": ("Timaru", "Canterbury"),
    "ashburton": ("Ashburton", "Canterbury"),
    "rangiora": ("Rangiora", "Canterbury"),
    "kaiapoi": ("Kaiapoi", "Canterbury"),
    "kaikoura": ("Kaikōura", "Canterbury"),
    "kaikōura": ("Kaikōura", "Canterbury"),
    "akaroa": ("Akaroa", "Canterbury"),
    "waimate": ("Waimate", "Canterbury"),
    "temuka": ("Temuka", "Canterbury"),
    "rolleston": ("Rolleston", "Canterbury"),
    "lincoln": ("Lincoln", "Canterbury"),
    "banks peninsula": ("Banks Peninsula", "Canterbury"),
    # Otago
    "otago": (None, "Otago"),
    "dunedin": ("Dunedin", "Otago"),
    "otepoti": ("Dunedin", "Otago"),
    "ōtepoti": ("Dunedin", "Otago"),
    "queenstown": ("Queenstown", "Otago"),
    "wanaka": ("Wānaka", "Otago"),
    "wānaka": ("Wānaka", "Otago"),
    "oamaru": ("Oamaru", "Otago"),
    "mosgiel": ("Mosgiel", "Otago"),
    "port chalmers": ("Port Chalmers", "Otago"),
    "alexandra": ("Alexandra", "Otago"),
    "cromwell": ("Cromwell", "Otago"),
    "balclutha": ("Balclutha", "Otago"),
    "arrowtown": ("Arrowtown", "Otago"),
    "milton": ("Milton", "Otago"),
    "central otago": (None, "Otago"),
    # Southland
    "southland": (None, "Southland"),
    "invercargill": ("Invercargill", "Southland"),
    "gore": ("Gore", "Southland"),
    "bluff": ("Bluff", "Southland"),
    "winton": ("Winton", "Southland"),
    "te anau": ("Te Anau", "Southland"),
    "stewart island": ("Stewart Island", "Southland"),
    "mataura": ("Mataura", "Southland"),
}

KNOWN_GENRES = [
    "alternative rock", "indie rock", "indie pop", "indie folk", "pop rock",
    "synth-pop", "synthpop", "electropop", "dream pop", "chamber pop", "art pop",
    "power pop", "jangle pop", "noise pop", "baroque pop", "psychedelic rock",
    "psychedelic pop", "progressive rock", "hard rock", "punk rock", "post-punk",
    "pop punk", "skate punk", "hardcore punk", "metalcore", "death metal",
    "thrash metal", "heavy metal", "groove metal", "doom metal", "sludge metal",
    "alternative metal", "nu metal", "folk rock", "country rock", "blues rock",
    "garage rock", "surf rock", "stoner rock", "post-rock", "math rock",
    "hip hop", "hip-hop", "drum and bass", "trip hop", "downtempo", "electronica",
    "electronic", "ambient", "house music", "techno", "dubstep", "dub", "reggae",
    "roots reggae", "ska", "r&b", "rhythm and blues", "neo-soul", "soul", "funk",
    "jazz", "jazz fusion", "swing", "blues", "country", "alt-country", "americana",
    "folk", "contemporary folk", "classical", "opera", "choral", "kapa haka",
    "waiata", "world music", "gospel", "contemporary christian", "rock", "pop",
    "punk", "metal", "rap", "grunge", "shoegaze", "new wave", "disco", "dance-pop",
    "comedy rock", "musical comedy", "experimental", "avant-garde", "noise rock",
    "acoustic", "easy listening", "big band", "bluegrass",
]
KNOWN_GENRES.sort(key=len, reverse=True)


# ---------------------------------------------------------------------------
# HTTP / MediaWiki Helpers
# ---------------------------------------------------------------------------
def api_get(base_url: str, params: dict[str, Any], retries: int = 3) -> dict[str, Any]:
    params = {**params, "format": "json", "formatversion": "2"}
    qs = urllib.parse.urlencode(params)
    url = f"{base_url}?{qs}"
    for attempt in range(retries):
        req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
        try:
            with urllib.request.urlopen(req, timeout=45) as resp:
                return json.loads(resp.read().decode("utf-8"))
        except (urllib.error.URLError, TimeoutError, json.JSONDecodeError):
            if attempt == retries - 1:
                raise
            time.sleep(1.5 * (attempt + 1))
    return {}


def parse_seed_sql(path: pathlib.Path) -> list[dict[str, Any]]:
    text = path.read_text(encoding="utf-8")
    pattern = re.compile(r"^  \('((?:[^']|'')*)', '([^']*)', (NULL|'(?:[^']|'')*')\)", re.M)
    rows = []
    for m in pattern.finditer(text):
        name = m.group(1).replace("''", "'")
        slug = m.group(2)
        if slug in EXCLUDED_SLUGS:
            continue
        raw_url = m.group(3)
        url = None if raw_url == "NULL" else raw_url[1:-1].replace("''", "'")
        title = None
        if url and "/wiki/" in url:
            title = urllib.parse.unquote(url.split("/wiki/", 1)[1]).replace("_", " ")
        rows.append({"name": name, "slug": slug, "wikipedia_url": url, "wiki_title": title})
    return rows


def fetch_wikipedia_batch_data(titles: list[str]) -> dict[str, dict[str, Any]]:
    results: dict[str, dict[str, Any]] = {}
    unique_titles = list(dict.fromkeys(t for t in titles if t))

    batch_size = 20
    for i in range(0, len(unique_titles), batch_size):
        batch = unique_titles[i : i + batch_size]
        data = api_get(
            ENWIKI_API,
            {
                "action": "query",
                "redirects": "1",
                "titles": "|".join(batch),
                "prop": "info|extracts|revisions|pageimages",
                "exintro": "1",
                "explaintext": "1",
                "exlimit": "max",
                "rvprop": "content",
                "rvslots": "main",
                "piprop": "original|name",
                "pilimit": "max",
            },
        )
        query = data.get("query", {})
        norm_map = {n["from"]: n["to"] for n in query.get("normalized", [])}
        redir_map = {r["from"]: r["to"] for r in query.get("redirects", [])}
        pages_by_title = {p["title"]: p for p in query.get("pages", [])}

        for orig_title in batch:
            t = norm_map.get(orig_title, orig_title)
            redirected_to = None
            if t in redir_map:
                t = redir_map[t]
                redirected_to = t
            page = pages_by_title.get(t, {})
            missing = bool(page.get("missing"))
            wikitext = ""
            revs = page.get("revisions") or []
            if revs:
                slots = revs[0].get("slots", {})
                wikitext = slots.get("main", {}).get("content", "") or ""
            results[orig_title] = {
                "requested_title": orig_title,
                "resolved_title": page.get("title", t),
                "redirected_to": redirected_to,
                "missing": missing,
                "pageid": page.get("pageid"),
                "length": page.get("length", 0),
                "extract": page.get("extract", "") or "",
                "wikitext": wikitext,
                "pageimage": page.get("pageimage"),
                "original_image": (page.get("original") or {}).get("source"),
                "langlinks_count": 0,
            }
        time.sleep(0.2)

    resolved_to_orig: dict[str, list[str]] = {}
    for orig, info in results.items():
        if not info["missing"] and info["resolved_title"]:
            resolved_to_orig.setdefault(info["resolved_title"], []).append(orig)
    resolved_list = list(resolved_to_orig.keys())

    for i in range(0, len(resolved_list), 50):
        batch = resolved_list[i : i + 50]
        cont: dict[str, Any] = {}
        counts: Counter[str] = Counter()
        while True:
            params = {
                "action": "query",
                "titles": "|".join(batch),
                "prop": "langlinks",
                "lllimit": "max",
                **cont,
            }
            data = api_get(ENWIKI_API, params)
            for p in data.get("query", {}).get("pages", []):
                counts[p["title"]] += len(p.get("langlinks", []))
            if "continue" in data:
                cont = data["continue"]
                time.sleep(0.1)
            else:
                break
        for rtitle, cnt in counts.items():
            for orig in resolved_to_orig.get(rtitle, []):
                results[orig]["langlinks_count"] = cnt
        time.sleep(0.15)

    return results


# ---------------------------------------------------------------------------
# Wikitext & Infobox Parsing
# ---------------------------------------------------------------------------
def is_bad_wiki_target(name: str, wd: dict[str, Any]) -> str | None:
    """Detect disambiguation pages or clearly wrong non-music redirect targets."""
    wikitext = wd.get("wikitext", "")
    extract = wd.get("extract", "")
    resolved = wd.get("resolved_title", "") or ""
    if re.search(r"\{\{\s*(?:disambiguation|disambig|hndis|geodis|dab)\b", wikitext, re.I):
        return f"disambiguation page ({resolved})"
    if re.search(r"\b(?:season \d+|series \d+)\b", resolved, re.I):
        return f"redirected to TV season page ({resolved})"
    # Check if the article has no music/artist signals at all
    lead_low = (extract or "")[:600].lower()
    wiki_low = wikitext[:2000].lower()
    music_signals = (
        "music", "band", "singer", "album", "song", "guitar", "vocal", "rapper",
        "composer", "opera", "choir", "orchestra", "record", "rock", "pop", "jazz",
        "hip hop", "reggae", "punk", "metal", "folk", "electronic", "dj", "pianist",
        "violinist", "drummer", "soprano", "tenor", "conductor", "soundtrack", "entertainer", "quartet",
    )
    if not any(sig in lead_low or sig in wiki_low for sig in music_signals):
        return f"non-music Wikipedia page ({resolved})"
    return None


def extract_infobox(wikitext: str) -> tuple[str | None, dict[str, str]]:
    m = re.search(r"\{\{\s*Infobox\b([^\n|}]*)", wikitext, re.I)
    if not m:
        return None, {}
    box_type = m.group(1).strip()
    start = m.start()
    depth = 0
    end = len(wikitext)
    i = start
    while i < len(wikitext) - 1:
        two = wikitext[i : i + 2]
        if two == "{{":
            depth += 1
            i += 2
            continue
        if two == "}}":
            depth -= 1
            i += 2
            if depth == 0:
                end = i
                break
            continue
        i += 1
    block = wikitext[start:end]

    fields: dict[str, str] = {}
    cur_key: str | None = None
    cur_val: list[str] = []

    def flush():
        nonlocal cur_key, cur_val
        if cur_key is not None:
            fields[cur_key] = "\n".join(cur_val).strip()
        cur_key = None
        cur_val = []

    lines = block.splitlines()
    nested = 0
    for line in lines[1:]:
        if nested == 0:
            kv = re.match(r"^\s*\|\s*([A-Za-z0-9_ -]+?)\s*=(.*)$", line)
            if kv:
                flush()
                cur_key = kv.group(1).strip().lower().replace(" ", "_")
                rest = kv.group(2)
                cur_val.append(rest)
                nested += rest.count("{{") - rest.count("}}")
                nested += rest.count("[[") - rest.count("]]")
                if nested < 0:
                    nested = 0
                continue
        if cur_key is not None:
            cur_val.append(line)
        nested += line.count("{{") - line.count("}}")
        nested += line.count("[[") - line.count("]]")
        if nested < 0:
            nested = 0
    flush()
    return box_type, fields


def clean_wiki_markup(text: str) -> str:
    if not text:
        return ""
    s = html.unescape(text).replace("\u00a0", " ")
    s = re.sub(r"<!--.*?-->", "", s, flags=re.S)
    # flatlist/plainlist with attributes: {{flatlist|class=nowraplinks| * ...}}
    s = re.sub(r"(\{\{\s*(?:flatlist|plainlist|hlist)\s*\|)\s*(?:[a-z_-]+\s*=\s*[^|{}\n]*\|)+", r"\1", s, flags=re.I)
    s = re.sub(r"<ref\b[^>]*>.*?</ref>", "", s, flags=re.S | re.I)
    s = re.sub(r"<ref\b[^/>]*/\s*>", "", s, flags=re.I)
    s = re.sub(r"<br\s*/?>", ", ", s, flags=re.I)
    # A following infobox parameter can leak in when its name has characters the
    # field parser does not recognise, e.g. "[[Soft Rock]]\n|Occupation(s) =".
    s = re.split(r"\n\s*\|\s*[^=\n|]{1,40}=", s)[0]
    s = re.sub(r"</?(?:small|big|span|div|sup|sub|nowiki|center|u|s|b|i)\b[^>]*>", "", s, flags=re.I)

    for _ in range(5):
        def _expand_list(m: re.Match) -> str:
            inner = m.group(1)
            items = [re.sub(r"^\s*\*+\s*", "", ln).strip() for ln in inner.splitlines()]
            return ", ".join(it for it in items if it)

        s_new = re.sub(
            r"\{\{\s*(?:flatlist|plainlist|plain\s+list|flat\s+list)\s*\|([^{}]*)\}\}",
            _expand_list,
            s,
            flags=re.I | re.S,
        )

        def _expand_pipe_list(m: re.Match) -> str:
            parts = [p.strip() for p in m.group(1).split("|")]
            parts = [p for p in parts if p and "=" not in p]
            return ", ".join(parts)

        s_new = re.sub(
            r"\{\{\s*(?:hlist|ubl|unbulleted\s+list|collapsible\s+list|nowrap|lang(?:-[a-z]+)?)\s*\|([^{}]*)\}\}",
            _expand_pipe_list,
            s_new,
            flags=re.I | re.S,
        )
        s_new = re.sub(
            r"\{\{\s*(?:birth|death|start|end)\s+date[^|}]*\|(?:df=y(?:es)?\||mf=y(?:es)?\|)*(\d{4})[^{}]*\}\}",
            r"\1",
            s_new,
            flags=re.I,
        )
        s_new = re.sub(r"\{\{\s*(?:sfn|efn|cn|citation needed|note|refn|nbsp)[^{}]*\}\}", "", s_new, flags=re.I)
        if s_new == s:
            break
        s = s_new

    for _ in range(4):
        s_new = re.sub(r"\{\{[^{}]*\}\}", "", s)
        if s_new == s:
            break
        s = s_new

    # Insert comma between adjacent wikilinks like [[Roots reggae]] [[Dub]]
    s = re.sub(r"\]\]\s+\[\[", "]], [[", s)

    def _link(m: re.Match) -> str:
        target, label = m.group(1).strip(), (m.group(2) or "").strip()
        if not label:
            return target
        t_clean = re.sub(r"\s*\([^)]*\)\s*$", "", target).strip()
        if label.casefold() != t_clean.casefold() and t_clean.casefold().startswith(label.casefold() + " "):
            extra = t_clean[len(label):].strip().casefold()
            if extra in ("records", "recordings", "record co.", "record label"):
                return t_clean
        return label

    s = re.sub(r"\[\[([^|\]]+)(?:\|([^\]]*))?\]\]", _link, s)
    s = re.sub(r"\b(?:File|Image|Category):[^\],]+", "", s, flags=re.I)
    s = s.replace("'''", "").replace("''", "")
    # Any stray template braces left over (e.g. a field whose value is just "}}")
    s = s.replace("{{", " ").replace("}}", " ")
    s = re.sub(r"(?:^|\s)\|?\s*[A-Za-z][\w ()-]{0,30}=(?=\s|$)", " ", s)
    s = re.sub(r"^\s*\*+\s*", "", s, flags=re.M)
    s = re.sub(r"\s*\n+\s*", ", ", s)
    s = re.sub(r"\s*,\s*,+", ", ", s)
    s = re.sub(r"\s{2,}", " ", s)
    return s.strip(" ,;•·")


# ---------------------------------------------------------------------------
# Genre & Origin Extraction
# ---------------------------------------------------------------------------
def normalize_genre_label(raw_g: str) -> str:
    g = re.sub(r"\([^)]*\)", "", raw_g).strip(" .;-")
    g = re.sub(r"\s+music$", "", g, flags=re.I).strip()
    if not g:
        return ""
    low = g.lower()
    if low == "r&b":
        return "R&B"
    if low == "contemporary r&b":
        return "Contemporary R&B"
    if low in ("hip hop", "hip-hop"):
        return "Hip hop"
    if low == "edm":
        return "EDM"
    if g.isupper() and len(g) <= 5:
        return g
    return g[0].upper() + g[1:]


NON_GENRE_LABELS = {"experimental literature", "musical and theatre company", "literature", "poetry"}

GENRE_JUNK_RE = re.compile(r"[{}\[\]|=<>]|^(?:various|other|multiple|n/?a|none|unknown)$", re.I)


def split_runtogether_genres(part: str) -> list[str]:
    """'Roots reggae Roots Rock Reggae' -> ['Roots reggae', 'Roots Rock Reggae'].

    Adjacent items separated only by a space lose their separator during cleaning;
    a lowercase word followed by a Capitalised word marks the join.
    """
    text = part.strip()
    for m in re.finditer(r"(\S+)\s+(?=[A-Z])", text):
        prev = m.group(1)
        left = text[: m.start(1) + len(prev)].strip()
        if (
            prev.islower()
            and prev not in ("and", "of", "the", "&", "n", "'n'", "in")
            and left.casefold() in KNOWN_GENRES
        ):
            return [left, text[m.end():].strip()]
    return [text] if text else []


def extract_genre(fields: dict[str, str], extract: str) -> tuple[str | None, str, str]:
    raw = fields.get("genre") or fields.get("genres") or ""
    cleaned = clean_wiki_markup(raw)
    if cleaned:
        parts = [q for p in re.split(r"[,;•·*/\n]+", cleaned) for q in split_runtogether_genres(p)]
        seen: set[str] = set()
        genres: list[str] = []
        for p in parts:
            g = normalize_genre_label(p)
            if not g or len(g) > 36 or len(g) < 2:
                continue
            if re.search(r"\b(cite|http|www\.|ref|edit)\b", g, re.I) or GENRE_JUNK_RE.search(g):
                continue
            if g.casefold() in NON_GENRE_LABELS:
                continue
            key = g.casefold()
            if key not in seen:
                seen.add(key)
                genres.append(g)
        if genres:
            return ", ".join(genres[:4]), "high", "infobox"

    if extract:
        lead = extract.split("\n")[0][:600].lower()
        found: list[str] = []
        for g in KNOWN_GENRES:
            if re.search(r"(?<![a-z])" + re.escape(g) + r"(?![a-z])", lead):
                if not any(g in existing.lower() for existing in found):
                    found.append(normalize_genre_label(g))
                if len(found) >= 3:
                    break
        if found:
            return ", ".join(found), "medium", "lead_text"

    return None, "low", "missing"


def match_nz_place(text: str) -> tuple[str | None, str | None]:
    if not text:
        return None, None
    low = text.lower()
    for key in sorted(NZ_PLACE_TO_REGION.keys(), key=len, reverse=True):
        if re.search(r"(?<![a-zāēīōū])" + re.escape(key) + r"(?![a-zāēīōū])", low):
            return NZ_PLACE_TO_REGION[key]
    return None, None


def extract_origin(fields: dict[str, str], extract: str) -> tuple[str | None, str | None, str, str]:
    for field_name in ("origin", "birth_place", "location", "residence"):
        raw = fields.get(field_name, "")
        if not raw:
            continue
        cleaned = clean_wiki_markup(raw)
        if not cleaned:
            continue
        city, region = match_nz_place(cleaned)
        if region:
            if city:
                conf = "high" if field_name in ("origin", "birth_place") else "medium"
                return city, region, conf, f"infobox:{field_name}"
            return None, region, "medium", f"infobox:{field_name} (region only)"
        non_nz_match = re.search(
            r"\b(Australia|Melbourne|Sydney|Brisbane|Perth|London|England|United Kingdom|UK|United States|USA|California|New York|Canada|Samoa|Tonga|Fiji|Scotland|Ireland|Germany|France|South Africa)\b",
            cleaned,
            re.I,
        )
        if non_nz_match and "new zealand" not in cleaned.lower():
            lcity, lregion = match_nz_place(extract[:500] if extract else "")
            if lregion:
                return lcity, lregion, "medium", f"infobox:{field_name} non-NZ ({cleaned[:45]}); NZ place from lead"
            return None, None, "low", f"non-NZ infobox:{field_name} ({cleaned[:60]})"
        if "new zealand" in cleaned.lower():
            lcity, lregion = match_nz_place(extract[:600] if extract else "")
            if lregion:
                return lcity, lregion, "medium", f"infobox:{field_name} generic NZ; city from lead"
            return None, None, "low", f"infobox:{field_name} only states New Zealand"

    if extract:
        lead = extract[:700]
        city, region = match_nz_place(lead)
        if region:
            return city, region, "medium", "lead_text"

    return None, None, "low", "missing"


# ---------------------------------------------------------------------------
# Original Editorial Bio Synthesizer (Fame-Scaled & Distance-Verified)
# ---------------------------------------------------------------------------
def determine_fame_tier(length: int, langlinks: int) -> str:
    if langlinks >= 18 or (length >= 45000 and langlinks >= 10):
        return "iconic"
    if langlinks >= 7 or length >= 20000:
        return "well_known"
    if langlinks >= 2 or length >= 7500:
        return "moderate"
    return "lesser_known"


def first_sentence(text: str) -> str:
    if not text:
        return ""
    para = text.split("\n")[0]
    m = re.search(r"(?<![A-Z]\.)(?<!Dr)(?<!Mr)(?<!Ms)(?<!St)\.\s+", para)
    return para[: m.start() + 1] if m else para[:260]


def infer_act_role(name: str, fields: dict[str, str], extract: str) -> tuple[str, bool]:
    bg = (fields.get("background") or "").lower().strip()
    occ = clean_wiki_markup(fields.get("occupation") or "").lower()
    # Empty member fields can hold stray markup ("''", "}}"), which must not count as members.
    has_members = any(
        re.search(r"[A-Za-z]", clean_wiki_markup(fields.get(k) or ""))
        for k in ("current_members", "past_members", "members")
    )
    s1 = first_sentence(extract).lower()

    is_solo_bg = any(k in bg for k in ("solo", "non_vocal", "classical", "non_performing"))
    is_group_bg = "group" in bg or "band" in bg or "ensemble" in bg

    if not is_solo_bg:
        if re.search(r"\bduo\b", s1) and not re.search(r"\b(?:member|half|part|singer|vocalist)\s+of\b", s1):
            return "duo", True
        if re.search(r"\btrio\b", s1) and not re.search(r"\b(?:member|part|singer)\s+of\b", s1):
            return "trio", True
        if re.search(r"\bchoir\b", s1) and not re.search(r"\b(?:conductor|director|member)\b", s1):
            return "choral ensemble", True
        s1_wo_name = s1.replace(name.lower(), " ")
        if re.search(r"\borchestra\b", s1_wo_name) and not re.search(r"\b(?:conductor|violinist|cellist|member)\b", s1_wo_name):
            return "orchestra", True
        if is_group_bg or has_members or (
            re.search(r"\b(?:is|are|was|were)\s+(?:a|an)\s+(?:[a-z0-9 -]{0,40}\s+)?(band|group|collective|outfit|supergroup|quartet|quintet|ensemble)\b", s1)
        ):
            if "collective" in s1:
                return "music collective", True
            return "band", True

    role_checks = [
        ("soprano", "operatic soprano"),
        ("tenor", "operatic tenor"),
        ("opera", "operatic vocalist"),
        ("rapper", "rapper"),
        ("hip hop", "hip-hop artist"),
        ("singer-songwriter", "singer-songwriter"),
        ("songwriter", "songwriter and vocalist"),
        ("composer", "composer"),
        ("conductor", "conductor"),
        ("pianist", "pianist"),
        ("violinist", "violinist"),
        ("guitarist", "guitarist"),
        ("drummer", "drummer"),
        ("saxophonist", "saxophonist"),
        ("cellist", "cellist"),
        ("producer", "producer"),
        ("dj", "DJ and producer"),
        ("vocalist", "vocalist"),
        ("singer", "vocalist"),
    ]
    combined = f"{occ} {s1}"
    for kw, label in role_checks:
        if re.search(r"\b" + re.escape(kw) + r"\b", combined):
            return label, False
    return "musician", False


def extract_years_info(fields: dict[str, str], extract: str) -> dict[str, Any]:
    raw_ya = clean_wiki_markup(fields.get("years_active") or "")
    years = re.findall(r"\b(1[89]\d{2}|20[0-2]\d)\b", raw_ya)
    start_year = int(years[0]) if years else None
    is_present = bool(re.search(r"\b(present|current|ongoing)\b", raw_ya, re.I)) or (
        raw_ya.endswith("–") or raw_ya.endswith("-")
    )
    end_year = int(years[-1]) if (len(years) >= 2 and not is_present) else None

    if not start_year and extract:
        m = re.search(r"\b(?:formed|founded|established|active since|debuted|began)\s+(?:in\s+)?(1[89]\d{2}|20[0-2]\d)\b", extract[:600], re.I)
        if m:
            start_year = int(m.group(1))

    death_raw = clean_wiki_markup(fields.get("death_date") or "")
    birth_raw = clean_wiki_markup(fields.get("birth_date") or "")
    birth_m = re.search(r"\b(1[89]\d{2}|20[0-2]\d)\b", birth_raw)
    death_m = re.search(r"\b(1[89]\d{2}|20[0-2]\d)\b", death_raw)
    return {
        "start_year": start_year,
        "end_year": end_year,
        "is_present": is_present,
        "birth_year": int(birth_m.group(1)) if birth_m else None,
        "death_year": int(death_m.group(1)) if death_m else None,
    }


def extract_notable_works(name: str, extract: str, wikitext: str) -> tuple[list[str], list[str]]:
    lead_wiki = wikitext[:6000] if wikitext else ""
    for _ in range(6):
        stripped = re.sub(r"^\s*\{\{(?!\s*infobox)[^{}]*\}\}\s*", "", lead_wiki, flags=re.I)
        if stripped == lead_wiki:
            break
        lead_wiki = stripped
    lead_wiki = lead_wiki.split("\n==")[0][:4000]
    # Citation templates contain "}}" so a naive infobox strip would cut the lead at the
    # first reference. Remove comments and references before anything else.
    lead_wiki = re.sub(r"<!--.*?-->", "", lead_wiki, flags=re.S)
    # Self-closing refs first: "<ref name=TV3/>" must not be treated as an opening tag,
    # otherwise the paired-ref regex swallows the prose up to the next </ref>.
    lead_wiki = re.sub(r"<ref\b[^>]*?/\s*>", "", lead_wiki, flags=re.I)
    lead_wiki = re.sub(r"<ref\b[^>]*>.*?</ref>", "", lead_wiki, flags=re.S | re.I)
    lead_wiki = re.sub(r"</?nowiki\s*/?>", "", lead_wiki, flags=re.I)
    if lead_wiki.lstrip().startswith("{{"):
        lead_body = re.sub(r"^\s*\{\{.*?\n\}\}\s*", "", lead_wiki, count=3, flags=re.S)
    else:
        lead_body = lead_wiki

    # Remove bold '''...''' first so birth names are never mistaken for italicized albums!
    lead_no_bold = re.sub(r"'''[^'\n]+'''", "", lead_body)
    name_tokens = {t.lower() for t in re.findall(r"[A-Za-z]+", name) if len(t) > 2}

    bad_italic_terms = {
        "new zealand", "billboard", "rolling stone", "the guardian", "nme", "pitchfork",
        "music", "australian idol", "new zealand idol", "idol", "x factor", "the voice",
        "shortland street", "flight of the conchords", "new zealand herald", "stuff",
        "time", "variety", "vogue", "gq", "metro", "listener",
    }

    albums: list[str] = []
    for m in re.finditer(r"(?<!')''([^'\n]{2,50})''(?!')", lead_no_bold):
        cand = clean_wiki_markup(m.group(1)).strip(" ,.;:()\"'")
        if not cand or len(cand.split()) > 6:
            continue
        # Bare years (e.g. "''It's My Sin'' 1992" leaves " 1992, " italicised) are not titles.
        if re.fullmatch(r"[\d\s,;&–—-]+(?:and)?[\d\s,;&–—-]*", cand):
            continue
        # Pronunciation notes: "''(pronounced min-wee, French for midnight)''"
        if re.match(r"^\(?\s*(?:pronounced|lit\.|literally)\b", cand, re.I) or "pronounced" in cand.lower():
            continue
        # Award names italicised in award lists.
        if re.search(r"\b(?:of the year|award|awards)\b", cand, re.I):
            continue
        # Publications, TV shows, films and websites are not recordings.
        # Offsets refer to lead_no_bold, so take context from the same string.
        before = lead_no_bold[max(0, m.start() - 60) : m.start()].lower()
        after = lead_no_bold[m.end() : m.end() + 40].lower()
        before = re.split(r"[.!?]\s", before)[-1]
        para_before = lead_no_bold[max(0, m.start() - 400) : m.start()].lower().rsplit("\n", 1)[-1]
        para_before = re.split(r"[.!?]\s", para_before)[-1]
        # "lost out to ''Ignite'' by Shihad" — another act's release.
        by_other = re.match(r"\W*by ([^,.;(]+)", lead_no_bold[m.end() : m.end() + 60])
        if by_other and name.lower() not in by_other.group(1).lower():
            continue
        # Film/TV lists and acting/voice credits anywhere earlier in the same paragraph.
        if re.search(r"\b(?:films?|movies|television|tv shows?|voice work|acted|voice(?:d|s)? (?:roles?|characters?)|directorial|directed|co-directed|mockumentary|judges?|mentor)\b", para_before):
            continue
        if re.search(
            r"magazine|publication|newspaper|website|\bshow\b|television|\btv\b|\bfilms?\b|movie|soundtrack|"
            r"slang term|called (?:him|her|them)|presenter|hosted|articles to|bacterium|"
            r"franchise|appeared on|appearances on|accounts of|poetry|novel|\bbooks?\b|autobiograph|"
            r"memoir|\bcalled\b|publication|competition|portrayal|performances? in|production of",
            before + " " + after[:25],
        ) or re.search(r"\b(?:films?|movies)\b[^.]*\bincluding\b", lead_no_bold[max(0, m.start() - 220) : m.start()].lower().rsplit(". ", 1)[-1]):
            continue
        low = cand.lower()
        if low in bad_italic_terms or any(b in low for b in ("idol", "herald", "times", "magazine", "award", ".nz", ".com", ".org", ".net", ".co.")):
            continue
        # Skip if it looks like a person's full birth name
        if name_tokens and any(t in low.split() for t in name_tokens) and len(cand.split()) >= 3:
            continue
        if cand not in albums:
            albums.append(cand)
        if len(albums) >= 2:
            break

    songs: list[str] = []
    lead_plain = (extract or "")[:1200]
    for m in re.finditer(r'"([^"\n]{2,42})"', lead_plain):
        cand = m.group(1).strip(" ,.;:")
        if not cand or len(cand.split()) > 6:
            continue
        # Must start with uppercase or digit (skips lowercase critic quotes like "most prolific writer...")
        if not (cand[0].isupper() or cand[0].isdigit()):
            continue
        # Check surrounding context to ensure it's a song/single/track, not a nickname/quote
        ctx = lead_plain[max(0, m.start() - 45) : min(len(lead_plain), m.end() + 45)].lower()
        if any(k in ctx for k in ("single", "song", "track", "hit", "chart", "number one", "no. 1", "top ten", "top 10", "release", "debut", "ep", "anthem")):
            if cand not in songs and cand not in albums and cand.lower() != name.lower():
                songs.append(cand)
        if len(songs) >= 2:
            break
    return albums, songs


def extract_milestones(extract: str, fields: dict[str, str]) -> dict[str, Any]:
    text = (extract or "")[:2000]
    low = text.lower()
    milestones: list[str] = []
    if "grammy" in low:
        milestones.append("Grammy recognition")
    if "brit award" in low:
        milestones.append("Brit Award honours")
    if "silver scroll" in low:
        milestones.append("APRA Silver Scroll recognition")
    if "hall of fame" in low:
        milestones.append("induction into the New Zealand Music Hall of Fame")
    if re.search(r"(new zealand music awards|aotearoa music awards|tūī|tui award|rianz)", low):
        milestones.append("Aotearoa Music Awards honours")
    if re.search(r"(number one|number-one|#1|no\.\s*1|topped the .*chart)", low):
        milestones.append("chart-topping releases")
    if re.search(r"\b(platinum|multi-platinum)\b", low):
        milestones.append("platinum-certified sales")

    labels_raw = clean_wiki_markup(fields.get("label") or fields.get("labels") or "")
    labels = [
        lab
        for lab in dedupe_labels([clean_label(p) for p in re.split(r"[,;]+", labels_raw)])
        # Drop the act's own company (e.g. "8 Foot sativa ltd") — not a meaningful imprint credit.
        if not re.search(r"\b(ltd|limited)\.?$", lab, re.I)
    ][:2]

    assoc_raw = clean_wiki_markup(fields.get("associated_acts") or fields.get("past_members") or "")
    assoc = [
        p.strip()
        for p in re.split(r"[,;]+", assoc_raw)
        if p.strip()
        and 2 <= len(p.strip()) <= 35
        and not re.search(r"\d{4}", p)
        and not re.search(r"[{}\[\]|=<>]", p)
    ][:2]

    return {"milestones": milestones, "labels": labels, "associated": assoc}


def clean_label(raw: str) -> str:
    """Strip year ranges such as '(2005–2007)' or '(1992 - present)' from a label name."""
    lab = re.sub(r"\s*\((?:(?:record|music)\s+)?labels?\)", "", raw, flags=re.I)
    lab = re.sub(r"\s*\([^)]*\d{4}[^)]*\)", "", lab).strip(" .,;")
    if re.search(r"[{}\[\]|=<>]", lab):
        return ""
    # Territory / distributor notes and catalogue numbers are not part of the label name.
    lab = re.sub(r"\s*\((?:AUS|NZ|USA|US|UK|LON|World|Australia|New Zealand|Ireland|Europe|Japan|CBS|WEA)(?:\s*/\s*(?:AUS|NZ|USA|US|UK))*\)", "", lab, flags=re.I)
    lab = re.sub(r"\s+\b[A-Z]{2,6}\s?\d{2,6}\b.*$", "", lab)
    lab = lab.strip(" .,;")
    if re.fullmatch(r"(?:independent|self-released|self released|indie|none|various)(?:\s+(?:record\s+)?labels?)?", lab, re.I):
        return ""
    return lab


def _label_key(lab: str) -> str:
    k = lab.casefold()
    k = re.sub(r"\b(records?|record co\.?|recordings|music group|music|entertainment|ltd\.?|limited)\b", " ", k)
    return " ".join(re.findall(r"[a-z0-9&']+", k))


def dedupe_labels(labels: list[str]) -> list[str]:
    """Drop duplicate labels that differ only by a suffix, e.g. 'Flying Nun Records' / 'Flying Nun'."""
    out: list[str] = []
    keys: list[str] = []
    for lab in labels:
        lab = lab.strip()
        if not lab or len(lab) < 2 or len(lab) > 35:
            continue
        key = _label_key(lab)
        if not key:
            continue
        dup = False
        for i, k in enumerate(keys):
            if key == k or key.startswith(k + " ") or k.startswith(key + " "):
                dup = True
                if len(lab) > len(out[i]):
                    out[i] = lab
                break
        if not dup:
            out.append(lab)
            keys.append(key)
    return out


def format_list_en(items: list[str]) -> str:
    if not items:
        return ""
    if len(items) == 1:
        return items[0]
    if len(items) == 2:
        return f"{items[0]} and {items[1]}"
    return ", ".join(items[:-1]) + f", and {items[-1]}"


def possessive(name: str) -> str:
    """NZ/British style possessive: Jones's, but names already ending in 's stay as-is (Da's')."""
    if name.endswith("'s") or name.endswith("\u2019s"):
        return name + "'"
    return name + "'s"


GENRE_PROPER_NOUNS = [
    (r"\bdunedin\b", "Dunedin"),
    (r"\bnew zealand\b", "New Zealand"),
    (r"\bnz\b", "NZ"),
    (r"\baotearoa\b", "Aotearoa"),
    (r"\bm[aā]ori\b", None),
    (r"\buk\b", "UK"),
    (r"\bus\b", "US"),
    (r"\bchristian\b", "Christian"),
    (r"\bcwm\b", "CWM"),
    (r"\bccm\b", "CCM"),
    (r"\bpolynesian\b", "Polynesian"),
    (r"\bpacific\b", "Pacific"),
    (r"\bbritish\b", "British"),
    (r"\bamerican\b", "American"),
    (r"\baustralian\b", "Australian"),
    (r"\bhawaiian\b", "Hawaiian"),
    (r"\bjamaican\b", "Jamaican"),
    (r"\bceltic\b", "Celtic"),
    (r"\bafrobeat\b", "afrobeat"),
]


def prose_genre(g: str) -> str:
    """Format a genre naturally inside a sentence (keeping R&B/EDM uppercase)."""
    if g in ("R&B", "EDM", "DIY", "IDM"):
        return g
    if "R&B" in g:
        out = g.replace("Contemporary R&B", "contemporary R&B")
    else:
        out = g.lower()
    for pat, repl in GENRE_PROPER_NOUNS:
        if repl is None:
            out = re.sub(pat, lambda m: m.group(0)[0].upper() + m.group(0)[1:], out, flags=re.I)
        else:
            out = re.sub(pat, repl, out, flags=re.I)
    # Descriptive non-genre labels read better reworded.
    out = {"experimentalist": "experimental music", "musical and theatre company": "musical theatre"}.get(out, out)
    return out


def indefinite_article(phrase: str) -> str:
    low = phrase.lower()
    if low.startswith(("r&b", "edm", "alt-", "indie", "opera", "ambient", "electro", "acoustic", "art ", "avant", "easy ", "experimental")):
        return "an"
    return "an" if low[0] in "aeiou" else "a"


def synthesize_bio_short(
    name: str,
    slug: str,
    tier: str,
    genre: str | None,
    city: str | None,
    region: str | None,
    fields: dict[str, str],
    extract: str,
    wikitext: str,
) -> str:
    role, is_group = infer_act_role(name, fields, extract)
    years = extract_years_info(fields, extract)
    albums, songs = extract_notable_works(name, extract, wikitext)
    meta = extract_milestones(extract, fields)
    variant = int(hashlib.md5(slug.encode("utf-8")).hexdigest()[:8], 16)

    if city and region and city != region:
        place_full = f"{city}, {region}"
    elif city:
        place_full = city
    elif region:
        place_full = region
    else:
        place_full = "Aotearoa New Zealand"

    genre_list = [g.strip() for g in (genre or "").split(",") if g.strip()]
    primary_genre = prose_genre(genre_list[0]) if genre_list else None
    # Ensure second genre isn't redundant with first (e.g. contemporary R&B + R&B)
    distinct_genres = []
    for g in genre_list:
        pg = prose_genre(g)
        if not any(pg in ex or ex in pg for ex in distinct_genres):
            distinct_genres.append(pg)
    genre_pair = format_list_en(distinct_genres[:2]) if distinct_genres else None

    start_y = years["start_year"]
    end_y = years["end_year"]
    decade = f"the {(start_y // 10) * 10}s" if start_y else None
    is_historical = bool(years["death_year"] or (end_y and end_y < 2022))

    # Sentence 1: Original magazine-style opener (avoids Wikipedia's "<Name> is a <genre> band from <City>")
    role_art = indefinite_article(role)
    if primary_genre and start_y:
        t_s1 = [
            f"Emerging out of {place_full} in {decade}, {name} built a signature sound in {primary_genre} as {role_art} {role}.",
            f"Rooted in {place_full}, {name} stepped onto the {primary_genre} stage in {start_y} as {role_art} {role}.",
            f"Hailing from {place_full}, {(primary_genre + ' ' + role) if primary_genre != role else role} {name} first began releasing music in {start_y}.",
        ]
        s1 = t_s1[variant % len(t_s1)]
    elif primary_genre:
        art = indefinite_article(primary_genre)
        t_s1 = [
            f"Representing {place_full}, {name} brings {art} {primary_genre} voice to Aotearoa music as {role_art} {role}.",
            f"Out of {place_full}, {(primary_genre + ' ' + role) if primary_genre != role else role} {name} has shaped a distinct corner of the local scene.",
            f"Associated with {place_full}, {name} works in the {primary_genre} tradition as {role_art} {role}.",
        ]
        s1 = t_s1[variant % len(t_s1)]
    elif start_y:
        s1 = f"Tracing roots to {place_full}, {role} {name} first came to notice in {start_y}."
    else:
        s1 = f"Representing {place_full}, {name} contributes to Aotearoa New Zealand's music landscape as {role_art} {role}."

    if tier == "lesser_known":
        return s1

    sentences = [s1]

    # Sentence 2: Catalogue / sound / imprint
    if len(distinct_genres) >= 2 and songs:
        s2 = f'Weaving together {genre_pair}, {name} drew wide attention with tracks such as "{songs[0]}".'
    elif len(distinct_genres) >= 2 and albums:
        s2 = f"Moving across {genre_pair}, {name} anchored their catalogue with releases including {albums[0]}."
    elif songs and albums:
        s2 = f'Standout entries in the catalogue include the album {albums[0]} and the track "{songs[0]}".'
    elif songs:
        s2 = f'Listeners know {name} for standout singles such as "{songs[0]}".'
    elif albums:
        s2 = f"Key recordings in {possessive(name)} discography include {format_list_en(albums[:2])}."
    elif meta["labels"]:
        s2 = f"Recording alongside imprints such as {format_list_en(meta['labels'])}, {name} carved out a lasting local following."
    elif genre_pair and len(distinct_genres) >= 2:
        s2 = f"Working between {genre_pair}, {name} earned a dedicated audience across Aotearoa."
    elif genre_pair:
        s2 = f"Working in {genre_pair}, {name} earned a dedicated audience across Aotearoa."
    elif start_y and end_y:
        s2 = f"Active between {start_y} and {end_y}, {name} left a memorable imprint on the local scene."
    else:
        s2 = ""

    if s2:
        sentences.append(s2)

    if tier == "moderate":
        return " ".join(sentences)

    # Sentence 3: Milestones / reach (well_known, iconic)
    ms = meta["milestones"]
    if ms:
        ms_phrase = format_list_en(ms[:2])
        s3_templates = [
            f"Career milestones along the way include {ms_phrase}.",
            f"Critical and commercial highlights encompass {ms_phrase}.",
        ]
        sentences.append(s3_templates[variant % len(s3_templates)])
    elif meta["labels"] and "imprints" not in " ".join(sentences):
        sentences.append(f"Releases through {format_list_en(meta['labels'])} helped carry {possessive(name)} work to wider audiences.")
    elif meta["associated"]:
        sentences.append(f"The story intersects with wider Aotearoa music circles including {format_list_en(meta['associated'])}.")

    if tier == "well_known":
        return " ".join(sentences[:3])

    # Sentence 4: Legacy (iconic only)
    if len(sentences) < 4:
        if len(ms) >= 3:
            sentences.append(
                f"Backed by further acclaim including {ms[2]}, {name} stands among Aotearoa New Zealand's most internationally recognised musical exports."
            )
        else:
            sentences.append(
                f"Celebrated both locally and overseas, {name} remains a defining name in modern New Zealand music."
            )

    return " ".join(sentences[:4])


def ngram_overlap_check(bio: str, wiki_lead: str, n: int = 6) -> dict[str, Any]:
    def tokens(s: str) -> list[str]:
        return re.findall(r"[a-z0-9]+", s.lower())

    b_toks = tokens(bio)
    w_toks = tokens(wiki_lead)
    if len(b_toks) < n or len(w_toks) < n:
        return {"shared_ngrams": 0, "overlap_ratio": 0.0, "samples": []}
    b_grams = {" ".join(b_toks[i : i + n]) for i in range(len(b_toks) - n + 1)}
    w_grams = {" ".join(w_toks[i : i + n]) for i in range(len(w_toks) - n + 1)}
    shared = sorted(b_grams & w_grams)
    return {
        "shared_ngrams": len(shared),
        "overlap_ratio": round(len(shared) / max(len(b_grams), 1), 4),
        "samples": shared[:3],
    }


# ---------------------------------------------------------------------------
# Strict Public Domain Wikimedia Commons Image Finder
# ---------------------------------------------------------------------------
BAD_FILENAME_RE = re.compile(
    r"(logo|wordmark|signature|autograph|flag[_ ]of|coat[_ ]of[_ ]arms|icon|map|seal|crest|emblem|monogram|cover|sleeve|vinyl|disc|cd_|sheet[_ ]music|silhouette|placeholder|no[_ ]image|commons-logo|tapestry|nursery|motorcade|motocade|beach[_ ]access|peasant|long[_ ]snapper)",
    re.I,
)
ALLOWED_MIMES = {"image/jpeg", "image/png", "image/webp", "image/tiff"}
NON_MUSICIAN_RE = re.compile(
    r"\b(explorer|arctic|playwright|dramatist|talk show|television host|american comedian|football|gridiron|painting|oil on canvas|tapestry|nursery rhyme|president bush|beach access|military exercise|nicki minaj|belgian actress|mickey mouse|cartoon|disney|animated short|ach der lieber)\b",
    re.I,
)
MUSIC_OR_NZ_RE = re.compile(
    r"\b(new zealand|aotearoa|vnzma|onzm|mnzm|cnzm|dame|musician|singer|vocalist|band|concert|guitar|piano|soprano|tenor|opera|composer|album|music|stage|perform|gig|festival|auckland|wellington|dunedin|christchurch|slnsw)\b",
    re.I,
)


def clean_media_url(url: str | None) -> str | None:
    if not url:
        return None
    return url.split("?")[0]


def classify_license(extmeta: dict[str, Any], filename: str) -> tuple[str, str]:
    short = (extmeta.get("LicenseShortName") or {}).get("value", "") or ""
    lic = (extmeta.get("License") or {}).get("value", "") or ""
    usage = (extmeta.get("UsageTerms") or {}).get("value", "") or ""
    combined = f"{short} {lic} {usage}".strip()
    low = combined.lower()

    if any(tok in low for tok in ("pd-textlogo", "pd-shape", "pd-ineligible", "pd-simple", "trademarked")):
        return "non_free", short or lic or "PD-textlogo (rejected)"

    is_pd = (
        re.search(r"\bpublic\s+domain\b", low) is not None
        or re.search(r"(^|[\s,(])pd(?:-[a-z0-9-]+)?($|[\s,)])", low) is not None
        or re.search(r"\bcc0\b|\bcc-zero\b|creative commons zero", low) is not None
    )
    has_cc_by = re.search(r"\bcc[- ]?by\b|\bgfdl\b|attribution", low) is not None
    has_nonfree = re.search(r"fair use|non-free|all rights reserved", low) is not None

    if is_pd and not has_cc_by and not has_nonfree:
        return "pd", short or lic or "Public domain"
    if has_cc_by and not has_nonfree:
        return "cc_non_pd", short or lic or "CC BY / CC BY-SA"
    return "non_free", short or lic or "Unknown / Non-free"



# ---------------------------------------------------------------------------
# Loosened licensing (user decision): Wikimedia Commons PD/CC0 + CC BY / CC BY-SA.
# Fair-use / non-free local enwiki files, GFDL-only, and NC/ND licences stay excluded.
# ---------------------------------------------------------------------------
CC_IMAGEINFO_SNAPSHOT = pathlib.Path("/tmp/amm_cc_imageinfo_snapshot.json")
CC_LICENSE_RE = re.compile(r"^cc[- ]by(?:[- ]sa)?(?:[- ]\d(?:\.\d)?)?(?:[- ][a-z]{2,3})?$", re.I)

# Candidates whose Commons description clearly shows a different subject (reviewed by eye).
CC_SUBJECT_MISMATCH: dict[str, str] = {
    "hello-sailor": "Commons file shows a village scarecrow ('Hello sailor!'), not the band",
    "jennie": "Commons file shows BLACKPINK's Jennie Kim (South Korea), not the NZ act",
    "rose": "Commons file shows BLACKPINK's Rose at a Seoul event, not the NZ act",
    "gst": "Commons file is a photo of Opshop, not GST",
    "p-money": "Commons file shows Scribe, not P-Money",
    "the-rumour": "Commons file shows The Surfires (c.1965), not The Rumour",
}
# Included, but the subject link is indirect or unconfirmed; flagged for user review.
CC_SUBJECT_REVIEW: dict[str, str] = {
    "betchadupa": "Photo shows Liam Finn (Betchadupa member)",
    "avalanche-city": "Photo shows Dave Baxter from Avalanche City on a TV interview set",
    "neil-finn": "Commons description mentions Fleetwood Mac at Werchter; confirm Neil Finn is pictured",
    "like-a-storm": "Photo caption only says 'Chris playing the didgeridoo live'",
    "dr-kevorkian-and-the-suicide-machine": "Photo shows Jordan Reyne (the act behind this project)",
    "gst-placeholder": "",
}
CC_SUBJECT_REVIEW.pop("gst-placeholder")


def _meta_text(extmeta: dict[str, Any], key: str) -> str:
    raw = (extmeta.get(key) or {}).get("value", "") or ""
    return " ".join(html.unescape(re.sub(r"<[^>]+>", " ", raw)).split())


def is_cc_by_or_sa(extmeta: dict[str, Any]) -> tuple[bool, str]:
    """True only for plain CC BY / CC BY-SA (any version/port). Rejects NC, ND, GFDL, attribution-only."""
    short = _meta_text(extmeta, "LicenseShortName")
    lic = _meta_text(extmeta, "License")
    low = f"{short} {lic}".lower()
    if re.search(r"\bnc\b|\bnd\b|noncommercial|noderiv|gfdl", low):
        return False, short or lic
    ok = bool(CC_LICENSE_RE.match(short.strip())) or bool(re.match(r"^cc-by(-sa)?(-\d(\.\d)?)?(-[a-z]{2,3})?$", lic.strip(), re.I))
    return ok, short or lic or "Unknown"


def commons_page_url(file_title: str | None, description_url: str | None) -> str | None:
    """Usable Wikimedia Commons file page URL (credit link target)."""
    if description_url and description_url.startswith("https://commons.wikimedia.org/wiki/File:"):
        return description_url.split("?")[0]
    if file_title and file_title.startswith("File:"):
        return "https://commons.wikimedia.org/wiki/" + urllib.parse.quote(file_title.replace(" ", "_"), safe=":/()!,'_-")
    return None


def fetch_commons_cc_imageinfo(file_titles: list[str], cache: dict[str, Any]) -> dict[str, dict[str, Any]]:
    if "cc_imageinfo" in cache:
        return cache["cc_imageinfo"]
    if CC_IMAGEINFO_SNAPSHOT.exists():
        cache["cc_imageinfo"] = json.loads(CC_IMAGEINFO_SNAPSHOT.read_text(encoding="utf-8"))
        return cache["cc_imageinfo"]
    cache["cc_imageinfo"] = fetch_imageinfo_batch(COMMONS_API, file_titles)
    return cache["cc_imageinfo"]


def apply_cc_inclusion(image_results: dict[str, dict[str, Any]], cache: dict[str, Any]) -> dict[str, dict[str, Any]]:
    """Promote previously 'cc_only_excluded' slots to 'cc_included' when licence is CC BY / CC BY-SA.

    PD/CC0 ('pd_found') results are returned unchanged.
    """
    cc_slugs = [s for s, r in image_results.items() if r.get("status") in ("cc_only_excluded", "cc_included", "cc_excluded")]
    info = fetch_commons_cc_imageinfo([image_results[s]["file"] for s in cc_slugs], cache)
    out = dict(image_results)
    for slug in cc_slugs:
        prev = image_results[slug]
        base = {k: v for k, v in prev.items() if k not in ("status",)}
        ii = info.get(prev.get("file")) or {}
        ext = ii.get("extmetadata") or {}
        ok, label = is_cc_by_or_sa(ext) if ext else (False, prev.get("license", ""))
        url = clean_media_url(ii.get("url"))
        on_commons = bool(url and url.startswith("https://upload.wikimedia.org/wikipedia/commons/"))
        src = commons_page_url(ii.get("title") or prev.get("file"), ii.get("descriptionurl") or prev.get("description_url"))
        restrictions = _meta_text(ext, "Restrictions")
        record = {
            **base,
            "file": ii.get("title") or prev.get("file"),
            "url": url,
            "description_url": src,
            "license": label,
            "artist": _meta_text(ext, "Artist") or None,
            "width": ii.get("width"),
            "height": ii.get("height"),
            "commons_description": _meta_text(ext, "ImageDescription")[:200] or None,
            "restrictions": restrictions or None,
            "source_url_usable": bool(src),
        }
        if slug in CC_SUBJECT_MISMATCH:
            out[slug] = {**record, "status": "cc_excluded", "exclude_reason": "subject_mismatch", "note": CC_SUBJECT_MISMATCH[slug]}
        elif not ok:
            out[slug] = {**record, "status": "cc_excluded", "exclude_reason": "not_cc_by_or_by_sa", "note": f"Licence '{label}' is not CC BY / CC BY-SA"}
        elif not on_commons:
            out[slug] = {**record, "status": "cc_excluded", "exclude_reason": "not_on_commons", "note": "File is not hosted on Wikimedia Commons"}
        else:
            flags = []
            if not src:
                flags.append("missing_source_url")
            if slug in CC_SUBJECT_REVIEW:
                flags.append("subject_review")
            if "personality" in restrictions.lower():
                flags.append("personality_rights_note")
            out[slug] = {**record, "status": "cc_included", "flags": flags,
                         "note": CC_SUBJECT_REVIEW.get(slug)}
    return out


def fetch_imageinfo_batch(api_url: str, file_titles: list[str]) -> dict[str, dict[str, Any]]:
    out: dict[str, dict[str, Any]] = {}
    unique = list(dict.fromkeys(file_titles))
    for i in range(0, len(unique), 40):
        batch = unique[i : i + 40]
        data = api_get(
            api_url,
            {
                "action": "query",
                "titles": "|".join(batch),
                "prop": "imageinfo",
                "iiprop": "url|extmetadata|mime|size",
            },
        )
        query = data.get("query", {})
        norm = {n["from"]: n["to"] for n in query.get("normalized", [])}
        pages = {p["title"]: p for p in query.get("pages", [])}
        for orig in batch:
            t = norm.get(orig, orig)
            p = pages.get(t, {})
            if p.get("missing") and not p.get("imageinfo"):
                continue
            ii_list = p.get("imageinfo") or []
            if ii_list:
                out[orig] = {
                    "title": p.get("title", t),
                    "imagerepository": p.get("imagerepository", ""),
                    **ii_list[0],
                }
        time.sleep(0.15)
    return out


def search_commons_pd_candidates(name: str) -> list[str]:
    # Require multi-word artist name for Commons search to avoid generic-word false positives
    if len(name.split()) < 2:
        return []
    q = f'"{name}"'
    try:
        data = api_get(
            COMMONS_API,
            {
                "action": "query",
                "list": "search",
                "srnamespace": "6",
                "srsearch": q,
                "srlimit": "5",
            },
        )
    except Exception:
        return []
    hits = data.get("query", {}).get("search", [])
    candidates: list[str] = []
    name_norm = re.sub(r"[^a-z0-9]+", " ", name.lower()).strip()
    for h in hits:
        title = h.get("title", "")
        if not title.startswith("File:"):
            continue
        fname = title[5:]
        if BAD_FILENAME_RE.search(fname):
            continue
        if not re.search(r"\.(jpe?g|png|webp|tif?f)$", fname, re.I):
            continue
        fname_norm = re.sub(r"[^a-z0-9]+", " ", fname.lower()).strip()
        # Require full artist name phrase in filename
        if name_norm in fname_norm:
            candidates.append(title)
    return candidates


def resolve_images(
    acts: list[dict[str, Any]],
    wiki_data: dict[str, dict[str, Any]],
    cache: dict[str, Any],
    refresh: bool = False,
) -> dict[str, dict[str, Any]]:
    if "image_results_v2" in cache and not refresh:
        return cache["image_results_v2"]

    act_primary_files: dict[str, list[str]] = {}
    all_enwiki_files: list[str] = []
    for act in acts:
        slug = act["slug"]
        wd = wiki_data.get(act["wiki_title"] or "", {})
        if is_bad_wiki_target(act["name"], wd):
            act_primary_files[slug] = []
            continue
        files: list[str] = []
        if wd.get("pageimage"):
            files.append("File:" + wd["pageimage"].replace("_", " "))
        _, fields = extract_infobox(wd.get("wikitext", ""))
        ib_img = fields.get("image") or fields.get("img") or ""
        ib_img = re.sub(r"<!--.*?-->", "", ib_img, flags=re.S).strip()
        ib_img = re.sub(r"^\[\[(?:File|Image):", "", ib_img, flags=re.I).split("|")[0].strip(" []")
        if ib_img and re.search(r"\.(jpe?g|png|webp|tif?f|svg|gif)$", ib_img, re.I):
            f_title = "File:" + ib_img.replace("_", " ")
            if f_title not in files:
                files.append(f_title)
        act_primary_files[slug] = files
        all_enwiki_files.extend(files)

    print(f"[images] Inspecting {len(set(all_enwiki_files))} Wikipedia primary image files...", flush=True)
    enwiki_ii = fetch_imageinfo_batch(ENWIKI_API, all_enwiki_files)

    prelim_pd: set[str] = set()
    for act in acts:
        slug = act["slug"]
        for ft in act_primary_files.get(slug, []):
            ii = enwiki_ii.get(ft)
            if not ii or ii.get("imagerepository") != "shared":
                continue
            if ii.get("mime") not in ALLOWED_MIMES or BAD_FILENAME_RE.search(ft):
                continue
            if (ii.get("width") or 0) < 200 or (ii.get("height") or 0) < 200:
                continue
            bucket, _ = classify_license(ii.get("extmetadata") or {}, ft)
            if bucket == "pd":
                prelim_pd.add(slug)
                break

    need_search = [a for a in acts if a["slug"] not in prelim_pd and len(a["name"].split()) >= 2]
    print(f"[images] Primary PD matches: {len(prelim_pd)}. Searching Commons for {len(need_search)} multi-word acts...", flush=True)
    commons_search_map: dict[str, list[str]] = {}
    extra_commons_files: list[str] = []
    for idx, act in enumerate(need_search):
        cands = search_commons_pd_candidates(act["name"])
        if cands:
            commons_search_map[act["slug"]] = cands
            extra_commons_files.extend(cands)
        if (idx + 1) % 100 == 0:
            print(f"[images]   Commons search progress: {idx + 1}/{len(need_search)}", flush=True)
        time.sleep(0.05)

    print(f"[images] Fetching imageinfo for {len(set(extra_commons_files))} Commons candidates...", flush=True)
    commons_ii = fetch_imageinfo_batch(COMMONS_API, extra_commons_files)

    image_results: dict[str, dict[str, Any]] = {}
    for act in acts:
        slug = act["slug"]
        found_pd = None
        found_cc = None
        found_fair_use = None

        for ft in act_primary_files.get(slug, []):
            ii = enwiki_ii.get(ft)
            if not ii:
                continue
            repo = ii.get("imagerepository", "")
            mime = ii.get("mime", "")
            w, h = ii.get("width") or 0, ii.get("height") or 0
            ext = ii.get("extmetadata") or {}
            bucket, lic_label = classify_license(ext, ft)

            if repo == "local":
                if not found_fair_use:
                    found_fair_use = {"file": ft, "license": lic_label, "reason": "local enwiki non-free/fair-use"}
                continue

            if mime not in ALLOWED_MIMES or BAD_FILENAME_RE.search(ft) or w < 200 or h < 200:
                continue

            if bucket == "pd":
                found_pd = {
                    "file": ii.get("title", ft),
                    "url": clean_media_url(ii.get("url")),
                    "description_url": ii.get("descriptionurl"),
                    "license": lic_label,
                    "width": w,
                    "height": h,
                    "source": "wikipedia_infobox_commons",
                }
                break
            elif bucket == "cc_non_pd" and not found_cc:
                found_cc = {
                    "file": ii.get("title", ft),
                    "description_url": ii.get("descriptionurl"),
                    "license": lic_label,
                }
            elif bucket == "non_free" and not found_fair_use:
                found_fair_use = {"file": ft, "license": lic_label, "reason": "non-free license"}

        if not found_pd:
            for ft in commons_search_map.get(slug, []):
                ii = commons_ii.get(ft)
                if not ii:
                    continue
                mime = ii.get("mime", "")
                w, h = ii.get("width") or 0, ii.get("height") or 0
                if mime not in ALLOWED_MIMES or BAD_FILENAME_RE.search(ft) or w < 200 or h < 200:
                    continue
                ext = ii.get("extmetadata") or {}
                meta_text = (
                    ft
                    + " "
                    + (ext.get("ImageDescription") or {}).get("value", "")
                    + " "
                    + (ext.get("Categories") or {}).get("value", "")
                )
                if NON_MUSICIAN_RE.search(meta_text):
                    continue
                if not MUSIC_OR_NZ_RE.search(meta_text):
                    continue
                bucket, lic_label = classify_license(ext, ft)
                if bucket == "pd":
                    found_pd = {
                        "file": ii.get("title", ft),
                        "url": clean_media_url(ii.get("url")),
                        "description_url": ii.get("descriptionurl"),
                        "license": lic_label,
                        "width": w,
                        "height": h,
                        "source": "commons_search",
                    }
                    break
                elif bucket == "cc_non_pd" and not found_cc:
                    found_cc = {
                        "file": ii.get("title", ft),
                        "description_url": ii.get("descriptionurl"),
                        "license": lic_label,
                    }

        if found_pd:
            image_results[slug] = {"status": "pd_found", **found_pd}
        elif found_cc:
            image_results[slug] = {"status": "cc_only_excluded", **found_cc}
        elif found_fair_use:
            image_results[slug] = {"status": "fair_use_only", **found_fair_use}
        else:
            image_results[slug] = {"status": "missing"}

    cache["image_results_v2"] = image_results
    return image_results


# ---------------------------------------------------------------------------
# SQL & Report Writers
# ---------------------------------------------------------------------------
def sql_str(val: str | None) -> str:
    if val is None:
        return "NULL"
    return "'" + val.replace("'", "''") + "'"


def write_sql_updates(enriched: list[dict[str, Any]]) -> None:
    enriched = [r for r in enriched if r["slug"] not in EXCLUDED_SLUGS]
    lines = [
        "-- Aotearoa Music Makers / Musicians NZ — Wikipedia enrichment updates",
        f"-- Generated by scripts/enrich_from_wikipedia.py for {len(enriched)} seeded acts.",
        "-- Safe & idempotent: updates only genre, city, region, bio_short on existing slugs.",
        "-- Review reports/enrichment_review.md before applying to production.",
        "",
        "BEGIN;",
        "",
    ]
    for r in enriched:
        if not any([r["genre"], r["city"], r["region"], r["bio_short"]]):
            continue
        lines.append(
            f"UPDATE public.musicians\n"
            f"SET genre = COALESCE(genre, {sql_str(r['genre'])}),\n"
            f"    city = COALESCE(city, {sql_str(r['city'])}),\n"
            f"    region = COALESCE(region, {sql_str(r['region'])}),\n"
            f"    bio_short = COALESCE(bio_short, {sql_str(r['bio_short'])})\n"
            f"WHERE slug = {sql_str(r['slug'])};"
        )
    lines.extend(["", "COMMIT;", ""])
    OUT_SQL.write_text("\n".join(lines), encoding="utf-8")


def write_image_migration(enriched: list[dict[str, Any]]) -> None:
    enriched = [r for r in enriched if r["slug"] not in EXCLUDED_SLUGS]
    pd_rows = [r for r in enriched if r["image"]["status"] == "pd_found"]
    cc_rows = [r for r in enriched if r["image"]["status"] == "cc_included"]
    lines = [
        "-- Optional migration: add image columns to public.musicians and populate portrait images",
        "-- Licence policy (user decision): Wikimedia Commons Public Domain / CC0,",
        "-- plus Wikimedia Commons CC BY / CC BY-SA (attribution required).",
        "-- Fair-use and non-free local enwiki images are never included.",
        f"-- Populates {len(pd_rows)} PD/CC0 + {len(cc_rows)} CC BY/CC BY-SA image slots; all other slots remain NULL.",
        "-- CC BY / CC BY-SA rows must be displayed with the attribution credit (see src/components/magazine-portrait.tsx).",
        "",
        "BEGIN;",
        "",
        "ALTER TABLE public.musicians",
        "  ADD COLUMN IF NOT EXISTS image_url text,",
        "  ADD COLUMN IF NOT EXISTS image_license text,",
        "  ADD COLUMN IF NOT EXISTS image_source_url text;",
        "",
        f"-- Public Domain / CC0 ({len(pd_rows)})",
    ]
    def block(r: dict[str, Any]) -> str:
        img = r["image"]
        return (
            f"UPDATE public.musicians\n"
            f"SET image_url = {sql_str(img['url'])},\n"
            f"    image_license = {sql_str(img['license'])},\n"
            f"    image_source_url = {sql_str(img.get('description_url'))}\n"
            f"WHERE slug = {sql_str(r['slug'])};"
        )
    for r in pd_rows:
        lines.append(block(r))
    lines.extend(["", f"-- CC BY / CC BY-SA ({len(cc_rows)}) — attribution required"])
    for r in cc_rows:
        img = r["image"]
        if img.get("artist"):
            lines.append(f"-- {r['name']}: photo by {img['artist']}")
        lines.append(block(r))
    lines.extend(["", "COMMIT;", ""])
    OUT_IMG_MIGRATION.write_text("\n".join(lines), encoding="utf-8")


def write_reports(enriched: list[dict[str, Any]]) -> None:
    REPORTS_DIR.mkdir(parents=True, exist_ok=True)
    bt = chr(96)
    total = len(enriched)
    stats = {
        "total_acts": total,
        "with_wikipedia_url": sum(1 for r in enriched if r["wikipedia_url"]),
        "missing_or_wrong_wikipedia_page": sum(1 for r in enriched if r["wiki_missing"]),
        "redirected_wikipedia_page": sum(1 for r in enriched if r["wiki_redirected_to"]),
        "genre_filled": sum(1 for r in enriched if r["genre"]),
        "city_filled": sum(1 for r in enriched if r["city"]),
        "region_filled": sum(1 for r in enriched if r["region"]),
        "bio_short_filled": sum(1 for r in enriched if r["bio_short"]),
        "genre_confidence": dict(Counter(r["genre_confidence"] for r in enriched)),
        "origin_confidence": dict(Counter(r["origin_confidence"] for r in enriched)),
        "fame_tiers": dict(Counter(r["fame_tier"] for r in enriched)),
        "image_status": dict(Counter(r["image"]["status"] for r in enriched)),
        "image_license_breakdown": {
            "pd_or_cc0": sum(1 for r in enriched if r["image"]["status"] == "pd_found"),
            "cc_by_or_cc_by_sa_included": sum(1 for r in enriched if r["image"]["status"] == "cc_included"),
            "cc_candidate_excluded": sum(1 for r in enriched if r["image"]["status"] == "cc_excluded"),
            "fair_use_or_non_free_excluded": sum(1 for r in enriched if r["image"]["status"] == "fair_use_only"),
            "no_image": sum(1 for r in enriched if r["image"]["status"] == "missing"),
            "total_with_image": sum(1 for r in enriched if r["image"]["status"] in ("pd_found", "cc_included")),
            "cc_included_by_license": dict(Counter(r["image"]["license"] for r in enriched if r["image"]["status"] == "cc_included")),
            "cc_included_missing_source_url": sum(
                1 for r in enriched if r["image"]["status"] == "cc_included" and not r["image"].get("source_url_usable")
            ),
        },
        "bio_word_counts_by_tier": {},
        "ngram_overlap": {
            "n": 6,
            "zero_overlap_count": sum(1 for r in enriched if r["bio_short"] and r["ngram_check"]["shared_ngrams"] == 0),
            "max_shared_6grams": max((r["ngram_check"]["shared_ngrams"] for r in enriched), default=0),
            "avg_overlap_ratio": round(
                sum(r["ngram_check"]["overlap_ratio"] for r in enriched if r["bio_short"])
                / max(sum(1 for r in enriched if r["bio_short"]), 1),
                4,
            ),
        },
    }
    for tier in ("iconic", "well_known", "moderate", "lesser_known"):
        wcs = [len(r["bio_short"].split()) for r in enriched if r["fame_tier"] == tier and r["bio_short"]]
        if wcs:
            stats["bio_word_counts_by_tier"][tier] = {
                "count": len(wcs),
                "min": min(wcs),
                "avg": round(sum(wcs) / len(wcs), 1),
                "max": max(wcs),
            }

    report_payload = {"summary": stats, "acts": enriched}
    OUT_REPORT_JSON.write_text(json.dumps(report_payload, indent=2, ensure_ascii=False), encoding="utf-8")

    def pct(n: int) -> str:
        return f"{n}/{total} ({(100 * n / total):.1f}%)"

    md: list[str] = [
        "# Aotearoa Music Makers — Wikipedia Enrichment Review",
        "",
        "## Summary Statistics",
        f"- **Total seeded acts**: {total}",
        f"- **Valid Wikipedia music articles resolved**: {pct(total - stats['missing_or_wrong_wikipedia_page'])} ({stats['missing_or_wrong_wikipedia_page']} missing/disambig/non-music, {stats['redirected_wikipedia_page']} redirected)",
        f"- **Genre populated**: {pct(stats['genre_filled'])} — confidence: {stats['genre_confidence']}",
        f"- **City populated**: {pct(stats['city_filled'])}",
        f"- **Region populated**: {pct(stats['region_filled'])} — origin confidence: {stats['origin_confidence']}",
        f"- **Original {bt}bio_short{bt} generated**: {pct(stats['bio_short_filled'])}",
        f"- **Originality check (6-gram overlap vs. Wikipedia lead)**: {stats['ngram_overlap']['zero_overlap_count']}/{stats['bio_short_filled']} bios have zero 6-gram overlap (max shared 6-grams: {stats['ngram_overlap']['max_shared_6grams']}, avg ratio: {stats['ngram_overlap']['avg_overlap_ratio']})",
        "",
        "### Bio Length Scaling by Fame Tier",
    ]
    for tier, info in stats["bio_word_counts_by_tier"].items():
        md.append(f"- **{tier}**: {info['count']} acts — min {info['min']}w, avg {info['avg']}w, max {info['max']}w")

    lb = stats["image_license_breakdown"]
    md.extend([
        "",
        "### Wikimedia Commons Imagery (PD / CC0 + CC BY / CC BY-SA)",
        "Licence policy: Wikimedia Commons Public Domain / CC0 and CC BY / CC BY-SA are used. Fair-use and non-free local enwiki images stay excluded.",
        f"- **PD / CC0 (unchanged)**: {pct(lb['pd_or_cc0'])}",
        f"- **CC BY / CC BY-SA included (attribution required)**: {pct(lb['cc_by_or_cc_by_sa_included'])}",
        f"- **Total acts with an image**: {pct(lb['total_with_image'])}",
        f"- **CC candidates excluded (wrong subject or non-CC-BY licence)**: {pct(lb['cc_candidate_excluded'])}",
        f"- **Fair-use / local enwiki non-free only (excluded)**: {pct(lb['fair_use_or_non_free_excluded'])}",
        f"- **No image found**: {pct(lb['no_image'])}",
        f"- **CC BY / CC BY-SA included but lacking a usable source URL**: {lb['cc_included_missing_source_url']}",
        f"- **CC licence breakdown**: {lb['cc_included_by_license']}",
        "",
        "## Genuine Public Domain / CC0 Images (unchanged)",
    ])
    pd_acts = [r for r in enriched if r["image"]["status"] == "pd_found"]
    for r in pd_acts:
        img = r["image"]
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {bt}{img['license']}{bt} — {img['url']} (source: {img.get('description_url', '')})")

    cc_acts = [r for r in enriched if r["image"]["status"] == "cc_included"]
    md.extend(["", f"## CC BY / CC BY-SA Images Included ({len(cc_acts)})", "", "### Sample CC BY / CC BY-SA entries"])
    for r in cc_acts[:8]:
        img = r["image"]
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {bt}{img['license']}{bt} — by {img.get('artist') or 'unknown'} — {img['url']} (source: {img.get('description_url')})")
    md.extend(["", "### Full list"])
    for r in cc_acts:
        img = r["image"]
        flag = f" — flags: {', '.join(img.get('flags') or [])}" if img.get("flags") else ""
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {bt}{img['license']}{bt} — by {img.get('artist') or 'unknown'} — {img.get('file')} — source: {img.get('description_url')}{flag}")

    missing_src = [r for r in cc_acts if not r["image"].get("source_url_usable")]
    md.extend(["", f"## CC BY / CC BY-SA Images Lacking a Usable Source URL ({len(missing_src)})"])
    if missing_src:
        for r in missing_src:
            md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {r['image'].get('file')} — {bt}{r['image']['license']}{bt}")
    else:
        md.append("- None. Every included CC BY / CC BY-SA image has a Wikimedia Commons file page URL in " + bt + "image_source_url" + bt + ".")

    cc_excl = [r for r in enriched if r["image"]["status"] == "cc_excluded"]
    md.extend(["", f"## CC Candidates Excluded After Review ({len(cc_excl)})"])
    for r in cc_excl:
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {r['image'].get('file')} — {bt}{r['image'].get('license')}{bt} — {r['image'].get('exclude_reason')}: {r['image'].get('note')}")

    review = [r for r in cc_acts if set(r["image"].get("flags") or []) & {"subject_review", "personality_rights_note"}]
    md.extend(["", f"## Included CC Images Flagged for Review ({len(review)})"])
    for r in review:
        img = r["image"]
        notes = []
        if img.get("note"):
            notes.append(img["note"])
        if "personality_rights_note" in (img.get("flags") or []):
            notes.append("Commons marks personality rights restrictions")
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}) — {img.get('file')} — {'; '.join(notes)}")

    md.extend(["", "## Sample Outputs Across Fame Tiers"])
    for tier in ("iconic", "well_known", "moderate", "lesser_known"):
        samples = [r for r in enriched if r["fame_tier"] == tier and r["bio_short"]][:4]
        md.append(f"\n### Tier: {bt}{tier}{bt}")
        for s in samples:
            md.append(f"- **{s['name']}** ({bt}{s['slug']}{bt} | {s['wiki_length']} bytes, {s['langlinks_count']} langlinks)")
            md.append(f"  - Genre: {bt}{s['genre']}{bt} ({s['genre_confidence']}) | City/Region: {bt}{s['city']}{bt}, {bt}{s['region']}{bt} ({s['origin_confidence']})")
            md.append(f"  - Image: {bt}{s['image']['status']}{bt}" + (f" ({s['image'].get('license')})" if s["image"].get("license") else ""))
            md.append(f"  - Bio ({len(s['bio_short'].split())}w): {s['bio_short']}")

    missing_wiki = [r for r in enriched if r["wiki_missing"]]
    low_origin = [r for r in enriched if r["origin_confidence"] == "low" and not r["wiki_missing"]]
    low_genre = [r for r in enriched if r["genre_confidence"] == "low" and not r["wiki_missing"]]

    md.extend([
        "",
        "## Flagged Items for User Review",
        f"### 1. Missing, Disambiguation, or Wrong Wikipedia Targets ({len(missing_wiki)})",
    ])
    for r in missing_wiki:
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}): url={bt}{r['wikipedia_url']}{bt} — reason: {r['wiki_issue']}")

    md.extend(["", f"### 2. Low-Confidence Origin Mappings ({len(low_origin)})"])
    for r in low_origin[:60]:
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}): city={bt}{r['city']}{bt}, region={bt}{r['region']}{bt} — note: {r['origin_note']}")
    if len(low_origin) > 60:
        md.append(f"- ... and {len(low_origin) - 60} more (see {bt}reports/enrichment_report.json{bt}).")

    md.extend(["", f"### 3. Low-Confidence / Missing Genre Mappings ({len(low_genre)})"])
    for r in low_genre[:60]:
        md.append(f"- **{r['name']}** ({bt}{r['slug']}{bt}): genre={bt}{r['genre']}{bt} — note: {r['genre_note']}")
    if len(low_genre) > 60:
        md.append(f"- ... and {len(low_genre) - 60} more (see {bt}reports/enrichment_report.json{bt}).")

    OUT_REPORT_MD.write_text("\n".join(md) + "\n", encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-cache", action="store_true", help="Ignore cached API responses")
    parser.add_argument("--refresh-images", action="store_true", help="Re-run image resolution")
    args = parser.parse_args()

    acts = parse_seed_sql(SEED_SQL)
    print(f"Loaded {len(acts)} acts from {SEED_SQL}", flush=True)

    cache: dict[str, Any] = {}
    if CACHE_PATH.exists() and not args.no_cache:
        cache = json.loads(CACHE_PATH.read_text(encoding="utf-8"))
        print(f"Loaded cache from {CACHE_PATH}", flush=True)

    if "wiki_data" not in cache:
        titles = [a["wiki_title"] for a in acts if a["wiki_title"]]
        print(f"Fetching Wikipedia data for {len(titles)} titles in batches of 20...", flush=True)
        cache["wiki_data"] = fetch_wikipedia_batch_data(titles)
        CACHE_PATH.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")

    wiki_data = cache["wiki_data"]
    image_results = resolve_images(acts, wiki_data, cache, refresh=args.refresh_images)
    image_results = apply_cc_inclusion(image_results, cache)
    CACHE_PATH.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")

    enriched: list[dict[str, Any]] = []
    for act in acts:
        slug = act["slug"]
        title = act["wiki_title"]
        wd = wiki_data.get(title, {}) if title else {}
        bad_reason = None
        if not title:
            bad_reason = "no wikipedia_url in seed.sql"
        elif wd.get("missing") or (not wd.get("wikitext") and not wd.get("extract")):
            bad_reason = "Wikipedia page not found"
        else:
            bad_reason = is_bad_wiki_target(act["name"], wd)

        if bad_reason:
            enriched.append(
                {
                    "name": act["name"],
                    "slug": slug,
                    "wikipedia_url": act["wikipedia_url"],
                    "wiki_missing": True,
                    "wiki_issue": bad_reason,
                    "wiki_redirected_to": wd.get("redirected_to"),
                    "wiki_length": 0,
                    "langlinks_count": 0,
                    "fame_tier": "lesser_known",
                    "genre": None,
                    "genre_confidence": "low",
                    "genre_note": bad_reason,
                    "city": None,
                    "region": None,
                    "origin_confidence": "low",
                    "origin_note": bad_reason,
                    "bio_short": None,
                    "ngram_check": {"shared_ngrams": 0, "overlap_ratio": 0.0, "samples": []},
                    "image": image_results.get(slug, {"status": "missing"}),
                }
            )
            continue

        wikitext = wd.get("wikitext", "")
        extract = wd.get("extract", "")
        length = wd.get("length", 0)
        langlinks = wd.get("langlinks_count", 0)

        _, fields = extract_infobox(wikitext)
        genre, genre_conf, genre_note = extract_genre(fields, extract)
        city, region, origin_conf, origin_note = extract_origin(fields, extract)
        tier = determine_fame_tier(length, langlinks)
        bio = synthesize_bio_short(
            name=act["name"],
            slug=slug,
            tier=tier,
            genre=genre,
            city=city,
            region=region,
            fields=fields,
            extract=extract,
            wikitext=wikitext,
        )
        ng = ngram_overlap_check(bio, extract, n=6)

        enriched.append(
            {
                "name": act["name"],
                "slug": slug,
                "wikipedia_url": act["wikipedia_url"],
                "wiki_missing": False,
                "wiki_issue": None,
                "wiki_redirected_to": wd.get("redirected_to"),
                "wiki_length": length,
                "langlinks_count": langlinks,
                "fame_tier": tier,
                "genre": genre,
                "genre_confidence": genre_conf,
                "genre_note": genre_note,
                "city": city,
                "region": region,
                "origin_confidence": origin_conf,
                "origin_note": origin_note,
                "bio_short": bio,
                "ngram_check": ng,
                "image": image_results.get(slug, {"status": "missing"}),
            }
        )

    write_sql_updates(enriched)
    write_image_migration(enriched)
    write_reports(enriched)
    print(f"Done! Wrote:\n  {OUT_SQL}\n  {OUT_IMG_MIGRATION}\n  {OUT_REPORT_JSON}\n  {OUT_REPORT_MD}")


if __name__ == "__main__":
    main()
