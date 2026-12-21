import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

import { requireSupabaseAuth } from "@/integrations/supabase/auth-middleware";

import {
  SUBMITTED_PHOTO_LICENSE,
  slugify,
  splitLocation,
  submittedPhotoUrl,
  uniqueSlug,
} from "./review";

const REVIEW_ERROR = "You need reviewer access to do that.";

export type ReviewSubmission = {
  id: string;
  name: string;
  genre: string | null;
  location: string | null;
  bio: string;
  status: string;
  created_at: string;
  /** A short-lived link to the submitted photo, or null when none was sent. */
  imageUrl: string | null;
};

/**
 * Every submission with a fresh link to its photo. Only accounts holding the
 * administrator role get past the first check; the photo bucket is private, so
 * the link is minted here rather than stored on the row. A signed-in account
 * without the role gets an empty list rather than an error, so the page can
 * explain the situation instead of crashing.
 */
export type ReviewList = { allowed: boolean; submissions: ReviewSubmission[] };

export const listSubmissions = createServerFn({ method: "GET" })
  .middleware([requireSupabaseAuth])
  .handler(async ({ context }): Promise<ReviewList> => {
    const { data: isAdmin, error: roleError } = await context.supabase.rpc("has_role", {
      _user_id: context.userId,
      _role: "admin",
    });
    if (roleError || !isAdmin) return { allowed: false, submissions: [] };

    const { data, error } = await context.supabase
      .from("musician_submissions")
      .select("id, name, genre, location, bio, image_url, status, created_at")
      .order("created_at", { ascending: false });
    if (error) throw new Error("Submissions could not be loaded.");

    const submissions = await Promise.all(
      (data ?? []).map(async (row) => {
        let imageUrl: string | null = null;
        if (row.image_url) {
          const { data: signed } = await context.supabase.storage
            .from("submission-images")
            .createSignedUrl(row.image_url, 600);
          imageUrl = signed?.signedUrl ?? null;
        }
        return { ...row, imageUrl };
      }),
    );
    return { allowed: true, submissions };
  });

/** Publishes one pending submission as a directory listing and marks it approved. */
export const approveSubmission = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((input) => z.object({ id: z.uuid() }).parse(input))
  .handler(async ({ data, context }) => {
    const { data: isAdmin, error: roleError } = await context.supabase.rpc("has_role", {
      _user_id: context.userId,
      _role: "admin",
    });
    if (roleError || !isAdmin) throw new Error(REVIEW_ERROR);

    const { data: row, error: readError } = await context.supabase
      .from("musician_submissions")
      .select("id, name, genre, location, bio, image_url, status")
      .eq("id", data.id)
      .maybeSingle();
    if (readError || !row) throw new Error("That submission is no longer here.");
    if (row.status !== "pending") throw new Error("That submission has already been reviewed.");

    const base = slugify(row.name) || `musician-${row.id.slice(0, 8)}`;
    const candidates = [base, ...Array.from({ length: 9 }, (_, i) => `${base}-${i + 2}`)];
    const { data: taken } = await context.supabase.from("musicians").select("slug").in("slug", candidates);
    const slug = uniqueSlug(base, new Set((taken ?? []).map((entry) => entry.slug)));

    const { city, region } = splitLocation(row.location);
    const imageUrl = submittedPhotoUrl(row.id, row.image_url);
    const { error: insertError } = await context.supabase.from("musicians").insert({
      name: row.name,
      slug,
      genre: row.genre,
      city,
      region,
      bio_short: row.bio,
      image_url: imageUrl,
      image_license: imageUrl ? SUBMITTED_PHOTO_LICENSE : null,
      active: true,
    });
    if (insertError) throw new Error("The listing could not be added. Please try again.");

    const { error: updateError } = await context.supabase
      .from("musician_submissions")
      .update({ status: "approved" })
      .eq("id", data.id);
    if (updateError) {
      throw new Error("The listing was added, but the submission could not be marked approved.");
    }

    return { slug };
  });

/** Turns one pending submission down without adding it to the directory. */
export const rejectSubmission = createServerFn({ method: "POST" })
  .middleware([requireSupabaseAuth])
  .inputValidator((input) => z.object({ id: z.uuid() }).parse(input))
  .handler(async ({ data, context }) => {
    const { data: isAdmin, error: roleError } = await context.supabase.rpc("has_role", {
      _user_id: context.userId,
      _role: "admin",
    });
    if (roleError || !isAdmin) throw new Error(REVIEW_ERROR);

    const { error } = await context.supabase
      .from("musician_submissions")
      .update({ status: "rejected" })
      .eq("id", data.id)
      .eq("status", "pending");
    if (error) throw new Error("The submission could not be rejected. Please try again.");

    return { ok: true };
  });
