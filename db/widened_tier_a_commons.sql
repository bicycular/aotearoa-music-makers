-- Widened image pool for public.musicians: Tier A - Wikimedia Commons PD / CC0 / CC BY / CC BY-SA (low risk)
-- Self-hosted portraits served from public/images/widened/.
-- NOT yet applied to the database.
--
-- Option A (public/ folder, default below): image_url = '/images/widened/<tier>/<slug>.jpg'
-- Option B (Supabase Storage, bucket musician-portraits): use the commented Storage URL
--   shown above each image_url instead.
-- Every UPDATE only fills empty image slots; existing portraits are never overwritten.

BEGIN;

-- Tier A - Wikimedia Commons PD / CC0 / CC BY / CC BY-SA (low risk)
-- 9 portraits.

-- Balu Brigada | 3024x4032 | Concert shot of Balu Brigada; performers on stage, faces partly lit.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/balu-brigada.jpg'
  image_url = '/images/widened/commons/balu-brigada.jpg',
  image_license = 'CC BY-SA 4.0; credit: Gabybilo',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Concert_balu_brigada_Montr%C3%A9al.jpg'
WHERE slug = 'balu-brigada'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Blam Blam Blam | 1510x1274 | Don McGlashan, Blam Blam Blam member, with tuba. Member portrait, not the full band.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/blam-blam-blam.jpg'
  image_url = '/images/widened/commons/blam-blam-blam.jpg',
  image_license = 'CC BY 2.0; credit: Mark from Auckland, New Zealand',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Don_McGlashan_Kings_Arms_Tavern_2007.jpg'
WHERE slug = 'blam-blam-blam'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- David Kilgour | 400x470 | David Kilgour playing guitar on stage.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/david-kilgour.jpg'
  image_url = '/images/widened/commons/david-kilgour.jpg',
  image_license = 'Public domain; credit: Eislerg',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Kilgour.JPG'
WHERE slug = 'david-kilgour'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Jan Hellriegel | 3648x2736 | Jan Hellriegel singing on stage; face visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/jan-hellriegel.jpg'
  image_url = '/images/widened/commons/jan-hellriegel.jpg',
  image_license = 'CC BY-SA 3.0; credit: Interestedpartynz',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:JanHellriegel.jpg'
WHERE slug = 'jan-hellriegel'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Sir Howard Morrison | 677x927 | Strong portrait of Howard Morrison at the Station Hotel, 1971.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/sir-howard-morrison.jpg'
  image_url = '/images/widened/commons/sir-howard-morrison.jpg',
  image_license = 'CC BY 4.0; credit: Rykenberg Photography',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Howard_Morrison_at_the_Station_Hotel,_1971_(cropped).jpg'
WHERE slug = 'sir-howard-morrison'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Space Waltz | 1426x1902 | Crop titled Alastair Riddell (Space Waltz). A second person is partly visible at the left edge.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/space-waltz.jpg'
  image_url = '/images/widened/commons/space-waltz.jpg',
  image_license = 'CC BY-SA 4.0; credit: Muzilon',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Alastair_Riddell_(cropped).jpg'
WHERE slug = 'space-waltz'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Mutton Birds | 2730x2903 | Close stage shot of a Mutton Birds guitarist (David Long).
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/the-mutton-birds.jpg'
  image_url = '/images/widened/commons/the-mutton-birds.jpg',
  image_license = 'CC BY-SA 2.0; credit: Wendy Collings from Wellington, New Zealand',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Mutton_Birds_096_(51480685918).jpg'
WHERE slug = 'the-mutton-birds'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Warratahs | 1407x1440 | Barry Saunders of The Warratahs singing and playing guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/the-warratahs.jpg'
  image_url = '/images/widened/commons/the-warratahs.jpg',
  image_license = 'CC BY-SA 2.0; credit: Wendy Collings from Wellington, New Zealand',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Warratahs_011_(51486770407).jpg'
WHERE slug = 'the-warratahs'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Villainy | 3142x2248 | Villainy member on stage, arms raised.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/commons/villainy.jpg'
  image_url = '/images/widened/commons/villainy.jpg',
  image_license = 'CC BY-SA 2.0; credit: Wendy Collings from Wellington, New Zealand',
  image_source_url = 'https://commons.wikimedia.org/wiki/File:Villainy_332_(51499175658).jpg'
WHERE slug = 'villainy'
  AND (image_url IS NULL OR btrim(image_url) = '');

COMMIT;
