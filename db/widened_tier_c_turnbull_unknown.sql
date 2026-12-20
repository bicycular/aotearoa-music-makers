-- Widened image pool for public.musicians: Tier C - Alexander Turnbull Library / Evening Post, rights unknown (higher risk)
-- Self-hosted portraits served from public/images/widened/.
-- NOT yet applied to the database.
--
-- Option A (public/ folder, default below): image_url = '/images/widened/<tier>/<slug>.jpg'
-- Option B (Supabase Storage, bucket musician-portraits): use the commented Storage URL
--   shown above each image_url instead.
-- Every UPDATE only fills empty image slots; existing portraits are never overwritten.

BEGIN;

-- Tier C - Alexander Turnbull Library / Evening Post, rights unknown (higher risk)
-- 10 portraits.

-- Andrew Fagan | 473x700 | Clear stage portrait of Andrew Fagan in costume at the 1985 NZ Music Awards.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/andrew-fagan.jpg'
  image_url = '/images/widened/turnbull/andrew-fagan.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22305593'
WHERE slug = 'andrew-fagan'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Blerta | 700x451 | Blerta group portrait; faces clear.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/blerta.jpg'
  image_url = '/images/widened/turnbull/blerta.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22860817'
WHERE slug = 'blerta'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Don Richardson | 539x700 | Don Richardson rehearsing at a music stand; face visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/don-richardson.jpg'
  image_url = '/images/widened/turnbull/don-richardson.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22842907'
WHERE slug = 'don-richardson'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Frankie Stevens | 609x700 | Studio portrait of Frankie Stevens standing.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/frankie-stevens.jpg'
  image_url = '/images/widened/turnbull/frankie-stevens.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/23123086'
WHERE slug = 'frankie-stevens'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- House of Downtown | 700x525 | Live performance, singer at microphone. Rights say Unknown but name copyright holder Czeslaw Ian Jones; no explicit permission sentence.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/house-of-downtown.jpg'
  image_url = '/images/widened/turnbull/house-of-downtown.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/45806071'
WHERE slug = 'house-of-downtown'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- John Christopher Bradshaw | 501x700 | Portrait of Dr John Christopher Bradshaw in academic dress.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/john-christopher-bradshaw.jpg'
  image_url = '/images/widened/turnbull/john-christopher-bradshaw.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/23008603'
WHERE slug = 'john-christopher-bradshaw'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Oscar Natzka | 513x700 | Oscar Natzka standing beside a piano.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/oscar-natzka.jpg'
  image_url = '/images/widened/turnbull/oscar-natzka.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/23074454'
WHERE slug = 'oscar-natzka'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Prince Tui Teka | 545x700 | Head-and-shoulders portrait of Prince Tui Teka.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/prince-tui-teka.jpg'
  image_url = '/images/widened/turnbull/prince-tui-teka.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22781288'
WHERE slug = 'prince-tui-teka'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Suburban Reptiles | 700x473 | Suburban Reptiles group photo; members visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/suburban-reptiles.jpg'
  image_url = '/images/widened/turnbull/suburban-reptiles.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22366767'
WHERE slug = 'suburban-reptiles'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Chicks | 469x700 | Autographed portrait of the singing duo The Chicks.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/turnbull/the-chicks.jpg'
  image_url = '/images/widened/turnbull/the-chicks.jpg',
  image_license = 'Unknown (copyright status unknown); credit: Alexander Turnbull Library',
  image_source_url = 'http://natlib.govt.nz/records/22688574'
WHERE slug = 'the-chicks'
  AND (image_url IS NULL OR btrim(image_url) = '');

COMMIT;
