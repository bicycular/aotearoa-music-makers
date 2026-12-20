import { queryOptions } from "@tanstack/react-query";
import { notFound } from "@tanstack/react-router";

import { supabase } from "@/integrations/supabase/client";
import type { Tables } from "@/integrations/supabase/types";

export type Musician = Tables<"musicians">;
export type MusicianListItem = Pick<Musician, "name" | "slug" | "genre" | "city" | "region">;
export type MusicianPortrait = Pick<Musician, "name" | "slug" | "image_url" | "image_license" | "image_source_url">;

const PAGE_SIZE = 1000;

/** Every listing, read in pages so the directory stays complete as it grows. */
async function fetchAllMusicians(): Promise<MusicianListItem[]> {
  const rows: MusicianListItem[] = [];
  for (;;) {
    const { data, error } = await supabase
      .from("musicians")
      .select("name, slug, genre, city, region")
      .order("slug", { ascending: true })
      .range(rows.length, rows.length + PAGE_SIZE - 1);
    if (error) throw new Error("The directory could not be loaded.");
    rows.push(...data);
    if (data.length === 0 || data.length < PAGE_SIZE) return rows;
  }
}

export const musiciansQuery = queryOptions({
  queryKey: ["musicians", "list"],
  queryFn: fetchAllMusicians,
  staleTime: 5 * 60 * 1000,
});

/** Only clear, remix-friendly licences belong in the cropped homepage montage. */
export function canUseInMontage(portrait: MusicianPortrait): boolean {
  const license = portrait.image_license?.trim() ?? "";
  return Boolean(portrait.image_url?.trim() && portrait.image_source_url?.trim()) &&
    !/unknown|unclear|reserved|\bnc\b|\bnd\b|non.?commercial|no.?derivatives/i.test(license) &&
    /public domain|\bcc0\b|\bcc[- ]?by\b/i.test(license);
}

/** Fisher–Yates: a fresh selection without duplicate acts or mutation of the index. */
export function selectMontage(portraits: MusicianPortrait[], count = 12, random = Math.random): MusicianPortrait[] {
  const pool = [...new Map(portraits.filter(canUseInMontage).map((p) => [p.slug, p])).values()];
  for (let i = pool.length - 1; i > 0; i--) {
    const j = Math.floor(random() * (i + 1));
    const a = pool[i];
    const b = pool[j];
    if (a && b) { pool[i] = b; pool[j] = a; }
  }
  return pool.slice(0, Math.max(0, count));
}

export const portraitsQuery = queryOptions({
  queryKey: ["musicians", "portraits"],
  queryFn: async (): Promise<MusicianPortrait[]> => {
    const rows: MusicianPortrait[] = [];
    for (;;) {
      const { data, error } = await supabase.from("musicians")
        .select("name, slug, image_url, image_license, image_source_url")
        .not("image_url", "is", null).order("slug", { ascending: true })
        .range(rows.length, rows.length + PAGE_SIZE - 1);
      if (error) return []; // Portraits are optional; never block the directory.
      rows.push(...data);
      if (data.length === 0 || data.length < PAGE_SIZE) return rows.filter(canUseInMontage);
    }
  },
  staleTime: 5 * 60 * 1000,
});

export const musicianQuery = (slug: string) =>
  queryOptions({
    queryKey: ["musicians", "detail", slug],
    queryFn: async (): Promise<Musician> => {
      const { data, error } = await supabase
        .from("musicians")
        .select("*")
        .eq("slug", slug)
        .maybeSingle();
      if (error) throw new Error("This listing could not be loaded.");
      if (!data) throw notFound();
      return data;
    },
    staleTime: 5 * 60 * 1000,
  });

const stripAccents = (value: string) => value.normalize("NFD").replace(/[\u0300-\u036f]/g, "");

/** Name used for ordering: accents removed and a leading "The" ignored. */
export function sortKey(name: string): string {
  return stripAccents(name)
    .toLowerCase()
    .replace(/^the\s+/, "")
    .replace(/^[^a-z0-9]+/, "");
}

export const DIGITS = "0–9";

/** The index heading a name is filed under: A–Z, or 0–9 for anything else. */
export function letterOf(name: string): string {
  const first = sortKey(name).charAt(0);
  return first >= "a" && first <= "z" ? first.toUpperCase() : DIGITS;
}

export const INDEX_LETTERS = [DIGITS, ..."ABCDEFGHIJKLMNOPQRSTUVWXYZ"];

export function compareMusicians(a: { name: string }, b: { name: string }): number {
  const ka = sortKey(a.name);
  const kb = sortKey(b.name);
  return ka < kb ? -1 : ka > kb ? 1 : 0;
}

/** Case- and accent-insensitive match on name, genre, city and region. */
export function matchesQuery(musician: MusicianListItem, query: string): boolean {
  const terms = stripAccents(query).toLowerCase().split(/\s+/).filter(Boolean);
  if (terms.length === 0) return true;
  const haystack = stripAccents(
    [musician.name, musician.genre, musician.city, musician.region].filter(Boolean).join(" "),
  ).toLowerCase();
  return terms.every((term) => haystack.includes(term));
}

export function groupByLetter<T extends { name: string }>(musicians: T[]) {
  const groups = new Map<string, T[]>();
  for (const musician of [...musicians].sort(compareMusicians)) {
    const letter = letterOf(musician.name);
    const group = groups.get(letter);
    if (group) group.push(musician);
    else groups.set(letter, [musician]);
  }
  return INDEX_LETTERS.flatMap((letter) => {
    const items = groups.get(letter);
    return items ? [{ letter, items }] : [];
  });
}

export function placeOf(musician: Pick<Musician, "city" | "region">): string | null {
  const parts = [musician.city, musician.region].filter(
    (part, index, all): part is string => Boolean(part) && all.indexOf(part) === index,
  );
  return parts.length > 0 ? parts.join(", ") : null;
}
