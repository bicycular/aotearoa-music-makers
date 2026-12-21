import { describe, expect, it } from "vitest";

import { slugify, splitLocation, submittedPhotoUrl, uniqueSlug } from "@/lib/review";

describe("turning a submission into a listing", () => {
  it("makes an ASCII slug the database will accept", () => {
    expect(slugify("The Māori Toriwa")).toBe("the-maori-toriwa");
    expect(slugify("  Sloane Rangers!  ")).toBe("sloane-rangers");
    expect(slugify("Berm & The Spacific")).toBe("berm-and-the-spacific");
    expect(slugify("O'Brien")).toBe("obrien");
    expect(slugify("100%")).toBe("100");
  });

  it("never reuses a slug already in the directory", () => {
    const taken = new Set(["berm", "berm-2"]);
    expect(uniqueSlug("berm", taken)).toBe("berm-3");
    expect(uniqueSlug("new-act", taken)).toBe("new-act");
  });

  it("splits a location into city and region", () => {
    expect(splitLocation("Wellington, Wellington Region")).toEqual({
      city: "Wellington",
      region: "Wellington Region",
    });
    expect(splitLocation("Dunedin")).toEqual({ city: "Dunedin", region: null });
    expect(splitLocation(null)).toEqual({ city: null, region: null });
  });

  it("attaches a submitted photo only when one was sent", () => {
    expect(submittedPhotoUrl("submission-123", "photo.jpg")).toBe(
      "/api/public/submission-images/submission-123",
    );
    expect(submittedPhotoUrl("submission-123", null)).toBeNull();
  });
});
