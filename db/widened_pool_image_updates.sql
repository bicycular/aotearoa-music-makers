-- Widened image pool for public.musicians: all 51 approved portraits across Tiers A, B and C
-- Self-hosted portraits served from public/images/widened/.
-- NOT yet applied to the database.
--
-- Option A (public/ folder, default below): image_url = '/images/widened/<tier>/<slug>.jpg'
-- Option B (Supabase Storage, bucket musician-portraits): use the commented Storage URL
--   shown above each image_url instead.
-- Every UPDATE only fills empty image slots; existing portraits are never overwritten.

BEGIN;


-- ============================================================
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


-- ============================================================
-- Tier B - DigitalNZ partners + Openverse/Flickr CC BY-NC / CC BY-NC-SA / CC BY-NC-ND (moderate risk: non-commercial licences)
-- 32 portraits.

-- Aaradhna | 1024x682 | Aaradhna singing into a microphone.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/aaradhna.jpg'
  image_url = '/images/widened/cc-nc/aaradhna.jpg',
  image_license = 'CC BY-NC-SA 2.0; credit: Next2Shine',
  image_source_url = 'https://www.flickr.com/photos/30769273@N02/8751366106'
WHERE slug = 'aaradhna'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Antagonist A.D. | 372x500 | Antagonist A.D. performer on stage, face visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/antagonist-ad.jpg'
  image_url = '/images/widened/cc-nc/antagonist-ad.jpg',
  image_license = 'CC BY-NC 2.0; credit: Marms RTT',
  image_source_url = 'https://www.flickr.com/photos/28942716@N08/3259297877'
WHERE slug = 'antagonist-ad'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Ardijah | 999x718 | Greyscale portrait of vocalist Betty Ann Monga of Ardijah.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/ardijah.jpg'
  image_url = '/images/widened/cc-nc/ardijah.jpg',
  image_license = 'CC BY-NC; credit: Upper Hutt City Library',
  image_source_url = 'http://uhcl.recollect.co.nz/nodes/view/24649'
WHERE slug = 'ardijah'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Bird Nest Roys | 1023x684 | Bird Nest Roys on stage; band members visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/bird-nest-roys.jpg'
  image_url = '/images/widened/cc-nc/bird-nest-roys.jpg',
  image_license = 'CC BY-NC-ND 2.0; credit: peteraagaard',
  image_source_url = 'https://www.flickr.com/photos/145650172@N06/31935966986'
WHERE slug = 'bird-nest-roys'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Bressa Creeting Cake | 1024x681 | Bressa Creeting Cake performing.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/bressa-creeting-cake.jpg'
  image_url = '/images/widened/cc-nc/bressa-creeting-cake.jpg',
  image_license = 'CC BY-NC 2.0; credit: petra jane live archive',
  image_source_url = 'https://www.flickr.com/photos/144689582@N06/52228873304'
WHERE slug = 'bressa-creeting-cake'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Bunny Walters | 1000x1003 | Portrait of Bunny Walters outdoors, arms folded.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/bunny-walters.jpg'
  image_url = '/images/widened/cc-nc/bunny-walters.jpg',
  image_license = 'CC BY-NC; credit: Bay of Plenty Times',
  image_source_url = 'https://paekoroki.tauranga.govt.nz/nodes/view/94123'
WHERE slug = 'bunny-walters'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Craig Scott | 1400x927 | Craig Scott performing at the Mayfair Hotel.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/craig-scott.jpg'
  image_url = '/images/widened/cc-nc/craig-scott.jpg',
  image_license = 'CC BY-NC; credit: Hawke''s Bay Knowledge Bank',
  image_source_url = 'https://www.knowledgebank.org.nz/still_image/craig-scott-at-mayfair-hotel/'
WHERE slug = 'craig-scott'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- George D. Henderson | 1024x681 | George D. Henderson singing and playing guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/george-d-henderson.jpg'
  image_url = '/images/widened/cc-nc/george-d-henderson.jpg',
  image_license = 'CC BY-NC 2.0; credit: petra jane live archive',
  image_source_url = 'https://www.flickr.com/photos/144689582@N06/52217853295'
WHERE slug = 'george-d-henderson'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Goodshirt | 1023x681 | Goodshirt musician playing guitar on stage.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/goodshirt.jpg'
  image_url = '/images/widened/cc-nc/goodshirt.jpg',
  image_license = 'CC BY-NC 2.0; credit: petra jane live archive',
  image_source_url = 'https://www.flickr.com/photos/144689582@N06/52403798644'
WHERE slug = 'goodshirt'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Herriot Row | 1024x682 | Herriot Row musician with guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/herriot-row.jpg'
  image_url = '/images/widened/cc-nc/herriot-row.jpg',
  image_license = 'CC BY-NC 2.0; credit: petra jane live archive',
  image_source_url = 'https://www.flickr.com/photos/144689582@N06/52258358300'
WHERE slug = 'herriot-row'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Hogsnort Rupert | 1400x941 | Hogsnort Rupert band on stage.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/hogsnort-rupert.jpg'
  image_url = '/images/widened/cc-nc/hogsnort-rupert.jpg',
  image_license = 'CC BY-NC; credit: Hawke''s Bay Knowledge Bank',
  image_source_url = 'https://www.knowledgebank.org.nz/still_image/hogsnort-rupert-at-mayfair-hotel/'
WHERE slug = 'hogsnort-rupert'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- In Dread Response | 500x490 | In Dread Response performers on stage; faces visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/in-dread-response.jpg'
  image_url = '/images/widened/cc-nc/in-dread-response.jpg',
  image_license = 'CC BY-NC 2.0; credit: Marms RTT',
  image_source_url = 'https://www.flickr.com/photos/28942716@N08/3047131562'
WHERE slug = 'in-dread-response'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Kevin Borich | 333x500 | Kevin Borich playing guitar and singing.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/kevin-borich.jpg'
  image_url = '/images/widened/cc-nc/kevin-borich.jpg',
  image_license = 'CC BY-NC-ND 2.0; credit: jazzuality.com',
  image_source_url = 'https://www.flickr.com/photos/36941633@N02/5083987081'
WHERE slug = 'kevin-borich'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Maria Dallas | 918x1400 | Maria Dallas performing on stage.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/maria-dallas.jpg'
  image_url = '/images/widened/cc-nc/maria-dallas.jpg',
  image_license = 'CC BY-NC; credit: Hawke''s Bay Knowledge Bank',
  image_source_url = 'https://www.knowledgebank.org.nz/still_image/maria-dallas-at-mayfair-hotel/'
WHERE slug = 'maria-dallas'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Massad | 679x1024 | Massad with guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/massad.jpg'
  image_url = '/images/widened/cc-nc/massad.jpg',
  image_license = 'CC BY-NC 2.0; credit: the pulse te auaha',
  image_source_url = 'https://www.flickr.com/photos/20208599@N02/5015929517'
WHERE slug = 'massad'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Midge Marsden | 595x950 | Framed portrait of Midge Marsden.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/midge-marsden.jpg'
  image_url = '/images/widened/cc-nc/midge-marsden.jpg',
  image_license = 'CC BY-NC-ND; credit: South Canterbury Museum',
  image_source_url = 'https://timdc.pastperfectonline.com/photo/2E3436BD-2C0B-4D74-8EBE-633520370690'
WHERE slug = 'midge-marsden'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Miho Wada | 620x1024 | Miho Wada singing into a microphone.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/miho-wada.jpg'
  image_url = '/images/widened/cc-nc/miho-wada.jpg',
  image_license = 'CC BY-NC-ND 2.0; credit: jmtimages',
  image_source_url = 'https://www.flickr.com/photos/84992687@N00/4465621957'
WHERE slug = 'miho-wada'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- MOKOTRON | 1024x682 | Mokotron at a microphone.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/mokotron.jpg'
  image_url = '/images/widened/cc-nc/mokotron.jpg',
  image_license = 'CC BY-NC 2.0; credit: petra jane live archive',
  image_source_url = 'https://www.flickr.com/photos/144689582@N06/53763589943'
WHERE slug = 'mokotron'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Nesian Mystik | 768x1024 | Nesian Mystik member portrait.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/nesian-mystik.jpg'
  image_url = '/images/widened/cc-nc/nesian-mystik.jpg',
  image_license = 'CC BY-NC-SA 2.0; credit: livvy',
  image_source_url = 'https://www.flickr.com/photos/81212876@N00/2068741094'
WHERE slug = 'nesian-mystik'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- P-Money | 683x1024 | P-Money at decks/keyboard, face visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/p-money.jpg'
  image_url = '/images/widened/cc-nc/p-money.jpg',
  image_license = 'CC BY-NC-SA 2.0; credit: Simon Oosterman',
  image_source_url = 'https://www.flickr.com/photos/16937103@N02/2171742930'
WHERE slug = 'p-money'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Rapture Ruckus | 1024x683 | Rapture Ruckus performer at microphone.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/rapture-ruckus.jpg'
  image_url = '/images/widened/cc-nc/rapture-ruckus.jpg',
  image_license = 'CC BY-NC-ND 2.0; credit: Azzaroni',
  image_source_url = 'https://www.flickr.com/photos/86274485@N00/534737151'
WHERE slug = 'rapture-ruckus'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Roy Montgomery | 670x1024 | Roy Montgomery with guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/roy-montgomery.jpg'
  image_url = '/images/widened/cc-nc/roy-montgomery.jpg',
  image_license = 'CC BY-NC-SA 2.0; credit: Ned Raggett',
  image_source_url = 'https://www.flickr.com/photos/15409581@N00/15828007620'
WHERE slug = 'roy-montgomery'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Shapeshifter | 1024x683 | NZ Shapeshifter performer singing; title identifies NZ Shapeshifter.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/shapeshifter.jpg'
  image_url = '/images/widened/cc-nc/shapeshifter.jpg',
  image_license = 'CC BY-NC-SA 2.0; credit: Exit Festival',
  image_source_url = 'https://www.flickr.com/photos/48584875@N05/14461030817'
WHERE slug = 'shapeshifter'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Skallander | 1024x681 | Skallander member Mitch singing.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/skallander.jpg'
  image_url = '/images/widened/cc-nc/skallander.jpg',
  image_license = 'CC BY-NC 2.0; credit: Aeioux',
  image_source_url = 'https://www.flickr.com/photos/54258032@N00/1418811254'
WHERE slug = 'skallander'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Tahuna Breaks | 1024x768 | Tahuna Breaks on stage.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/tahuna-breaks.jpg'
  image_url = '/images/widened/cc-nc/tahuna-breaks.jpg',
  image_license = 'CC BY-NC-ND 2.0; credit: Ariel Ophelia',
  image_source_url = 'https://www.flickr.com/photos/96453774@N00/2332398132'
WHERE slug = 'tahuna-breaks'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Enright House | 1024x681 | Enright House member Mark with guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/the-enright-house.jpg'
  image_url = '/images/widened/cc-nc/the-enright-house.jpg',
  image_license = 'CC BY-NC 2.0; credit: fraew',
  image_source_url = 'https://www.flickr.com/photos/98215957@N00/2865332150'
WHERE slug = 'the-enright-house'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Fourmyula | 999x613 | Fourmyula promotional group shot.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/the-fourmyula.jpg'
  image_url = '/images/widened/cc-nc/the-fourmyula.jpg',
  image_license = 'CC BY-NC; credit: Ian Wallis',
  image_source_url = 'http://uhcl.recollect.co.nz/nodes/view/21551'
WHERE slug = 'the-fourmyula'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Front Lawn | 950x701 | The Front Lawn group portrait.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/the-front-lawn.jpg'
  image_url = '/images/widened/cc-nc/the-front-lawn.jpg',
  image_license = 'CC BY-NC-ND; credit: South Canterbury Museum',
  image_source_url = 'https://timdc.pastperfectonline.com/photo/B5F1D963-F9F6-44B0-8C75-279519493146'
WHERE slug = 'the-front-lawn'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The La De Da's | 1000x974 | The La De Das group portrait.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/the-la-de-das.jpg'
  image_url = '/images/widened/cc-nc/the-la-de-das.jpg',
  image_license = 'CC BY-NC; credit: Revelle Jackson',
  image_source_url = 'http://uhcl.recollect.co.nz/nodes/view/4756'
WHERE slug = 'the-la-de-das'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- The Verlaines | 424x640 | Portrait of Graeme Downes of The Verlaines.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/the-verlaines.jpg'
  image_url = '/images/widened/cc-nc/the-verlaines.jpg',
  image_license = 'CC BY-NC-ND; credit: Dunedin Public Libraries',
  image_source_url = 'http://dunedin.recollect.co.nz/nodes/view/206021'
WHERE slug = 'the-verlaines'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Tiny Ruins | 640x426 | Hollie Fullbrook (Tiny Ruins) performing with guitar.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/tiny-ruins.jpg'
  image_url = '/images/widened/cc-nc/tiny-ruins.jpg',
  image_license = 'CC BY-NC-ND; credit: Christchurch City Libraries',
  image_source_url = 'https://www.flickr.com/photos/christchurchcitylibraries/28628797524'
WHERE slug = 'tiny-ruins'
  AND (image_url IS NULL OR btrim(image_url) = '');

-- Upper Hutt Posse | 999x735 | Dean Hapeta of Upper Hutt Posse at a studio desk; face visible.
UPDATE public.musicians SET
  -- Supabase Storage alternative: '<SUPABASE_URL>/storage/v1/object/public/musician-portraits/widened/cc-nc/upper-hutt-posse.jpg'
  image_url = '/images/widened/cc-nc/upper-hutt-posse.jpg',
  image_license = 'CC BY-NC; credit: Upper Hutt City Library',
  image_source_url = 'http://uhcl.recollect.co.nz/nodes/view/18028'
WHERE slug = 'upper-hutt-posse'
  AND (image_url IS NULL OR btrim(image_url) = '');


-- ============================================================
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
