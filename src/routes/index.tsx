import { useSuspenseQuery } from "@tanstack/react-query";
import { createFileRoute, Link } from "@tanstack/react-router";
import { Search, X } from "lucide-react";
import { useDeferredValue, useEffect, useMemo, useRef, useState } from "react";

import { ListingNotFound, RouteError } from "@/components/route-states";
import {
  groupByLetter,
  INDEX_LETTERS,
  matchesQuery,
  musiciansQuery,
  placeOf,
  type MusicianListItem,
} from "@/lib/musicians";

const TITLE = "Musicians NZ — the A–Z directory of New Zealand musicians";
const DESCRIPTION =
  "Browse and search bands, singers, composers and players from Aotearoa New Zealand, listed A to Z with links to find out more.";

export const Route = createFileRoute("/")({
  validateSearch: (search: Record<string, unknown>): { q?: string } => {
    const q = search["q"];
    return typeof q === "string" && q.trim() ? { q } : {};
  },
  loader: ({ context }) => context.queryClient.ensureQueryData(musiciansQuery),
  head: () => ({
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
    <div className="mx-auto max-w-5xl px-5 sm:px-8">
      <section className="pb-10 pt-14 sm:pb-14 sm:pt-24">
        <p className="font-mono text-xs uppercase tracking-widest text-muted-foreground">
          Aotearoa New Zealand · {musicians.length.toLocaleString("en-NZ")} listings
        </p>
        <h1 className="mt-4 max-w-3xl font-display text-5xl leading-[0.95] tracking-tight text-balance sm:text-7xl">
          Every New Zealand musician, <span className="italic text-primary">A to Z.</span>
        </h1>
        <p className="mt-6 max-w-xl text-base leading-relaxed text-muted-foreground sm:text-lg">
          A plain, searchable directory of the bands, singers, composers and players who make music
          in Aotearoa.
        </p>

        <div className="relative mt-9 max-w-xl">
          <Search
            className="pointer-events-none absolute left-3.5 top-1/2 size-4 -translate-y-1/2 text-muted-foreground"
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
            className="h-12 w-full rounded-md border border-input bg-card pl-10 pr-11 text-base placeholder:text-muted-foreground focus-visible:border-ring focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring [&::-webkit-search-cancel-button]:hidden"
          />
          {query ? (
            <button
              type="button"
              onClick={() => setQuery("")}
              aria-label="Clear search"
              className="absolute right-2 top-1/2 inline-flex size-8 -translate-y-1/2 items-center justify-center rounded-md text-muted-foreground transition-colors hover:bg-accent hover:text-foreground focus-visible:outline-2 focus-visible:outline-ring"
            >
              <X className="size-4" aria-hidden />
            </button>
          ) : null}
        </div>
        <p className="mt-3 min-h-5 text-sm text-muted-foreground" aria-live="polite">
          {searching
            ? `${shown.toLocaleString("en-NZ")} ${shown === 1 ? "match" : "matches"} for “${deferredQuery.trim()}”`
            : ""}
        </p>
      </section>

      <nav
        aria-label="Jump to letter"
        className="sticky top-0 z-10 -mx-5 border-y border-border bg-background/90 px-5 backdrop-blur-md sm:-mx-8 sm:px-8"
      >
        <ul className="flex gap-0.5 overflow-x-auto py-2 font-mono text-sm [scrollbar-width:none] sm:justify-between">
          {INDEX_LETTERS.map((letter) => (
            <li key={letter} className="shrink-0">
              {available.has(letter) ? (
                <a
                  href={`#${anchorId(letter)}`}
                  className="inline-flex h-8 min-w-8 items-center justify-center rounded-md px-1.5 transition-colors hover:bg-accent hover:text-primary focus-visible:outline-2 focus-visible:outline-ring"
                >
                  {letter}
                </a>
              ) : (
                <span
                  aria-hidden
                  className="inline-flex h-8 min-w-8 items-center justify-center px-1.5 text-muted-foreground/40"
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
          <h2 className="font-display text-3xl">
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
              className="mt-6 inline-flex items-center justify-center rounded-md border border-input px-4 py-2 text-sm font-medium transition-colors hover:bg-accent focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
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
              className="grid scroll-mt-16 gap-x-8 gap-y-3 border-b border-border py-8 last:border-b-0 sm:grid-cols-[6.5rem_minmax(0,1fr)] sm:py-10"
            >
              <h2
                id={`${anchorId(group.letter)}-heading`}
                className="font-display text-5xl leading-none whitespace-nowrap text-primary sm:text-6xl"
              >
                {group.letter}
              </h2>
              <ul className="columns-1 gap-x-8 sm:columns-2 lg:columns-3">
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
    <li className="break-inside-avoid">
      <Link
        to="/musicians/$slug"
        params={{ slug: musician.slug }}
        className="group block rounded-sm py-1.5 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
      >
        <span className="underline decoration-transparent underline-offset-4 transition-colors group-hover:text-primary group-hover:decoration-primary">
          {musician.name}
        </span>
        {detail ? <span className="block text-sm text-muted-foreground">{detail}</span> : null}
      </Link>
    </li>
  );
}
