-- Musicians NZ (musicians.co.nz) — schema
-- Public read, administrator-only write.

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

-- Only administrators (public.user_roles) may write.
CREATE TYPE public.app_role AS ENUM ('admin', 'moderator', 'user');

CREATE TABLE public.user_roles (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  role public.app_role NOT NULL,
  UNIQUE (user_id, role)
);

GRANT SELECT ON public.user_roles TO authenticated;
GRANT ALL ON public.user_roles TO service_role;

ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can read their own roles"
  ON public.user_roles FOR SELECT TO authenticated
  USING (user_id = (select auth.uid()));

CREATE FUNCTION public.has_role(_user_id uuid, _role public.app_role)
RETURNS boolean
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  select exists (
    select 1 from public.user_roles
    where user_id = _user_id and role = _role
  )
$$;

REVOKE EXECUTE ON FUNCTION public.has_role(uuid, public.app_role) FROM public, anon;
GRANT EXECUTE ON FUNCTION public.has_role(uuid, public.app_role) TO authenticated, service_role;

CREATE POLICY "Admins can add musicians"
  ON public.musicians FOR INSERT TO authenticated
  WITH CHECK ((select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Admins can edit musicians"
  ON public.musicians FOR UPDATE TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin')))
  WITH CHECK ((select public.has_role((select auth.uid()), 'admin')));

CREATE POLICY "Admins can remove musicians"
  ON public.musicians FOR DELETE TO authenticated
  USING ((select public.has_role((select auth.uid()), 'admin')));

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
