import { describe, expect, it } from "vitest";

import {
  absoluteImageUrl,
  buildJsonLd,
  buildMetaDescription,
  buildMusicianHead,
  buildPortraitAlt,
  buildSitemapXml,
  canonicalUrl,
  classifyMusician,
  escapeXml,
  truncateDescription,
} from "@/lib/seo";
import { FALLBACK_SITEMAP_MUSICIANS } from "@/lib/sitemap-fallback";

const band = {
  name: "Crowded House",
  slug: "crowded-house",
  genre: "Rock, Pop rock",
  city: "Melbourne",
  region: null,
  bio_short:
    'Crowded House grew out of the final days of Split Enz, forming in Melbourne in 1985 around New Zealand singer and songwriter Neil Finn, drummer Paul Hester and Australian bassist Nick Seymour, initially under the name The Mullanes. Their self-titled 1986 debut carried "Don\'t Dream It\'s Over", which reached number two on the Billboard Hot 100, and "Something So Strong" into the American Top Ten, and at the first ARIA Awards they won Best New Talent. Temple of Low Men (1988) topped the Australian chart. Woodface (1991), built from songs Neil had written with his brother Tim, who joined the band, and Together Alone (1993) extended their success across Britain and Europe, with "Weather with You" among their best-known songs. Both Finn brothers were appointed OBEs in 1993. After farewell concerts in 1996 the band regrouped in 2006 and again in 2020 with Neil\'s sons Liam and Elroy, releasing Gravity Stairs in 2024. They entered the ARIA Hall of Fame in 2016, and Finn and Seymour remain the constant members.',
  image_url: "https://upload.wikimedia.org/wikipedia/commons/1/12/Crowded_House.jpg",
  wikipedia_url: "https://en.wikipedia.org/wiki/Crowded_House",
};

const person = {
  name: "Lorde",
  slug: "lorde",
  genre: "Art pop, Electropop",
  city: "Auckland",
  region: "Auckland",
  bio_short:
    "Known for spare production and candid, introspective lyrics, Lorde is the Auckland-born singer-songwriter Ella Yelich-O'Connor. She first drew attention as a teenager.",
  image_url: "/images/widened/commons/lorde.jpg",
  wikipedia_url: "https://en.wikipedia.org/wiki/Lorde",
};

const metaContent = (head: ReturnType<typeof buildMusicianHead>, key: string) => {
  for (const tag of head.meta) {
    if ("name" in tag && tag.name === key) return tag.content;
    if ("property" in tag && tag.property === key) return tag.content;
  }
  return undefined;
};

describe("meta descriptions", () => {
  it("keeps descriptions within 160 characters and at least 150 when the bio allows", () => {
    const d = buildMetaDescription(band);
    expect(d.length).toBeLessThanOrEqual(160);
    expect(d.length).toBeGreaterThanOrEqual(150);
    expect(d).toContain("Crowded House");
  });

  it("never cuts mid-word", () => {
    const bio = band.bio_short + " " + "extra words that continue well beyond the limit ".repeat(5);
    const d = truncateDescription(bio);
    expect(d.length).toBeLessThanOrEqual(160);
    if (d.endsWith("…")) {
      const stem = d.slice(0, -1);
      expect(bio.startsWith(stem)).toBe(true);
      expect(bio.charAt(stem.length)).toMatch(/[\s,.;:!?]/);
    }
  });

  it("stops at a sentence end when that fills the target length", () => {
    const first =
      "The opening sentence here is deliberately written so that it runs on for a good while longer, well past the one hundred and fifty character target here.";
    expect(first.length).toBeGreaterThanOrEqual(150);
    expect(first.length).toBeLessThanOrEqual(160);
    const text =
      first + " Next sentence continues for a long time with many more words to exceed the limit.";
    expect(truncateDescription(text)).toBe(first);
  });

  it("prepends the artist name when the bio opening does not mention it", () => {
    const d = buildMetaDescription({
      ...person,
      name: "Moana Maree Maniapoto",
      bio_short:
        "Born in Invercargill in 1961, Moana Maniapoto is a singer, songwriter and documentary maker with Ngāti Tūwharetoa and Te Arawa connections, known for blending waiata with contemporary styles.",
    });
    expect(d.startsWith("Moana Maree Maniapoto")).toBe(true);
  });

  it("builds a keyword-rich fallback when the bio is missing", () => {
    const d = buildMetaDescription({ name: "Vayne", slug: "vayne", genre: null, bio_short: null });
    expect(d).toContain("Vayne");
    expect(d).toMatch(/New Zealand/);
    expect(d.length).toBeLessThanOrEqual(160);
  });

  it("pads a very short bio with directory context", () => {
    const d = buildMetaDescription({
      name: "KERI",
      slug: "keri",
      bio_short:
        "Representing Aotearoa New Zealand, KERI contributes to Aotearoa New Zealand's music landscape as a musician.",
    });
    expect(d.length).toBeGreaterThanOrEqual(150);
    expect(d.length).toBeLessThanOrEqual(160);
  });
});

describe("canonical and image URLs", () => {
  it("builds canonical URLs on the production origin", () => {
    expect(canonicalUrl("/")).toBe("https://musicians.co.nz/");
    expect(canonicalUrl("/about")).toBe("https://musicians.co.nz/about");
    expect(canonicalUrl("/about/")).toBe("https://musicians.co.nz/about");
  });

  it("keeps absolute https image URLs and resolves site-relative paths", () => {
    expect(absoluteImageUrl("https://upload.wikimedia.org/x.jpg")).toBe(
      "https://upload.wikimedia.org/x.jpg",
    );
    expect(absoluteImageUrl("http://upload.wikimedia.org/x.jpg")).toBe(
      "https://upload.wikimedia.org/x.jpg",
    );
    expect(absoluteImageUrl("/images/widened/commons/lorde.jpg")).toBe(
      "https://musicians.co.nz/images/widened/commons/lorde.jpg",
    );
  });

  it("rejects empty or unsafe image references", () => {
    expect(absoluteImageUrl(null)).toBeNull();
    expect(absoluteImageUrl("  ")).toBeNull();
    expect(absoluteImageUrl("javascript:alert(1)")).toBeNull();
    expect(absoluteImageUrl("//evil.example/x.jpg")).toBeNull();
  });
});

describe("profile head tags", () => {
  it("emits description, Open Graph, Twitter and canonical tags", () => {
    const head = buildMusicianHead(person);
    expect(metaContent(head, "description")).toBe(buildMetaDescription(person));
    expect(metaContent(head, "og:title")).toBe("Lorde — Musicians NZ");
    expect(metaContent(head, "og:description")).toBe(buildMetaDescription(person));
    expect(metaContent(head, "og:url")).toBe("https://musicians.co.nz/musicians/lorde");
    expect(metaContent(head, "og:site_name")).toBe("Musicians NZ");
    expect(metaContent(head, "og:type")).toBe("profile");
    expect(metaContent(head, "og:image")).toBe(
      "https://musicians.co.nz/images/widened/commons/lorde.jpg",
    );
    expect(metaContent(head, "twitter:card")).toBe("summary_large_image");
    expect(metaContent(head, "twitter:image")).toBe(
      "https://musicians.co.nz/images/widened/commons/lorde.jpg",
    );
    expect(head.links).toEqual([
      { rel: "canonical", href: "https://musicians.co.nz/musicians/lorde" },
    ]);
  });

  it("uses music.band for groups and omits image tags when there is no image", () => {
    const head = buildMusicianHead({ ...band, image_url: null });
    expect(metaContent(head, "og:type")).toBe("music.band");
    expect(metaContent(head, "og:image")).toBeUndefined();
    expect(metaContent(head, "twitter:image")).toBeUndefined();
    expect(metaContent(head, "twitter:card")).toBe("summary");
  });

  it("includes JSON-LD in the head", () => {
    const head = buildMusicianHead(band);
    const ld = head.meta.find((t) => "script:ld+json" in t) as {
      "script:ld+json": Record<string, unknown>;
    };
    expect(ld["script:ld+json"]["@type"]).toBe("MusicGroup");
  });
});

describe("JSON-LD", () => {
  it("classifies bands and solo artists", () => {
    expect(classifyMusician(band).type).toBe("MusicGroup");
    expect(classifyMusician(person).type).toBe("Person");
    expect(
      classifyMusician({
        name: "Like a Storm",
        slug: "like-a-storm",
        bio_short:
          "Like a Storm, a hard rock band from Auckland led by the Brooks brothers, is known for heavy riffs.",
      }).type,
    ).toBe("MusicGroup");
    expect(
      classifyMusician({
        name: "Bang Bang Eche",
        slug: "bang-bang-eche",
        bio_short:
          "Bang! Bang! Eche! were a Christchurch alternative rock band active from 2007 to 2013.",
      }).type,
    ).toBe("MusicGroup");
    expect(
      classifyMusician({
        name: "Fazerdaze",
        slug: "fazerdaze",
        bio_short:
          "Fazerdaze is the dream pop project of Amelia Murray (born 1993), a singer from Wellington.",
      }).type,
    ).toBe("Person");
  });

  it("marks listings without usable signals as ambiguous", () => {
    const c = classifyMusician({ name: "Vayne", slug: "vayne", bio_short: null });
    expect(c.ambiguous).toBe(true);
  });

  it("emits MusicGroup with foundingLocation", () => {
    const ld = buildJsonLd(band);
    expect(ld["@context"]).toBe("https://schema.org");
    expect(ld["@type"]).toBe("MusicGroup");
    expect(ld["url"]).toBe("https://musicians.co.nz/musicians/crowded-house");
    expect(ld["genre"]).toEqual(["Rock", "Pop rock"]);
    expect(ld["foundingLocation"]).toEqual({
      "@type": "Place",
      name: "Melbourne, New Zealand",
      address: { "@type": "PostalAddress", addressLocality: "Melbourne", addressCountry: "NZ" },
    });
    expect(ld["image"]).toBe(band.image_url);
    expect(ld["sameAs"]).toBe(band.wikipedia_url);
  });

  it("emits Person with homeLocation and no duplicate city/region", () => {
    const ld = buildJsonLd(person);
    expect(ld["@type"]).toBe("Person");
    expect(ld["homeLocation"]).toMatchObject({ name: "Auckland, New Zealand" });
    expect(ld["foundingLocation"]).toBeUndefined();
    expect(ld["image"]).toBe("https://musicians.co.nz/images/widened/commons/lorde.jpg");
  });

  it("omits missing properties instead of emitting null or empty strings", () => {
    const ld = buildJsonLd({ name: "Nurture", slug: "nurture" });
    for (const key of ["genre", "image", "sameAs", "foundingLocation", "homeLocation"]) {
      expect(key in ld).toBe(false);
    }
    const walk = (value: unknown) => {
      if (value === null || value === "") throw new Error("empty value");
      if (Array.isArray(value)) value.forEach(walk);
      else if (typeof value === "object") Object.values(value as object).forEach(walk);
    };
    expect(() => walk(ld)).not.toThrow();
    expect(typeof ld["description"]).toBe("string");
  });
});

describe("alt text", () => {
  it("describes portraits with name, genre and origin", () => {
    expect(buildPortraitAlt(person)).toBe(
      "Portrait of Lorde, art pop artist from Auckland, New Zealand",
    );
    expect(buildPortraitAlt({ ...band, city: "Auckland", region: "Auckland" })).toBe(
      "Portrait of Crowded House, rock group from Auckland, New Zealand",
    );
  });

  it("falls back cleanly when genre and place are missing", () => {
    expect(buildPortraitAlt({ name: "KERI", slug: "keri" })).toMatch(
      /^Portrait of KERI, New Zealand .* from New Zealand$/,
    );
  });
});

describe("sitemap", () => {
  it("escapes XML special characters", () => {
    expect(escapeXml(`a&b<c>"d'e`)).toBe("a&amp;b&lt;c&gt;&quot;d&apos;e");
  });

  it("lists static pages and every profile once, sorted", () => {
    const xml = buildSitemapXml([
      { slug: "lorde", updated_at: "2026-12-20T20:13:19.275113+00:00" },
      { slug: "crowded-house" },
      { slug: "lorde" },
      { slug: "dr-kevorkian-and-the-suicide-machine" },
    ]);
    expect(xml.startsWith('<?xml version="1.0" encoding="UTF-8"?>')).toBe(true);
    expect(xml).toContain("<loc>https://musicians.co.nz/</loc>");
    expect(xml).toContain("<loc>https://musicians.co.nz/about</loc>");
    expect(xml.match(/<loc>https:\/\/musicians\.co\.nz\/musicians\/lorde<\/loc>/g)).toHaveLength(1);
    expect(xml).toContain("<lastmod>2026-12-20</lastmod>");
    expect(xml.indexOf("musicians/crowded-house")).toBeLessThan(xml.indexOf("musicians/lorde"));
    expect(xml).toContain("<loc>https://musicians.co.nz/submit</loc>");
    expect((xml.match(/<url>/g) ?? []).length).toBe(6);
  });

  it("ships a fallback list covering the directory", () => {
    expect(FALLBACK_SITEMAP_MUSICIANS.length).toBeGreaterThanOrEqual(443);
    const xml = buildSitemapXml(FALLBACK_SITEMAP_MUSICIANS);
    expect((xml.match(/<url>/g) ?? []).length).toBe(FALLBACK_SITEMAP_MUSICIANS.length + 3);
  });
});
