import { useSuspenseQuery } from "@tanstack/react-query";
import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowLeft, ArrowUpRight } from "lucide-react";

import { LyricPullQuote } from "@/components/lyric-pull-quote";
import { MagazinePortrait } from "@/components/magazine-portrait";
import { ListingNotFound, RouteError } from "@/components/route-states";
import { musicianQuery, placeOf, type Musician } from "@/lib/musicians";
import { getFeaturedLyric } from "@/lib/featured-lyrics";
import { buildMusicianHead, buildPortraitAlt } from "@/lib/seo";

type MusicianWithOptionalImage = Musician & {
  image_url?: string | null;
  image_license?: string | null;
  image_source_url?: string | null;
};

export const Route = createFileRoute("/musicians/$slug")({
  loader: ({ context, params }) => context.queryClient.ensureQueryData(musicianQuery(params.slug)),
  head: ({ loaderData }) => {
    if (!loaderData) {
      return {
        meta: [{ title: "Listing — Musicians NZ" }, { name: "robots", content: "noindex" }],
      };
    }
    // Meta description, Open Graph/Twitter tags, canonical URL and schema.org JSON-LD.
    const head = buildMusicianHead(loaderData);
    // The router renders { "script:ld+json": {...} } meta entries as
    // <script type="application/ld+json">, but its head() type only lists HTML meta attributes.
    return head as unknown as {
      meta: Array<{ name: string; content: string }>;
      links: typeof head.links;
    };
  },
  component: MusicianPage,
  errorComponent: RouteError,
  notFoundComponent: ListingNotFound,
});

/**
 * Only http(s) links are shown, so a mistyped entry can never become a script link.
 * Site-relative paths such as "/images/digitalnz/example.jpg" (self-hosted portraits)
 * are allowed for images only.
 */
function safeUrl(value: string | null | undefined, allowSiteRelative = false): string | null {
  if (!value) return null;
  const trimmed = value.trim();
  if (allowSiteRelative && /^\/(?!\/)[^\\]*$/.test(trimmed)) return trimmed;
  try {
    const url = new URL(value.trim());
    return url.protocol === "https:" || url.protocol === "http:" ? url.href : null;
  } catch {
    return null;
  }
}

function linksOf(musician: Musician) {
  const candidates = [
    { label: "Website", url: safeUrl(musician.website_url) },
    { label: "Bandcamp", url: safeUrl(musician.bandcamp_url) },
    { label: "Wikipedia", url: safeUrl(musician.wikipedia_url) },
  ];
  return candidates.flatMap(({ label, url }) => {
    if (!url) return [];
    return [{ label, url, host: new URL(url).hostname.replace(/^www\./, "") }];
  });
}

function MusicianPage() {
  const { slug } = Route.useParams();
  const { data } = useSuspenseQuery(musicianQuery(slug));
  const musician: MusicianWithOptionalImage = data;
  const links = linksOf(musician);
  const place = placeOf(musician);
  const portraitUrl = safeUrl(musician.image_url, true);
  const featuredLyric = getFeaturedLyric(musician.slug);
  const portraitSourceUrl = safeUrl(musician.image_source_url);
  const facts = [
    { label: "Genre", value: musician.genre?.trim() || null },
    { label: "Based in", value: place },
  ];

  return (
    <article className="mx-auto max-w-6xl px-5 pb-8 pt-8 sm:px-8 sm:pt-12">
      <Link
        to="/"
        className="inline-flex items-center gap-1.5 rounded-full border border-border bg-card px-3 py-1.5 text-sm font-medium text-muted-foreground transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
      >
        <ArrowLeft className="size-4" aria-hidden />
        Directory
      </Link>

      <header className="mt-10 border-b-2 border-foreground pb-10 sm:mt-14 sm:pb-14">
        {musician.active ? null : (
          <p className="mb-4 inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
            No longer active
          </p>
        )}
        <h1 className="font-display text-5xl font-semibold leading-[0.92] tracking-[-0.045em] text-balance wrap-break-word sm:text-7xl">
          {musician.name}
        </h1>
      </header>

      <div className="grid gap-x-12 gap-y-10 py-10 md:grid-cols-[minmax(0,1.6fr)_minmax(0,1fr)] sm:py-14">
        <section aria-labelledby="about-heading">
          <h2
            id="about-heading"
            className="font-mono text-xs font-medium uppercase tracking-[0.18em] text-primary"
          >
            About
          </h2>
          {musician.bio_short?.trim() ? (
            <p className="mt-4 max-w-prose whitespace-pre-line text-lg leading-relaxed">
              {musician.bio_short.trim()}
            </p>
          ) : (
            <p className="mt-4 max-w-prose text-lg leading-relaxed text-muted-foreground">
              A short biography hasn't been added for {musician.name} yet.
              {links.length > 0 ? " The links on this page are the best place to read more." : ""}
            </p>
          )}

          {featuredLyric ? (
            <LyricPullQuote lyric={featuredLyric} artistName={musician.name} />
          ) : null}

          <dl className="mt-10 grid max-w-prose grid-cols-[7rem_minmax(0,1fr)] gap-y-3 rounded-xl border border-border bg-card p-5 text-sm">
            {facts.map((fact) => (
              <div key={fact.label} className="contents">
                <dt className="text-muted-foreground">{fact.label}</dt>
                <dd className={fact.value ? "" : "text-muted-foreground"}>
                  {fact.value ?? "Not yet listed"}
                </dd>
              </div>
            ))}
          </dl>
        </section>

        <aside className="space-y-10">
          {portraitUrl ? (
            <div className="pt-2">
              <MagazinePortrait
                imageUrl={portraitUrl}
                alt={buildPortraitAlt(musician)}
                license={musician.image_license}
                sourceUrl={portraitSourceUrl}
                caption={musician.name}
              />
            </div>
          ) : null}

          <section aria-labelledby="links-heading">
            <h2
              id="links-heading"
              className="font-mono text-xs font-medium uppercase tracking-[0.18em] text-primary"
            >
              Links
            </h2>
            {links.length > 0 ? (
              <ul className="mt-4 overflow-hidden rounded-xl border border-border bg-card px-5">
                {links.map((link) => (
                  <li key={link.label} className="border-b border-border last:border-b-0">
                    <a
                      href={link.url}
                      target="_blank"
                      rel="noreferrer"
                      className="group grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 py-3.5 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
                    >
                      <span className="min-w-0">
                        <span className="block font-medium transition-colors group-hover:text-primary">
                          {link.label}
                        </span>
                        <span className="block truncate text-sm text-muted-foreground">
                          {link.host}
                        </span>
                      </span>
                      <ArrowUpRight
                        className="size-4 shrink-0 text-muted-foreground transition-all group-hover:-translate-y-0.5 group-hover:translate-x-0.5 group-hover:text-primary"
                        aria-hidden
                      />
                    </a>
                  </li>
                ))}
              </ul>
            ) : (
              <p className="mt-4 text-muted-foreground">No links have been added yet.</p>
            )}
          </section>
        </aside>
      </div>
    </article>
  );
}
