CREATE TABLE public.musician_submissions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  genre text,
  location text,
  bio text NOT NULL,
  image_url text,
  status text NOT NULL DEFAULT 'pending',
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT musician_submissions_name_length CHECK (length(btrim(name)) BETWEEN 1 AND 120),
  CONSTRAINT musician_submissions_genre_length CHECK (genre IS NULL OR length(genre) <= 80),
  CONSTRAINT musician_submissions_location_length CHECK (location IS NULL OR length(location) <= 120),
  CONSTRAINT musician_submissions_bio_length CHECK (length(btrim(bio)) BETWEEN 1 AND 2000),
  CONSTRAINT musician_submissions_image_path CHECK (image_url IS NULL OR image_url ~ '^[a-f0-9-]{36}\.(jpg|png|webp)$'),
  CONSTRAINT musician_submissions_status_valid CHECK (status IN ('pending', 'approved', 'rejected'))
);

CREATE INDEX musician_submissions_status_created_idx
  ON public.musician_submissions (status, created_at DESC);

GRANT INSERT ON public.musician_submissions TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.musician_submissions TO authenticated;
GRANT ALL ON public.musician_submissions TO service_role;

ALTER TABLE public.musician_submissions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can submit a pending listing"
  ON public.musician_submissions FOR INSERT TO anon, authenticated
  WITH CHECK (status = 'pending');

CREATE POLICY "Admins can read submissions"
  ON public.musician_submissions FOR SELECT TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Admins can update submissions"
  ON public.musician_submissions FOR UPDATE TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin')))
  WITH CHECK ((select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Admins can remove submissions"
  ON public.musician_submissions FOR DELETE TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Anyone can upload a submission image"
  ON storage.objects FOR INSERT TO anon, authenticated
  WITH CHECK (bucket_id = 'submission-images');

CREATE POLICY "Admins can view submission images"
  ON storage.objects FOR SELECT TO authenticated
  USING (bucket_id = 'submission-images' AND (select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Admins can remove submission images"
  ON storage.objects FOR DELETE TO authenticated
  USING (bucket_id = 'submission-images' AND (select public.has_role((select auth.uid()), 'admin')));