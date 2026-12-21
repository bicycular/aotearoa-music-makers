/**
 * Technical SEO helpers for musicians.co.nz.
 *
 * Pure functions (no React, no Supabase) so they can be unit tested and reused by
 * route head() functions and the /sitemap.xml server route.
 */

export const SITE_ORIGIN = "https://musicians.co.nz";
export const SITE_NAME = "Musicians NZ";

/** Fields the SEO helpers read. A subset of the musicians table row. */
export interface SeoMusician {
  name: string;
  slug: string;
  genre?: string | null;
  city?: string | null;
  region?: string | null;
  bio_short?: string | null;
  image_url?: string | null;
  wikipedia_url?: string | null;
  website_url?: string | null;
  bandcamp_url?: string | null;
}

export type SchemaType = "MusicGroup" | "Person";

const clean = (value: string | null | undefined): string =>
  (value ?? "").replace(/\s+/g, " ").trim();

const escapeRegExp = (value: string) => value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

/** Loose comparison key: lowercase, accents and punctuation removed. */
function looseKey(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, " ")
    .trim();
}

/** Canonical absolute URL for a site path such as "/" or "/musicians/crowded-house". */
export function canonicalUrl(path = "/"): string {
  const trimmed = path.trim() || "/";
  const withSlash = trimmed.startsWith("/") ? trimmed : "/" + trimmed;
  const noTrailing = withSlash.length > 1 ? withSlash.replace(/\/+$/, "") : withSlash;
  return SITE_ORIGIN + noTrailing;
}

export function musicianPath(slug: string): string {
  return "/musicians/" + encodeURIComponent(slug.trim());
}

export function musicianCanonicalUrl(slug: string): string {
  return canonicalUrl(musicianPath(slug));
}

/**
 * Turn an image reference into an absolute https URL on the canonical origin.
 * Absolute http(s) URLs (e.g. Wikimedia Commons) are kept, upgrading http to https.
 * Site-relative "/images/..." paths are resolved against https://musicians.co.nz.
 * Anything else (empty, protocol-relative, javascript:, data:) returns null.
 */
export function absoluteImageUrl(value: string | null | undefined): string | null {
  const raw = clean(value);
  if (!raw) return null;
  if (/^\/(?!\/)/.test(raw) && !raw.includes("\\")) {
    return SITE_ORIGIN + raw;
  }
  try {
    const url = new URL(raw);
    if (url.protocol === "http:") url.protocol = "https:";
    return url.protocol === "https:" ? url.href : null;
  } catch {
    return null;
  }
}

function httpUrl(value: string | null | undefined): string | null {
  const raw = clean(value);
  if (!raw) return null;
  try {
    const url = new URL(raw);
    return url.protocol === "https:" || url.protocol === "http:" ? url.href : null;
  } catch {
    return null;
  }
}

/** Genre labels split on commas/semicolons, de-duplicated, original order kept. */
export function genreList(genre: string | null | undefined): string[] {
  const seen = new Set<string>();
  const out: string[] = [];
  for (const part of clean(genre).split(/[,;]/)) {
    const label = part.trim();
    const key = label.toLowerCase();
    if (label && !seen.has(key)) {
      seen.add(key);
      out.push(label);
    }
  }
  return out;
}

/** "City, Region" without repeating a city that is also the region (e.g. Auckland, Auckland). */
export function originPlace(m: Pick<SeoMusician, "city" | "region">): string | null {
  const parts = [clean(m.city), clean(m.region)].filter(Boolean);
  const unique = parts.filter(
    (part, index) => parts.findIndex((p) => p.toLowerCase() === part.toLowerCase()) === index,
  );
  return unique.length > 0 ? unique.join(", ") : null;
}

// ---------------------------------------------------------------------------
// Meta descriptions
// ---------------------------------------------------------------------------

export const META_MIN = 150;
export const META_MAX = 160;

/** Abbreviations whose trailing full stop does not end a sentence. */
const ABBREVIATION = /(?:^|\s)(?:Mr|Mrs|Ms|Dr|St|Mt|Jr|Sr|No|vs|etc|[A-Z])\.$/;

function splitSentences(text: string): string[] {
  const out: string[] = [];
  let current = "";
  const tokens = text.split(/(?<=\s)/);
  for (let i = 0; i < tokens.length; i++) {
    const token = tokens[i]!;
    current += token;
    const t = current.trimEnd();
    if (!/[.!?]["'”’)]?$/.test(t) || ABBREVIATION.test(t)) continue;
    const next = (tokens[i + 1] ?? "").trim();
    // "Bang! Bang! Eche! were ...": an exclamation followed by a lowercase word or verb is not a sentence end.
    if (/!["'”’)]?$/.test(t) && next && !/^["“'(]?[A-Z0-9]/.test(next)) continue;
    if (/!["'”’)]?$/.test(t) && /^(?:were|was|are|is|formed|and)\b/.test(next)) continue;
    out.push(t.trim());
    current = "";
  }
  if (current.trim()) out.push(current.trim());
  return out;
}

/**
 * Shorten text to at most max characters, cutting at a sentence end when one falls
 * reasonably late, otherwise at a word boundary followed by an ellipsis. Never cuts mid-word.
 */
export function truncateDescription(text: string, max = META_MAX): string {
  const value = clean(text);
  if (value.length <= max) return value;

  let sentences = "";
  for (const sentence of splitSentences(value)) {
    const next = sentences ? sentences + " " + sentence : sentence;
    if (next.length > max) break;
    sentences = next;
  }
  // Only stop at a sentence end when it still fills the target length; otherwise keep
  // reading into the next sentence and cut at a word boundary near the limit.
  if (sentences.length >= Math.min(META_MIN, max - 10) && /[.!?]["'”’)]?$/.test(sentences)) {
    return sentences;
  }

  const limit = max - 1; // room for the ellipsis
  const window = value.slice(0, limit + 1);
  const lastSpace = window.lastIndexOf(" ");
  let cut = lastSpace > 0 ? window.slice(0, lastSpace) : value.slice(0, limit);
  // Prefer ending at a clause boundary (comma, semicolon, colon) when it is not much shorter.
  const clause = Math.max(cut.lastIndexOf(","), cut.lastIndexOf(";"), cut.lastIndexOf(":"));
  if (clause >= META_MIN - 1 && clause >= cut.length - 45) {
    cut = cut.slice(0, clause);
  } else {
    // Otherwise drop dangling punctuation or joining words left at the cut.
    for (let i = 0; i < 3; i++) {
      cut = cut
        .replace(/[\s,;:–—-]+$/u, "")
        .replace(
          /\s(?:and|or|the|a|an|of|with|in|on|to|for|from|by|at|as|who|that|which|his|her|their|its|&)$/i,
          "",
        );
    }
  }
  cut = cut.replace(/[\s,;:–—-]+$/u, "");
  return cut + "…";
}

function mentionsName(text: string, name: string): boolean {
  const haystack = " " + looseKey(text) + " ";
  const needle = looseKey(name);
  if (needle && haystack.includes(" " + needle + " ")) return true;
  const words = needle.split(" ").filter((w) => w.length > 2 && !["the", "and"].includes(w));
  return words.length > 0 && words.every((w) => haystack.includes(" " + w + " "));
}

function mentionsGenre(text: string, genres: string[]): boolean {
  const haystack = looseKey(text);
  return genres.some((g) => {
    const key = looseKey(g);
    if (key && haystack.includes(key)) return true;
    const head = key.split(" ").at(-1) ?? "";
    return head.length > 2 && new RegExp("(^| )" + escapeRegExp(head) + "( |$)").test(haystack);
  });
}

function fallbackDescription(m: SeoMusician): string {
  const name = clean(m.name);
  const genres = genreList(m.genre);
  const place = originPlace(m);
  const genreText = genres.length > 0 ? genres.slice(0, 2).join(" and ").toLowerCase() + " " : "";
  const from = place ? " from " + place + ", New Zealand" : " from Aotearoa New Zealand";
  return (
    name +
    ", a " +
    genreText +
    (genreText ? "" : "music ") +
    "act" +
    from +
    ". Listed in Musicians NZ, the directory of New Zealand bands and musicians. Read the profile and links."
  );
}

function capitalise(text: string): string {
  return text ? text.charAt(0).toUpperCase() + text.slice(1) : text;
}

/**
 * Meta description for an artist profile: 150–160 characters where the source allows,
 * built from bio_short, always naming the artist, and mentioning New Zealand where that
 * fits naturally. Never cut mid-word.
 */
export function buildMetaDescription(m: SeoMusician): string {
  const name = clean(m.name);
  const bio = clean(m.bio_short);

  if (!bio) return fallbackDescription(m);

  let text = bio;
  if (!mentionsName(bio.slice(0, META_MAX), name)) {
    text = name + ": " + capitalise(bio);
  }

  const result = truncateDescription(text, META_MAX);
  if (result.length >= META_MIN || bio.length > META_MAX) return result;

  // Genuinely short bio: append directory context.
  const context =
    " Profile on Musicians NZ, the directory of bands and musicians from Aotearoa New Zealand.";
  const extended = text.replace(/[.!?]?$/, ".") + context;
  if (extended.length <= META_MAX) return extended;
  const trimmed = truncateDescription(extended, META_MAX);
  return trimmed.length > result.length ? trimmed : result;
}

// ---------------------------------------------------------------------------
// MusicGroup vs Person classification
// ---------------------------------------------------------------------------

const GROUP_NOUN =
  /\b(band|duo|trio|quartet|quintet|sextet|septet|octet|group|collective|ensemble|choir|orchestra|supergroup|\w+-piece|husband-and-wife team)\b/i;
const PERSON_NOUN =
  /\b(singer|singer-songwriter|songwriter|musician|guitarist|pianist|drummer|composer|rapper|producer|vocalist|bassist|performer|keyboardist|saxophonist|violinist|cellist|organist|trumpeter|multi-instrumentalist|conductor|soprano|tenor|baritone|mezzo-soprano|beatmaker|comedian|entertainer|accordionist|harpist|flautist|percussionist|DJ|MC|solo artist|recording artist|artist)\b/i;

export interface Classification {
  type: SchemaType;
  /** True when the signals were weak or conflicting and a human should check. */
  ambiguous: boolean;
  reason: string;
}

/**
 * Decide whether a listing is a MusicGroup or a Person from the bio text
 * (the table has no type column), falling back to name signals.
 */
export function classifyMusician(m: SeoMusician): Classification {
  const bio = clean(m.bio_short);
  const name = clean(m.name);

  if (
    /\b(?:stage|performing|recording) name\b|\bname used\b[^.]*\bby\b|\bwhose real name\b|\balso known as\b/i.test(
      bio,
    )
  ) {
    const laterBand = /\bbecame an? [\w-]*\s*(?:band|group|duo)\b/i.test(bio);
    return {
      type: "Person",
      ambiguous: laterBand,
      reason: laterBand
        ? "alias of one musician that later became a band"
        : "bio describes a stage/performing/recording name of one musician",
    };
  }
  if (/\bcomic character\b|\bfictional character\b/i.test(splitSentences(bio)[0] ?? "")) {
    return {
      type: "Person",
      ambiguous: true,
      reason: "described as a comic/fictional character played by a person",
    };
  }

  const sentences = splitSentences(bio);
  for (let i = 0; i < Math.min(sentences.length, 3); i++) {
    const sentence = sentences[i]!;
    // "X is the dream pop project of Amelia Murray" -> a solo project, treated as a Person.
    const project = sentence.match(
      /\b(?:is|was|began as|started as|started out as)\s+(?:the\s+|an?\s+)?(?:[\w-]+\s+){0,3}?(solo\s+)?project of\b/i,
    );
    if (project) {
      return {
        type: "Person",
        ambiguous: !project[1],
        reason: project[1]
          ? "described as a solo project"
          : "described as the project of one musician",
      };
    }

    const copula = sentence.match(/\b(is|was|are|were)\b(.*)$/);
    if (!copula) continue;
    const verb = copula[1]!;
    const subject = sentence.slice(0, copula.index ?? 0);
    let tail = copula[2] ?? "";
    tail = (tail.split(/\b(?:who|which|whose|that)\b/)[0] ?? tail).slice(0, 140);
    // Appositive before the verb: "Like a Storm, a hard rock band from Auckland ..., is known for ...".
    const appositive = subject.match(/,\s+(?:an?|the)\s+([^,]{0,80})/);
    if (appositive) {
      const phrase = appositive[1]!;
      if (GROUP_NOUN.test(phrase)) {
        return {
          type: "MusicGroup",
          ambiguous: false,
          reason:
            "sentence " +
            (i + 1) +
            " describes it as a " +
            GROUP_NOUN.exec(phrase)![0].toLowerCase(),
        };
      }
      if (PERSON_NOUN.test(phrase)) {
        return {
          type: "Person",
          ambiguous: false,
          reason:
            "sentence " +
            (i + 1) +
            " describes them as a " +
            PERSON_NOUN.exec(phrase)![0].toLowerCase(),
        };
      }
    }
    // "formed/led/fronted by" right after the verb describes a group.
    if (
      /^\s*(?:formed|founded|led|fronted|started|established)\b/i.test(tail) &&
      GROUP_NOUN.test(bio)
    ) {
      return {
        type: "MusicGroup",
        ambiguous: false,
        reason: "sentence " + (i + 1) + " says it was formed or led by its members",
      };
    }
    const group = GROUP_NOUN.exec(tail);
    const person = PERSON_NOUN.exec(tail);
    const plural = verb === "are" || verb === "were";

    if (group && person) {
      const type: SchemaType = group.index < person.index ? "MusicGroup" : "Person";
      return {
        type,
        ambiguous: false,
        reason:
          "sentence " +
          (i + 1) +
          " names a " +
          (type === "MusicGroup" ? "group" : "person") +
          " first",
      };
    }
    if (group) {
      return {
        type: "MusicGroup",
        ambiguous: false,
        reason: "sentence " + (i + 1) + " calls it a " + group[0].toLowerCase(),
      };
    }
    if (person && !plural) {
      return {
        type: "Person",
        ambiguous: false,
        reason: "sentence " + (i + 1) + " calls them a " + person[0].toLowerCase(),
      };
    }
    if (plural) {
      return {
        type: "MusicGroup",
        ambiguous: false,
        reason: "sentence " + (i + 1) + " uses a plural verb",
      };
    }
  }

  const opening = sentences.slice(0, 2).join(" ");
  if (opening) {
    if (
      /\bco-?operative\b|\bthe band\b|\bforming in\b|\bline-?up\b/i.test(opening) ||
      /\bthe band\b/i.test(bio)
    ) {
      if (!PERSON_NOUN.test(sentences[0] ?? "") || /\bthe band\b/i.test(bio)) {
        const soloHint =
          /\b(?:singer|musician|guitarist)\b/i.test(sentences[0] ?? "") &&
          !/\b(?:formed|forming|grew out of|band)\b/i.test(sentences[0] ?? "");
        if (!soloHint) {
          return {
            type: "MusicGroup",
            ambiguous: true,
            reason: "group wording (band/forming/co-operative) without a clear description",
          };
        }
      }
    }
    if (/\b(?:were|are)\b/.test(opening) && GROUP_NOUN.test(bio)) {
      return {
        type: "MusicGroup",
        ambiguous: true,
        reason: "plural verb and group noun, but no clear description",
      };
    }
    if (GROUP_NOUN.test(opening) && !PERSON_NOUN.test(opening)) {
      return {
        type: "MusicGroup",
        ambiguous: true,
        reason: "group noun in opening sentences only",
      };
    }
    if (PERSON_NOUN.test(opening)) {
      return { type: "Person", ambiguous: true, reason: "person noun in opening sentences only" };
    }
    if (/\(\d{4}\s*[–-]\s*(?:\d{4})?\)|\bborn in\b|\bborn around\b/.test(opening)) {
      return { type: "Person", ambiguous: true, reason: "birth/life dates in opening sentences" };
    }
  }

  if (/^the\s/i.test(name) || /\s(?:and|&)\s/i.test(name)) {
    return {
      type: "MusicGroup",
      ambiguous: true,
      reason: bio ? "no clear bio signal; name suggests a group" : "no bio; name suggests a group",
    };
  }
  if (/^[A-Z][a-z]+ [A-Z][a-z'-]+$/.test(name)) {
    return {
      type: "Person",
      ambiguous: true,
      reason: bio
        ? "no clear bio signal; name looks like a personal name"
        : "no bio; name looks like a personal name",
    };
  }
  return {
    type: "MusicGroup",
    ambiguous: true,
    reason: bio ? "no clear bio or name signal" : "no bio and no clear name signal",
  };
}

// ---------------------------------------------------------------------------
// JSON-LD
// ---------------------------------------------------------------------------

export type JsonLd = Record<string, unknown>;

/** Build schema.org MusicGroup / Person JSON-LD, omitting missing or empty properties. */
export function buildJsonLd(m: SeoMusician): JsonLd {
  const { type } = classifyMusician(m);
  const url = musicianCanonicalUrl(m.slug);
  const data: JsonLd = {
    "@context": "https://schema.org",
    "@type": type,
    "@id": url + "#artist",
    name: clean(m.name),
    url,
  };

  const bio = clean(m.bio_short);
  data["description"] = bio || buildMetaDescription(m);

  const genres = genreList(m.genre);
  if (genres.length === 1) data["genre"] = genres[0];
  else if (genres.length > 1) data["genre"] = genres;

  const place = originPlace(m);
  if (place) {
    const address: JsonLd = { "@type": "PostalAddress" };
    if (clean(m.city)) address["addressLocality"] = clean(m.city);
    if (clean(m.region)) address["addressRegion"] = clean(m.region);
    address["addressCountry"] = "NZ";
    data[type === "MusicGroup" ? "foundingLocation" : "homeLocation"] = {
      "@type": "Place",
      name: place + ", New Zealand",
      address,
    };
  }

  const image = absoluteImageUrl(m.image_url);
  if (image) data["image"] = image;

  const sameAs = [...new Set([m.wikipedia_url, m.website_url, m.bandcamp_url].map(httpUrl))].filter(
    (u): u is string => Boolean(u),
  );
  if (sameAs.length === 1) data["sameAs"] = sameAs[0];
  else if (sameAs.length > 1) data["sameAs"] = sameAs;

  return data;
}

// ---------------------------------------------------------------------------
// Image alt text
// ---------------------------------------------------------------------------

/**
 * Descriptive alt text for an artist portrait, e.g.
 * "Portrait of Crowded House, rock group from Auckland, New Zealand".
 */
export function buildPortraitAlt(m: SeoMusician): string {
  const name = clean(m.name) || "Musician";
  const genres = genreList(m.genre);
  const place = originPlace(m);
  const { type } = classifyMusician(m);

  const genreLabel =
    genres.length > 0
      ? /[A-Z].*[A-Z]|&/.test(genres[0]!)
        ? genres[0]!
        : genres[0]!.toLowerCase()
      : "";
  const descriptor =
    genres.length > 0
      ? genreLabel + (type === "MusicGroup" ? " group" : " artist")
      : type === "MusicGroup"
        ? "New Zealand music group"
        : "New Zealand musician";
  const from = place ? " from " + place + ", New Zealand" : " from New Zealand";
  return "Portrait of " + name + ", " + descriptor + from;
}

// ---------------------------------------------------------------------------
// Page head (meta, Open Graph, Twitter, canonical, JSON-LD)
// ---------------------------------------------------------------------------

export type MetaTag =
  | { title: string }
  | { name: string; content: string }
  | { property: string; content: string }
  | { "script:ld+json": JsonLd };

export interface PageHead {
  meta: MetaTag[];
  links: Array<{ rel: string; href: string }>;
}

export function buildMusicianHead(m: SeoMusician): PageHead {
  const name = clean(m.name);
  const { type } = classifyMusician(m);
  const title = name + " — " + SITE_NAME;
  const description = buildMetaDescription(m);
  const url = musicianCanonicalUrl(m.slug);
  const image = absoluteImageUrl(m.image_url);
  const alt = buildPortraitAlt(m);

  const meta: MetaTag[] = [
    { title },
    { name: "description", content: description },
    { property: "og:site_name", content: SITE_NAME },
    { property: "og:type", content: type === "Person" ? "profile" : "music.band" },
    { property: "og:title", content: title },
    { property: "og:description", content: description },
    { property: "og:url", content: url },
    { property: "og:locale", content: "en_NZ" },
    { name: "twitter:card", content: image ? "summary_large_image" : "summary" },
    { name: "twitter:title", content: title },
    { name: "twitter:description", content: description },
  ];

  if (image) {
    meta.push({ property: "og:image", content: image });
    meta.push({ property: "og:image:alt", content: alt });
    meta.push({ name: "twitter:image", content: image });
    meta.push({ name: "twitter:image:alt", content: alt });
  }

  meta.push({ "script:ld+json": buildJsonLd(m) });

  return { meta, links: [{ rel: "canonical", href: url }] };
}

/** Canonical link for a static page such as "/" or "/about". */
export function canonicalLinks(path: string): Array<{ rel: string; href: string }> {
  return [{ rel: "canonical", href: canonicalUrl(path) }];
}

// ---------------------------------------------------------------------------
// Sitemap
// ---------------------------------------------------------------------------

export function escapeXml(value: string): string {
  return value
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;")
    .replace(/'/g, "&apos;");
}

function lastmodOf(value: string | null | undefined): string | null {
  if (!value) return null;
  const date = new Date(value);
  return Number.isNaN(date.getTime()) ? null : date.toISOString().slice(0, 10);
}

export const SITEMAP_STATIC_PATHS = ["/", "/about", "/submit"];

/** Sitemap covering the homepage, the About page and every artist profile. */
export function buildSitemapXml(
  musicians: Array<{ slug: string; updated_at?: string | null }>,
  staticPaths: string[] = SITEMAP_STATIC_PATHS,
): string {
  const lines: string[] = [];
  const add = (path: string, lastmod?: string | null) => {
    const mod = lastmodOf(lastmod);
    lines.push(
      "  <url>\n    <loc>" +
        escapeXml(canonicalUrl(path)) +
        "</loc>" +
        (mod ? "\n    <lastmod>" + mod + "</lastmod>" : "") +
        "\n  </url>",
    );
  };
  for (const path of staticPaths) add(path);
  const seen = new Set<string>();
  const sorted = [...musicians].sort((a, b) => (a.slug < b.slug ? -1 : a.slug > b.slug ? 1 : 0));
  for (const m of sorted) {
    const slug = clean(m.slug);
    if (!slug || seen.has(slug)) continue;
    seen.add(slug);
    add(musicianPath(slug), m.updated_at);
  }
  return (
    '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' +
    lines.join("\n") +
    "\n</urlset>\n"
  );
}
