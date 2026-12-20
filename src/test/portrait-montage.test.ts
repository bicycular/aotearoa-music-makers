import { describe, expect, it } from "vitest";
import { canUseInMontage, selectMontage, type MusicianPortrait } from "@/lib/musicians";

const portrait = (slug: string, license = "CC BY-SA 4.0"): MusicianPortrait => ({
  slug, name: slug, image_url: `/images/${slug}.jpg`, image_license: license,
  image_source_url: `https://commons.wikimedia.org/wiki/File:${slug}.jpg`,
});

describe("homepage montage", () => {
  it("uses existing portraits with clear remix-friendly rights", () => {
    expect(canUseInMontage(portrait("one"))).toBe(true);
    expect(canUseInMontage(portrait("one", "Public domain"))).toBe(true);
    for (const license of ["Unknown", "CC BY-NC 2.0", "CC BY-ND 4.0", "All rights reserved", ""]) {
      expect(canUseInMontage(portrait("one", license))).toBe(false);
    }
    expect(canUseInMontage({ ...portrait("one"), image_url: null })).toBe(false);
  });
  it("selects a fresh unique mix without changing the supplied portraits", () => {
    const pool = Array.from({ length: 20 }, (_, i) => portrait(String(i)));
    const before = [...pool];
    const first = selectMontage([...pool, pool[0]!], 12, () => 0);
    const second = selectMontage(pool, 12, () => 0.9);
    expect(first).toHaveLength(12);
    expect(new Set(first.map((p) => p.slug)).size).toBe(12);
    expect(first).not.toEqual(second);
    expect(pool).toEqual(before);
    expect(selectMontage([])).toEqual([]);
  });
});