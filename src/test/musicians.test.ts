import { describe, expect, it } from "vitest";

import { DIGITS, groupByLetter, letterOf, matchesQuery, sortKey } from "@/lib/musicians";

const item = (name: string, extra: Partial<{ genre: string; city: string; region: string }> = {}) => ({
  name,
  slug: name,
  genre: extra.genre ?? null,
  city: extra.city ?? null,
  region: extra.region ?? null,
});

describe("directory ordering", () => {
  it("files names under their letter, ignoring a leading The and accents", () => {
    expect(letterOf("The Clean")).toBe("C");
    expect(letterOf("Pātea Māori Club")).toBe("P");
    expect(letterOf("Th' Dudes")).toBe("T");
    expect(letterOf("The 3Ds")).toBe(DIGITS);
    expect(letterOf("48May")).toBe(DIGITS);
    expect(sortKey("The Āhua")).toBe("ahua");
  });

  it("groups alphabetically with numbers first", () => {
    const groups = groupByLetter([item("Zed"), item("The Bats"), item("8 Foot Sativa"), item("Bic Runga")]);
    expect(groups.map((g) => g.letter)).toEqual([DIGITS, "B", "Z"]);
    expect(groups[1]?.items.map((m) => m.name)).toEqual(["The Bats", "Bic Runga"]);
  });
});

describe("directory search", () => {
  it("matches without macrons and across name, genre and place", () => {
    expect(matchesQuery(item("Pātea Māori Club"), "patea maori")).toBe(true);
    expect(matchesQuery(item("Lorde", { genre: "Pop", city: "Auckland" }), "auckland pop")).toBe(true);
    expect(matchesQuery(item("Lorde"), "dunedin")).toBe(false);
    expect(matchesQuery(item("Lorde"), "  ")).toBe(true);
  });
});
