-- Musicians NZ (musicians.co.nz) — schema
-- Public read, authenticated write.

CREATE TABLE public.musicians (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  slug text NOT NULL UNIQUE,
  genre text,
  city text,
  region text,
  bio_short text,
  wikipedia_url text,
  bandcamp_url text,
  website_url text,
  active boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT musicians_name_not_blank CHECK (length(btrim(name)) > 0),
  CONSTRAINT musicians_slug_ascii CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$')
);

CREATE INDEX musicians_genre_idx ON public.musicians (genre);
CREATE INDEX musicians_region_idx ON public.musicians (region);

GRANT SELECT ON public.musicians TO anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.musicians TO authenticated;
GRANT ALL ON public.musicians TO service_role;

ALTER TABLE public.musicians ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read musicians"
  ON public.musicians FOR SELECT TO anon, authenticated
  USING (true);

CREATE POLICY "Signed-in users can add musicians"
  ON public.musicians FOR INSERT TO authenticated
  WITH CHECK (true);

CREATE POLICY "Signed-in users can edit musicians"
  ON public.musicians FOR UPDATE TO authenticated
  USING (true) WITH CHECK (true);

CREATE POLICY "Signed-in users can remove musicians"
  ON public.musicians FOR DELETE TO authenticated
  USING (true);

-- Keep updated_at current on every edit.
CREATE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
SET search_path = public
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE TRIGGER musicians_set_updated_at
  BEFORE UPDATE ON public.musicians
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();
