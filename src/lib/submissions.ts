import { z } from "zod";

import { supabase } from "@/integrations/supabase/client";

export const SUBMISSION_BUCKET = "submission-images";
export const MAX_IMAGE_BYTES = 5 * 1024 * 1024;
export const BIO_MAX = 2000;

/** Accepted photo types and the file extension each is stored under. */
const IMAGE_EXTENSIONS: Record<string, string> = {
  "image/jpeg": "jpg",
  "image/png": "png",
  "image/webp": "webp",
};
export const IMAGE_ACCEPT = Object.keys(IMAGE_EXTENSIONS).join(",");

export const submissionSchema = z.object({
  name: z
    .string()
    .trim()
    .min(1, "Enter the name of the act or musician.")
    .max(120, "Name must be 120 characters or fewer."),
  genre: z.string().trim().max(80, "Genre must be 80 characters or fewer."),
  location: z.string().trim().max(120, "Location must be 120 characters or fewer."),
  bio: z
    .string()
    .trim()
    .min(1, "Write a short bio.")
    .max(BIO_MAX, `Bio must be ${BIO_MAX} characters or fewer.`),
});

export type SubmissionInput = z.infer<typeof submissionSchema>;

/** Why a chosen photo cannot be used, or null when it is fine. */
export function imageProblem(file: { type: string; size: number }): string | null {
  if (!IMAGE_EXTENSIONS[file.type]) return "Choose a JPG, PNG or WebP image.";
  if (file.size > MAX_IMAGE_BYTES) return "The photo must be 5 MB or smaller.";
  return null;
}

/**
 * Saves a public submission for review. Visitors may only add rows and files:
 * nothing is read back, so the row id and the photo's storage path are built here.
 * Returns the new submission's id.
 */
export async function submitListing(input: SubmissionInput, image: File | null): Promise<string> {
  const values = submissionSchema.parse(input);
  const id = crypto.randomUUID();
  let imagePath: string | null = null;

  if (image) {
    const extension = IMAGE_EXTENSIONS[image.type];
    const problem = imageProblem(image);
    if (problem || !extension) throw new Error(problem ?? "Choose a JPG, PNG or WebP image.");
    imagePath = `${crypto.randomUUID()}.${extension}`;
    const { error } = await supabase.storage
      .from(SUBMISSION_BUCKET)
      .upload(imagePath, image, { contentType: image.type, upsert: false });
    if (error) throw new Error("The photo could not be uploaded. Please try again.");
  }

  const { error } = await supabase.from("musician_submissions").insert({
    id,
    name: values.name,
    genre: values.genre || null,
    location: values.location || null,
    bio: values.bio,
    image_url: imagePath,
  });
  if (error) throw new Error("Your submission could not be sent. Please try again.");
  return id;
}
