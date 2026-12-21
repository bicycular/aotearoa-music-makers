import { describe, expect, it } from "vitest";

import { BIO_MAX, MAX_IMAGE_BYTES, imageProblem, submissionSchema } from "@/lib/submissions";

const valid = { name: " The Tall Dwarfs ", genre: "", location: "", bio: "Lo-fi duo." };

describe("public submissions", () => {
  it("needs a name and a bio; genre and location are optional", () => {
    expect(submissionSchema.parse(valid)).toEqual({
      name: "The Tall Dwarfs",
      genre: "",
      location: "",
      bio: "Lo-fi duo.",
    });
    expect(submissionSchema.safeParse({ ...valid, name: "   " }).success).toBe(false);
    expect(submissionSchema.safeParse({ ...valid, bio: "" }).success).toBe(false);
  });

  it("limits the bio length", () => {
    expect(submissionSchema.safeParse({ ...valid, bio: "a".repeat(BIO_MAX) }).success).toBe(true);
    expect(submissionSchema.safeParse({ ...valid, bio: "a".repeat(BIO_MAX + 1) }).success).toBe(false);
  });

  it("accepts JPG, PNG and WebP photos up to 5 MB only", () => {
    expect(imageProblem({ type: "image/jpeg", size: MAX_IMAGE_BYTES })).toBeNull();
    expect(imageProblem({ type: "image/webp", size: 1000 })).toBeNull();
    expect(imageProblem({ type: "image/gif", size: 1000 })).not.toBeNull();
    expect(imageProblem({ type: "image/png", size: MAX_IMAGE_BYTES + 1 })).not.toBeNull();
  });
});
