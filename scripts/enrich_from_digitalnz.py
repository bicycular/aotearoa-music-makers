#!/usr/bin/env python3
"""Find freely licensed DigitalNZ photos for musicians that lack a usable Wikimedia image.

Targets: every seeded act (db/seed.sql) whose reports/enrichment_report.json image status is
missing, fair_use_only or cc_excluded (255 acts).

Strict rights rule (automatic shortlist requires ALL of):
  * "Use commercially" in the DigitalNZ `usage` field
  * an explicit Public Domain / No known copyright restrictions / CC0 / CC BY / CC BY-SA
    statement in `rights` or `copyright`
  * none of the hard blocks (Unknown, All rights reserved, In copyright, NC, ND,
    "copyright restrictions ...", "contact ...", cultural restrictions, ...)
  * the artist name appears in title/description/subject, and the record is not a
    poster/flyer/ephemera/album cover or an obvious non-music false positive.

Automatic survivors still need visual review: see --apply-review.

Outputs (under reports/):
  digitalnz_candidates.json        every automatic survivor + rejection stats
  digitalnz_turnbull_clearance.*   relevant photos with Unknown rights (permission needed)
  digitalnz_shortlist.json/.md     only after --apply-review <review.json>

Usage:
  python3 scripts/enrich_from_digitalnz.py                 # fetch (cached) + filter
  python3 scripts/enrich_from_digitalnz.py --apply-review reports/digitalnz_visual_review.json
Optional env: DIGITALNZ_API_KEY (sent as Authentication-Token).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import time
import unicodedata
import urllib.error
import urllib.parse
import urllib.request
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
API = "https://api.digitalnz.org/v3/records.json"
CACHE = Path(os.environ.get("DIGITALNZ_CACHE", "/workspace/amm-digitalnz-test/cache"))
REPORTS = ROOT / "reports"
IMAGE_DIR = ROOT / "public" / "images" / "digitalnz"
EXCLUDED_SLUGS = {"confessor", "nurture", "renee-maurice", "suzanne-paul", "the-birds", "vayne"}
TARGET_STATUSES = {"missing", "fair_use_only", "cc_excluded"}


def norm(s: str | None) -> str:
    s = unicodedata.normalize("NFKD", s or "").encode("ascii", "ignore").decode()
    s = s.lower().replace("\u2019", "'").replace("'", "")
    return re.sub(r"\s+", " ", s).strip()


def as_list(v):
    if v is None:
        return []
    return v if isinstance(v, list) else [v]


# ---------------------------------------------------------------- targets
def load_targets():
    seed = (ROOT / "db" / "seed.sql").read_text()
    seeded = set(re.findall(r"^  \('(?:[^']|'')*', '([^']+)', ", seed, re.M))
    report = json.loads((REPORTS / "enrichment_report.json").read_text())
    acts = {a["slug"]: a for a in report["acts"]}
    targets = []
    for slug in sorted(seeded):
        a = acts.get(slug)
        if not a or slug in EXCLUDED_SLUGS:
            continue
        if a["image"]["status"] in TARGET_STATUSES:
            targets.append(a)
    return seeded, targets


# ---------------------------------------------------------------- fetching
def api_get(params, cache=True):
    url = API + "?" + urllib.parse.urlencode(params)
    CACHE.mkdir(parents=True, exist_ok=True)
    key = CACHE / (hashlib.sha1(url.encode()).hexdigest() + ".json")
    if cache and key.exists():
        return json.loads(key.read_text()), True
    headers = {}  # default urllib User-Agent; a custom UA string got HTTP 403 in testing
    if os.environ.get("DIGITALNZ_API_KEY"):
        headers["Authentication-Token"] = os.environ["DIGITALNZ_API_KEY"]
    last = None
    for attempt in range(4):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as r:
                data = json.loads(r.read().decode())
            key.write_text(json.dumps(data))
            time.sleep(0.35)
            return data, False
        except urllib.error.HTTPError as e:
            last = f"HTTP {e.code}"
            if e.code in (429, 500, 502, 503, 504):
                time.sleep(3 * (attempt + 1))
                continue
            break
        except Exception as e:  # network hiccup
            last = str(e)
            time.sleep(3 * (attempt + 1))
    raise RuntimeError(f"DigitalNZ request failed ({last}): {url}")


def search_images(name: str, max_pages=40, text: str | None = None):
    results, total, statuses = [], None, []
    for page in range(1, max_pages + 1):
        data, _ = api_get([("text", text or '"%s"' % name), ("and[category][]", "Images"),
                           ("per_page", "100"), ("page", str(page))])
        s = data["search"]
        total = s["result_count"]
        statuses.append(200)
        results.extend(s["results"])
        if len(results) >= total or not s["results"]:
            break
    return total, results


# ---------------------------------------------------------------- rights
NC_ND = re.compile(r"non[\s-]?commercial|noncommercial|\bby-nc|\bnc\b|no[\s-]?deriv|\bnd\b|noderiv")
HARD_BLOCK = [
    ("all rights reserved", re.compile(r"all rights reserved")),
    ("in copyright", re.compile(r"\bin copyright\b")),
    ("unknown", re.compile(r"\bunknown\b|copyright unknown|please check copyright")),
    ("copyright restrictions", re.compile(r"copyright restrictions?|restrictions apply|must be cleared|permission")),
    ("contact holder", re.compile(r"contact us|please contact|contact the")),
    ("cultural restrictions", re.compile(r"cultural permission|cultural restriction|cultural/ethical")),
    ("fair use", re.compile(r"fair use|fair dealing")),
]
ALLOW = [
    ("Public domain", re.compile(r"public domain|copyright expired")),
    ("No known copyright restrictions", re.compile(r"no known (copyright )?restrictions")),
    ("CC0", re.compile(r"\bcc0\b|cc[- ]zero|no rights reserved")),
    ("CC BY-SA", re.compile(r"\bcc[- ]by[- ]sa\b|attribution[- ]share ?alike|sharealike")),
    ("CC BY", re.compile(r"\bcc[- ]by\b|creative commons attribution(?![- ]share)|\(cc by\)")),
]


def rights_decision(rec):
    usage = as_list(rec.get("usage"))
    rights_text = norm(" | ".join([rec.get("rights") or ""] + as_list(rec.get("copyright"))
                                 + as_list(rec.get("license"))))
    usage_norm = [norm(u) for u in usage]
    if not usage:
        return False, None, "empty usage"
    if "unknown" in usage_norm:
        return False, None, "usage Unknown"
    if "all rights reserved" in usage_norm:
        return False, None, "usage All rights reserved"
    if NC_ND.search(rights_text):
        return False, None, "NC/ND licence"
    for label, rx in HARD_BLOCK:
        if rx.search(rights_text):
            return False, None, f"rights: {label}"
    if "use commercially" not in usage_norm:
        return False, None, "no 'Use commercially'"
    for label, rx in ALLOW:
        if rx.search(rights_text):
            return True, label, "allowed"
    return False, None, "no explicit PD/CC0/CC BY/CC BY-SA statement"


# ---------------------------------------------------------------- relevance
EPHEMERA = re.compile(
    r"\bposter|\bflyer|handbill|programme|\bprogram\b|pin-up|album cover|cover of|single cover|record cover|"
    r"\bbadge|costume|\bticket|advertis|ephemera|\bcoin|medal|token|postcard|\bslide:|\bstamp\b|sheet music")
NON_MUSIC_PARTNER_HINTS = ("inaturalist", "figure.nz")
NON_PHOTO = re.compile(r"caricature|drawing|painting|illustration|sketch|lithograph|engraving")
MUSIC_HINT = re.compile(
    r"band|singer|musician|guitar|drum|bass|perform|concert|stage|vocal|group|portrait|album|record|"
    r"tour|festival|song|music|rock|pop|piano|orchestra|choir|dj\b|rapper|duo|trio|quartet")


def name_variants(act):
    name = act["name"]
    variants = {norm(name)}
    n = norm(name)
    variants.add(re.sub(r"^(the|sir|dame) ", "", n))
    # strip parenthetical disambiguators e.g. "Fred Dagg (John Clarke)"
    variants.add(norm(re.sub(r"\(.*?\)", "", name)))
    for m in re.findall(r"\((.*?)\)", name):
        variants.add(norm(m))
    return {v for v in variants if len(v) >= 2}


def relevance(act, rec):
    title = rec.get("title") or ""
    desc = rec.get("description") or ""
    subj = " ".join(as_list(rec.get("subject")))
    text = norm(" ".join([title, desc, subj]))
    variants = name_variants(act)
    hit = None
    for v in variants:
        if re.search(r"(^|[^a-z0-9])" + re.escape(v) + r"($|[^a-z0-9])", text):
            hit = v
            break
    if not hit:
        return False, "artist name not in title/description/subject"
    partner = norm(rec.get("display_content_partner"))
    if any(h in partner for h in NON_MUSIC_PARTNER_HINTS):
        return False, "non-music content partner (iNaturalist / Figure.NZ)"
    kind = norm(" ".join([title, desc] + as_list(rec.get("dc_type"))))
    if EPHEMERA.search(kind):
        return False, "poster/flyer/ephemera/cover"
    if NON_PHOTO.search(kind):
        return False, "not a photograph (artwork/caricature)"
    for pat, label in WRONG_SUBJECT.get(act["slug"], []):
        if re.search(pat, text):
            return False, f"wrong subject ({label})"
    # Non-distinctive names (common words, places, single given names): demand music context.
    # Generic or short names: demand a music hint somewhere in the record.
    generic = act["slug"] in NON_DISTINCTIVE or (len(hit.split()) == 1 and (hit.isdigit() or len(hit) <= 4))
    if generic and not MUSIC_HINT.search(text):
        return False, "generic/short name without music context"
    return True, "name match"


# Acts whose names are ordinary words, places, numbers or single given names.
NON_DISTINCTIVE = {
    "1814", "atlas", "breathe", "gst", "headband", "human", "jakob", "jennie", "jwilliams", "keri", "klee",
    "kora", "leisure", "low-profile", "moorhouse", "mother-goose", "ngaire", "parmentier", "pluto", "rose",
    "rubicon", "snapper", "strike", "superette", "tadpole", "the-chicks", "the-enemy", "the-front-lawn",
    "the-politicians", "waves", "weta", "lab", "roy-montgomery", "don-richardson", "ashley-cooper",
    "marc-hunter", "craig-scott", "dragon", "the-clean",
}
# Records that name the artist string but depict someone/something else.
WRONG_SUBJECT = {
    "the-rumour": [(r"graham parker|great britain", "Graham Parker and the Rumour (UK)"),
                   (r"rumour \(musical group : great britain\)", "Graham Parker and the Rumour (UK)")],
    "mother-goose": [(r"pantomime", "Mother Goose pantomime")],
    "marc-hunter": [(r"latitude homes|social housing", "Marc Hunter of Latitude Homes")],
}

GENERIC_WORDS = {
    "snapper", "dragon", "leisure", "superette", "atlas", "human", "headband", "jakob", "breathe",
    "frontline", "chicks", "clean", "enemy", "radars", "cairo", "stereo", "strike", "pluto", "taste",
}


def looks_like_portrait(rec):
    text = norm(" ".join([rec.get("title") or "", rec.get("description") or "", " ".join(as_list(rec.get("subject")))]))
    return bool(re.search(r"portrait|photograph|photo|performing|performance|group|singer|band|vocalist|on stage|concert", text))


# ---------------------------------------------------------------- main
def slim(rec):
    return {k: rec.get(k) for k in [
        "id", "title", "description", "display_content_partner", "display_collection", "creator",
        "rights", "rights_url", "usage", "copyright", "display_date", "thumbnail_url",
        "large_thumbnail_url", "landing_url", "subject", "dc_type", "category"]}


def credit_for(rec):
    creators = [c for c in as_list(rec.get("creator")) if c and norm(c) not in ("not specified", "unknown")]
    partner = rec.get("display_content_partner") or "DigitalNZ"
    who = ", ".join(creators + [partner]) if creators else partner
    return who


def run_filter(args):
    seeded, targets = load_targets()
    print(f"seeded acts: {len(seeded)}; targets without usable Wikimedia image: {len(targets)}", flush=True)
    if args.limit:
        targets = targets[: args.limit]
    survivors, clearance = [], []
    reject = Counter()
    per_artist = {}
    errors = []
    for i, act in enumerate(targets, 1):
        try:
            total, results = search_images(act["name"])
        except Exception as e:
            errors.append({"slug": act["slug"], "error": str(e)})
            print("ERROR", act["slug"], e, flush=True)
            continue
        stats = Counter()
        for rec in results:
            if "Images" not in as_list(rec.get("category")):
                continue
            rel, why = relevance(act, rec)
            ok, lic, rwhy = rights_decision(rec)
            if rel and ok:
                survivors.append({
                    "slug": act["slug"], "artist": act["name"], "fame_tier": act.get("fame_tier"),
                    "current_image_status": act["image"]["status"], "license_normalised": lic,
                    "credit_holder": credit_for(rec), "record": slim(rec)})
                stats["survivor"] += 1
                continue
            if not rel:
                reject[why] += 1
                stats["irrelevant"] += 1
            else:
                reject[rwhy] += 1
                stats[rwhy] += 1
            # clearance list: relevant photo, rights unknown / contact-holder
            usage_norm = [norm(u) for u in as_list(rec.get("usage"))]
            rights_text = norm(" | ".join([rec.get("rights") or ""] + as_list(rec.get("copyright"))))
            unknown = (not usage_norm) or "unknown" in usage_norm or not rights_text or "unknown" in rights_text \
                or "contact us for details" in rights_text or "please check copyright" in rights_text
            blocked_hard = NC_ND.search(rights_text) or "all rights reserved" in rights_text or "in copyright" in rights_text
            if rel and unknown and not blocked_hard and looks_like_portrait(rec) \
                    and not EPHEMERA.search(norm((rec.get("title") or "") + " " + (rec.get("description") or ""))):
                clearance.append({
                    "slug": act["slug"], "artist": act["name"], "fame_tier": act.get("fame_tier"),
                    "current_image_status": act["image"]["status"], "record": slim(rec)})
        per_artist[act["slug"]] = {"artist": act["name"], "status": act["image"]["status"],
                                  "digitalnz_image_results": total, "fetched": len(results), **stats}
        print(f"[{i}/{len(targets)}] {act['slug']}: {total} image results, survivors {stats['survivor']}", flush=True)

    REPORTS.mkdir(exist_ok=True)
    out = {
        "generated_at": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
        "targets": len(targets),
        "targets_with_survivors": len({s["slug"] for s in survivors}),
        "survivor_records": len(survivors),
        "rejection_reasons": dict(reject.most_common()),
        "errors": errors,
        "per_artist": per_artist,
        "survivors": survivors,
    }
    (REPORTS / "digitalnz_candidates.json").write_text(json.dumps(out, indent=2, ensure_ascii=False))
    write_clearance(clearance)
    print(json.dumps({k: out[k] for k in ["targets", "targets_with_survivors", "survivor_records", "rejection_reasons", "errors"]}, indent=1, ensure_ascii=False))
    print("clearance records:", len(clearance), "artists:", len({c['slug'] for c in clearance}))


def write_clearance(items):
    by = {}
    for it in items:
        by.setdefault(it["slug"], {"artist": it["artist"], "slug": it["slug"], "fame_tier": it["fame_tier"],
                                   "current_image_status": it["current_image_status"], "records": []})
        r = it["record"]
        by[it["slug"]]["records"].append({
            "digitalnz_id": r["id"], "title": r["title"], "content_partner": r["display_content_partner"],
            "date": r["display_date"], "usage": r["usage"], "rights": r["rights"], "copyright": r["copyright"],
            "landing_url": r["landing_url"], "large_thumbnail_url": r["large_thumbnail_url"],
            "description": (r["description"] or "")[:300] or None,
            "turnbull_or_evening_post": "turnbull" in norm(r["display_content_partner"]) or "evening post" in norm(r["description"]),
        })
    artists = sorted(by.values(), key=lambda x: x["slug"])
    data = {
        "generated_at": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
        "note": ("Relevant photographs whose rights are Unknown or unresolved on DigitalNZ. NOT cleared for reuse. "
                 "Listed only so permission can be requested from the holding institution. Not visually reviewed unless noted."),
        "artist_count": len(artists),
        "record_count": sum(len(a["records"]) for a in artists),
        "artists": artists,
    }
    (REPORTS / "digitalnz_turnbull_clearance.json").write_text(json.dumps(data, indent=2, ensure_ascii=False))
    lines = ["# DigitalNZ photos needing rights clearance", "",
             data["note"], "",
             f"Artists: {data['artist_count']} · records: {data['record_count']}", "",
             "| Artist | Slug | Current image | Record | Partner | Usage / rights | Turnbull / Evening Post | Source |",
             "|---|---|---|---|---|---|---|---|"]
    for a in artists:
        for r in a["records"]:
            rights = ", ".join(r["usage"] or []) + (" / " + r["rights"].replace("\n", " ")[:60] if r["rights"] else "")
            title = (r["title"] or "").replace("|", "/")[:70]
            lines.append(f"| {a['artist']} | `{a['slug']}` | {a['current_image_status']} | {title} ({r['digitalnz_id']}) | "
                         f"{r['content_partner']} | {rights} | {'yes' if r['turnbull_or_evening_post'] else 'no'} | {r['landing_url']} |")
    (REPORTS / "digitalnz_turnbull_clearance.md").write_text("\n".join(lines) + "\n")


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--limit", type=int, default=0, help="only process the first N targets (debugging)")
    p.add_argument("--apply-review", metavar="REVIEW_JSON",
                   help="build the shortlist from a visual review file of approved candidates")
    args = p.parse_args()
    if args.apply_review:
        print("--apply-review is not implemented: the shortlist was built by hand from reports/digitalnz_visual_review.json. "
              "See reports/digitalnz_shortlist.json.", file=sys.stderr)
        return 2
        return
    run_filter(args)


if __name__ == "__main__":
    main()
