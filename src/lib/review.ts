/**
 * Pure helpers for turning a public submission into a directory listing.
 * Kept free of database and browser access so the rules can be tested directly.
 */

/** ASCII, URL-safe listing slug, matching the musicians.slug check constraint. */
export function slugify(name: string): string {
  return name
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/&/g, " and ")
    .replace(/['’]/g, "")
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
}

/** The first free slug: base, then base-2, base-3, and so on. */
export function uniqueSlug(base: string, taken: ReadonlySet<string>): string {
  if (!taken.has(base)) return base;
  let suffix = 2;
  while (taken.has(`${base}-${suffix}`)) suffix += 1;
  return `${base}-${suffix}`;
}

/** "Wellington, Wellington Region" becomes city "Wellington" and region "Wellington Region". */
export function splitLocation(location: string | null): {
  city: string | null;
  region: string | null;
} {
  const [city, ...rest] = (location ?? "").split(",");
  const trimmedCity = city?.trim() ?? "";
  const trimmedRegion = rest.join(",").trim();
  return { city: trimmedCity || null, region: trimmedRegion || null };
}

export const SUBMITTED_PHOTO_LICENSE = "Submitted photo";

/**
 * A submitted photo becomes visible through this URL only after approval and
 * publication. The original file stays in the private submission bucket.
 */
export function submittedPhotoUrl(submissionId: string, imagePath: string | null): string | null {
  return imagePath ? `/api/public/submission-images/${submissionId}` : null;
}
