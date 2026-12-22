import { describe, expect, it } from "vitest";

import { featuredLyricAttribution, getFeaturedLyric } from "@/lib/featured-lyrics";

describe("getFeaturedLyric", () => {
  it("returns the Home Brew lyric for the home-brew slug", () => {
    const lyric = getFeaturedLyric("home-brew");
    expect(lyric).toBeDefined();
    expect(lyric?.quote).toBe(
      "Lennon loved Yoko, my parents love coco, so if you love speed like Joe Rokocoko",
    );
    expect(lyric?.song).toBeUndefined();
    expect(lyric?.year).toBeUndefined();
  });

  it("returns undefined for other slugs and missing slugs", () => {
    for (const slug of ["homebrew", "the-beths", "crowded-house", "toString", ""]) {
      expect(getFeaturedLyric(slug)).toBeUndefined();
    }
    expect(getFeaturedLyric(undefined)).toBeUndefined();
    expect(getFeaturedLyric(null)).toBeUndefined();
  });

  it("builds the attribution with and without song details", () => {
    expect(featuredLyricAttribution("Home Brew", { quote: "x" })).toBe("— Home Brew");
    expect(featuredLyricAttribution("Home Brew", { quote: "x", song: "Song", year: 2008 })).toBe(
      '— Home Brew, "Song" (2008)',
    );
  });
});
