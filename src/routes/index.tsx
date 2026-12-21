import { useSuspenseQuery } from "@tanstack/react-query";
import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowUpRight, Search, X } from "lucide-react";
import { useDeferredValue, useEffect, useMemo, useRef, useState } from "react";

import { ListingNotFound, RouteError } from "@/components/route-states";
import { PortraitMontage } from "@/components/portrait-montage";
import {
  groupByLetter,
  INDEX_LETTERS,
  matchesQuery,
  musiciansQuery,
  portraitsQuery,
  placeOf,
  type MusicianListItem,
} from "@/lib/musicians";
import { canonicalLinks } from "@/lib/seo";

const TITLE = "Musicians NZ — the A–Z directory of New Zealand musicians";
const DESCRIPTION =
  "Browse and search bands, singers, composers and players from Aotearoa New Zealand, listed A to Z with links to find out more.";

export const Route = createFileRoute("/")({
  validateSearch: (search: Record<string, unknown>): { q?: string } => {
    const q = search["q"];
    return typeof q === "string" && q.trim() ? { q } : {};
  },
  loader: async ({ context }) => {
    await Promise.all([
      context.queryClient.ensureQueryData(musiciansQuery),
      context.queryClient.ensureQueryData(portraitsQuery),
    ]);
  },
  head: () => ({
    links: canonicalLinks("/"),
    meta: [
      { title: TITLE },
      { name: "description", content: DESCRIPTION },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESCRIPTION },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: Directory,
  errorComponent: RouteError,
  notFoundComponent: ListingNotFound,
});

const anchorId = (letter: string) => `index-${letter === INDEX_LETTERS[0] ? "0-9" : letter}`;

function Directory() {
  const { data: musicians } = useSuspenseQuery(musiciansQuery);
  const { data: portraits } = useSuspenseQuery(portraitsQuery);
  const search = Route.useSearch();
  const navigate = Route.useNavigate();

  const [query, setQuery] = useState(search.q ?? "");
  const deferredQuery = useDeferredValue(query);
  const inputRef = useRef<HTMLInputElement>(null);

  // Pick up anything typed before the page finished loading.
  useEffect(() => {
    const typed = inputRef.current?.value;
    if (typed) setQuery(typed);
  }, []);

  // Keep the address shareable without a history entry per keystroke.
  useEffect(() => {
    const q = query.trim();
    if (q === (search.q ?? "")) return;
    const timer = setTimeout(() => {
      void navigate({ to: ".", search: q ? { q } : {}, replace: true, resetScroll: false });
    }, 250);
    return () => clearTimeout(timer);
  }, [query, search.q, navigate]);

  const groups = useMemo(
    () => groupByLetter(musicians.filter((m) => matchesQuery(m, deferredQuery))),
    [musicians, deferredQuery],
  );
  const shown = groups.reduce((total, group) => total + group.items.length, 0);
  const available = new Set(groups.map((group) => group.letter));
  const searching = deferredQuery.trim().length > 0;

  return (
    <div className="mx-auto max-w-6xl px-5 sm:px-8">
      <section className="pb-10 sm:pb-16">
        <PortraitMontage portraits={portraits} />

        <div className="mt-9 flex flex-wrap items-center gap-3">
          <p className="inline-flex items-center gap-2 rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
            <span className="size-1.5 rounded-full bg-accent-foreground" aria-hidden />
            Aotearoa New Zealand
          </p>
          <p className="font-mono text-xs uppercase tracking-widest text-muted-foreground">
            {musicians.length.toLocaleString("en-NZ")} listings
          </p>
        </div>
        <h1 className="mt-6 max-w-5xl font-display text-5xl font-semibold leading-[0.92] tracking-[-0.055em] text-balance sm:text-7xl lg:text-8xl">
          Every New Zealand musician,{" "}
          <span className="ml-1 inline-block font-editorial font-normal italic tracking-[-0.02em] text-primary sm:ml-2">
            A to Z.
          </span>
        </h1>
        <p className="mt-7 max-w-lg text-base leading-relaxed text-muted-foreground sm:text-lg">
          A plain, searchable directory of the bands, singers, composers and players who make music
          in Aotearoa.
        </p>

        <div className="relative mt-9 max-w-2xl">
          <Search
            className="pointer-events-none absolute left-4 top-1/2 size-5 -translate-y-1/2 text-muted-foreground"
            aria-hidden
          />
          <input
            ref={inputRef}
            type="search"
            value={query}
            onChange={(event) => setQuery(event.target.value)}
            placeholder="Search by name, genre or place"
            aria-label="Search the directory"
            autoComplete="off"
            spellCheck={false}
            className="h-14 w-full rounded-full border-2 border-foreground bg-card pl-12 pr-12 text-base font-medium shadow-[5px_5px_0_0_var(--color-foreground)] transition-[border-color,box-shadow] placeholder:font-normal placeholder:text-muted-foreground focus-visible:border-primary focus-visible:shadow-[5px_5px_0_0_var(--color-primary)] focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring [&::-webkit-search-cancel-button]:hidden"
          />
          {query ? (
            <button
              type="button"
              onClick={() => setQuery("")}
              aria-label="Clear search"
              className="absolute right-2.5 top-1/2 inline-flex size-9 -translate-y-1/2 items-center justify-center rounded-full text-muted-foreground transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-ring"
            >
              <X className="size-4" aria-hidden />
            </button>
          ) : null}
        </div>
        <p className="mt-4 min-h-5 font-mono text-xs text-muted-foreground" aria-live="polite">
          {searching
            ? `${shown.toLocaleString("en-NZ")} ${shown === 1 ? "match" : "matches"} for “${deferredQuery.trim()}”`
            : ""}
        </p>
      </section>

      <nav
        aria-label="Jump to letter"
        className="sticky top-0 z-10 -mx-5 border-y-2 border-foreground bg-background/95 px-5 backdrop-blur-md sm:-mx-8 sm:px-8"
      >
        <ul className="flex gap-1 overflow-x-auto py-2.5 font-display text-sm font-semibold [scrollbar-width:none] sm:justify-between">
          {INDEX_LETTERS.map((letter) => (
            <li key={letter} className="shrink-0">
              {available.has(letter) ? (
                <a
                  href={`#${anchorId(letter)}`}
                  className="inline-flex h-9 min-w-9 items-center justify-center rounded-full px-2 transition-all hover:-translate-y-0.5 hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-ring"
                >
                  {letter}
                </a>
              ) : (
                <span
                  aria-hidden
                  className="inline-flex h-9 min-w-9 items-center justify-center px-2 text-muted-foreground/30"
                >
                  {letter}
                </span>
              )}
            </li>
          ))}
        </ul>
      </nav>

      {groups.length === 0 ? (
        <div className="py-20">
          <h2 className="font-display text-3xl font-semibold tracking-tight">
            {musicians.length === 0 ? "No listings yet" : "No one by that name yet"}
          </h2>
          <p className="mt-2 max-w-prose text-muted-foreground">
            {musicians.length === 0
              ? "The directory is empty at the moment. Listings will appear here as they are added."
              : "Try a shorter search, or a different spelling. Macrons are optional."}
          </p>
          {musicians.length > 0 ? (
            <button
              type="button"
              onClick={() => setQuery("")}
              className="mt-6 inline-flex items-center justify-center rounded-full border-2 border-foreground px-5 py-2.5 text-sm font-medium transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
            >
              Clear search
            </button>
          ) : null}
        </div>
      ) : (
        <div>
          {groups.map((group) => (
            <section
              key={group.letter}
              id={anchorId(group.letter)}
              aria-labelledby={`${anchorId(group.letter)}-heading`}
              className="grid scroll-mt-20 gap-x-8 gap-y-5 border-b border-border py-9 last:border-b-0 sm:grid-cols-[7rem_minmax(0,1fr)] sm:py-12"
            >
              <div className="flex items-baseline gap-3 sm:block">
                <h2
                  id={`${anchorId(group.letter)}-heading`}
                  className="font-display text-5xl font-semibold leading-none tracking-[-0.06em] whitespace-nowrap text-primary sm:text-7xl"
                >
                  {group.letter}
                </h2>
                <span className="font-mono text-[0.65rem] uppercase tracking-[0.16em] text-muted-foreground sm:mt-3 sm:block">
                  {group.items.length} {group.items.length === 1 ? "listing" : "listings"}
                </span>
              </div>
              <ul className="columns-1 gap-x-10 sm:columns-2 lg:columns-3">
                {group.items.map((musician) => (
                  <MusicianRow key={musician.slug} musician={musician} />
                ))}
              </ul>
            </section>
          ))}
        </div>
      )}
    </div>
  );
}

function MusicianRow({ musician }: { musician: MusicianListItem }) {
  const detail = [musician.genre, placeOf(musician)].filter(Boolean).join(" · ");
  return (
    <li className="break-inside-avoid border-b border-border/70">
      <Link
        to="/musicians/$slug"
        params={{ slug: musician.slug }}
        className="group flex items-start justify-between gap-3 py-3 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
      >
        <span className="min-w-0">
          <span className="block font-medium leading-snug underline decoration-transparent underline-offset-4 transition-colors group-hover:text-primary group-hover:decoration-primary">
            {musician.name}
          </span>
          {detail ? (
            <span className="mt-0.5 block text-sm leading-snug text-muted-foreground">
              {detail}
            </span>
          ) : null}
        </span>
        <ArrowUpRight
          className="mt-0.5 size-4 shrink-0 text-muted-foreground opacity-40 transition-all group-hover:-translate-y-0.5 group-hover:translate-x-0.5 group-hover:text-primary group-hover:opacity-100 group-focus-visible:opacity-100"
          aria-hidden
        />
      </Link>
    </li>
  );
}
