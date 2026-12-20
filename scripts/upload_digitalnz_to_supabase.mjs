#!/usr/bin/env node
/**
 * Upload approved DigitalNZ portraits from public/images/digitalnz/ to Supabase Storage.
 *
 * Reads reports/digitalnz_shortlist.json, uploads each file to the public bucket
 * `musician-portraits` under `digitalnz/<slug>.<ext>`, and writes the resulting public
 * CDN URLs to reports/digitalnz_supabase_urls.json.
 *
 * Env:  SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY   (never commit these)
 *       SUPABASE_PORTRAITS_BUCKET (optional, default "musician-portraits")
 *
 * Usage:
 *   node scripts/upload_digitalnz_to_supabase.mjs --dry-run   # no network, prints planned uploads
 *   node scripts/upload_digitalnz_to_supabase.mjs             # uploads (creates bucket if missing)
 */
import { readFile, writeFile } from "node:fs/promises";
import path from "node:path";
import { fileURLToPath } from "node:url";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");
const SHORTLIST = path.join(ROOT, "reports", "digitalnz_shortlist.json");
const OUT = path.join(ROOT, "reports", "digitalnz_supabase_urls.json");
const BUCKET = process.env.SUPABASE_PORTRAITS_BUCKET || "musician-portraits";
const dryRun = process.argv.includes("--dry-run");

const MIME = { ".jpg": "image/jpeg", ".jpeg": "image/jpeg", ".png": "image/png", ".webp": "image/webp" };

const shortlist = JSON.parse(await readFile(SHORTLIST, "utf8"));
const items = shortlist.approved ?? [];
if (items.length === 0) {
  console.error("No approved images in reports/digitalnz_shortlist.json");
  process.exit(1);
}

const base = (process.env.SUPABASE_URL || "https://<project-ref>.supabase.co").replace(/\/+$/, "");
const key = process.env.SUPABASE_SERVICE_ROLE_KEY;

const plan = items.map((item) => {
  const local = item.public_path.replace(/^\//, "");
  const ext = path.extname(local).toLowerCase();
  const objectPath = `digitalnz/${item.slug}${ext}`;
  return {
    slug: item.slug,
    artist: item.artist,
    local_file: path.join(ROOT, "public", local),
    object_path: objectPath,
    content_type: MIME[ext] || "application/octet-stream",
    public_url: `${base}/storage/v1/object/public/${BUCKET}/${objectPath}`,
  };
});

if (dryRun) {
  console.log(`DRY RUN: would upload ${plan.length} file(s) to bucket "${BUCKET}" at ${base}`);
  for (const p of plan) console.log(`  ${path.relative(ROOT, p.local_file)} -> ${p.object_path}\n      ${p.public_url}`);
  process.exit(0);
}

if (!process.env.SUPABASE_URL || !key) {
  console.error("Set SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY (or use --dry-run).");
  process.exit(1);
}

const auth = { Authorization: `Bearer ${key}`, apikey: key };

async function ensureBucket() {
  const res = await fetch(`${base}/storage/v1/bucket`, {
    method: "POST",
    headers: { ...auth, "Content-Type": "application/json" },
    body: JSON.stringify({ id: BUCKET, name: BUCKET, public: true }),
  });
  if (res.ok) return console.log(`Created public bucket "${BUCKET}"`);
  const text = await res.text();
  if (res.status === 409 || /already exists|Duplicate/i.test(text)) return console.log(`Bucket "${BUCKET}" exists`);
  throw new Error(`Could not ensure bucket: HTTP ${res.status} ${text}`);
}

await ensureBucket();
const results = [];
for (const p of plan) {
  const body = await readFile(p.local_file);
  const res = await fetch(`${base}/storage/v1/object/${BUCKET}/${p.object_path}`, {
    method: "POST",
    headers: { ...auth, "Content-Type": p.content_type, "x-upsert": "true", "cache-control": "public, max-age=31536000" },
    body,
  });
  const ok = res.ok;
  if (!ok) console.error(`FAILED ${p.slug}: HTTP ${res.status} ${await res.text()}`);
  else console.log(`Uploaded ${p.slug} -> ${p.public_url}`);
  results.push({ slug: p.slug, artist: p.artist, object_path: p.object_path, public_url: p.public_url, uploaded: ok });
}
await writeFile(OUT, JSON.stringify({ bucket: BUCKET, generated_at: new Date().toISOString(), results }, null, 2) + "\n");
console.log(`Wrote ${path.relative(ROOT, OUT)}`);
if (results.some((r) => !r.uploaded)) process.exit(1);
