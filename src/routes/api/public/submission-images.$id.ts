import { createFileRoute } from "@tanstack/react-router";
import { z } from "zod";

const PRIVATE_BUCKET = "submission-images";

function notFoundResponse(): Response {
  return new Response("Not found", { status: 404 });
}

function imageContentType(path: string, detected: string): string {
  if (detected.startsWith("image/")) return detected;
  if (path.endsWith(".png")) return "image/png";
  if (path.endsWith(".webp")) return "image/webp";
  return "image/jpeg";
}

/**
 * Serves a submitted photo only when both of these are true:
 * the submission was approved, and a published listing points at this URL.
 * Pending, rejected, orphaned and unknown submissions all get the same 404.
 */
export const Route = createFileRoute("/api/public/submission-images/$id")({
  server: {
    handlers: {
      GET: async ({ params }) => {
        const parsed = z.uuid().safeParse(params.id);
        if (!parsed.success) return notFoundResponse();

        const { supabaseAdmin } = await import("@/integrations/supabase/client.server");
        const publicPath = `/api/public/submission-images/${parsed.data}`;
        const [listing, submission] = await Promise.all([
          supabaseAdmin.from("musicians").select("id").eq("image_url", publicPath).maybeSingle(),
          supabaseAdmin
            .from("musician_submissions")
            .select("image_url")
            .eq("id", parsed.data)
            .eq("status", "approved")
            .maybeSingle(),
        ]);

        if (listing.error || submission.error) {
          return new Response("Image unavailable", { status: 502 });
        }
        if (!listing.data || !submission.data?.image_url) return notFoundResponse();

        const { data: file, error } = await supabaseAdmin.storage
          .from(PRIVATE_BUCKET)
          .download(submission.data.image_url);
        if (error || !file) return notFoundResponse();

        return new Response(file, {
          headers: {
            "Cache-Control": "public, max-age=3600",
            "Content-Type": imageContentType(submission.data.image_url, file.type),
            "Content-Length": String(file.size),
            "Content-Disposition": "inline",
            "X-Content-Type-Options": "nosniff",
          },
        });
      },
    },
  },
});
