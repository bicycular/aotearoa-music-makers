import { notifyOwner } from "@lovable.dev/email-js";
import { createServerFn } from "@tanstack/react-start";
import { z } from "zod";

const RECENT_MS = 10 * 60 * 1000;

/**
 * Emails the project's owner about one stored, still-pending submission.
 * The details come from the saved row, never from the caller, and repeat
 * calls for the same submission send a single email.
 */
export const notifyOfSubmission = createServerFn({ method: "POST" })
  .inputValidator((input) => z.object({ id: z.uuid() }).parse(input))
  .handler(async ({ data }) => {
    const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
    const { data: row } = await supabaseAdmin
      .from("musician_submissions")
      .select("id, name, genre, location, bio, image_url, created_at")
      .eq("id", data.id)
      .eq("status", "pending")
      .maybeSingle();
    if (!row || Date.now() - Date.parse(row.created_at) > RECENT_MS) return { ok: true };

    await notifyOwner(
      {
        subject: "New Musicians NZ submission to review",
        text: [
          `Name: ${row.name}`,
          `Genre: ${row.genre ?? "not given"}`,
          `Location: ${row.location ?? "not given"}`,
          `Photo: ${row.image_url ? "included" : "none"}`,
          "",
          row.bio,
        ].join("\n"),
      },
      { apiKey: process.env["LOVABLE_API_KEY"], idempotencyKey: `submission-${row.id}` },
    );
    return { ok: true };
  });
