import { createFileRoute } from "@tanstack/react-router";

import { supabase } from "@/integrations/supabase/client";
import { buildSitemapXml } from "@/lib/seo";
import { FALLBACK_SITEMAP_MUSICIANS } from "@/lib/sitemap-fallback";

const PAGE_SIZE = 1000;

async function fetchSitemapRows(): Promise<Array<{ slug: string; updated_at: string | null }>> {
  const rows: Array<{ slug: string; updated_at: string | null }> = [];
  for (;;) {
    const { data, error } = await supabase
      .from("musicians")
      .select("slug, updated_at")
      .order("slug", { ascending: true })
      .range(rows.length, rows.length + PAGE_SIZE - 1);
    if (error) throw new Error(error.message);
    rows.push(...data);
    if (data.length < PAGE_SIZE) return rows;
  }
}

async function sitemapResponse(): Promise<Response> {
  let rows: Array<{ slug: string; updated_at: string | null }> = [];
  let live = true;
  try {
    rows = await fetchSitemapRows();
  } catch (error) {
    console.error("[sitemap] Falling back to the bundled slug list:", error);
  }
  if (rows.length === 0) {
    live = false;
    rows = FALLBACK_SITEMAP_MUSICIANS;
  }
  return new Response(buildSitemapXml(rows), {
    status: 200,
    headers: {
      "content-type": "application/xml; charset=utf-8",
      // Live data can be cached briefly at the edge; the fallback should not be cached for long.
      "cache-control": live ? "public, max-age=3600" : "public, max-age=300",
      "x-sitemap-source": live ? "database" : "fallback",
    },
  });
}

export const Route = createFileRoute("/sitemap.xml")({
  server: {
    handlers: {
      GET: () => sitemapResponse(),
      HEAD: async () => {
        const response = await sitemapResponse();
        return new Response(null, { status: response.status, headers: response.headers });
      },
    },
  },
});
