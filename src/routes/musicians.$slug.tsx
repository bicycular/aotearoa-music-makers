import { useSuspenseQuery } from "@tanstack/react-query";
import { createFileRoute, Link } from "@tanstack/react-router";
import { ArrowLeft, ArrowUpRight } from "lucide-react";

import { MagazinePortrait } from "@/components/magazine-portrait";
import { ListingNotFound, RouteError } from "@/components/route-states";
import { musicianQuery, placeOf, type Musician } from "@/lib/musicians";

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
    const title = `${loaderData.name} — Musicians NZ`;
    const description =
      loaderData.bio_short?.trim() ||
      `${loaderData.name} in Musicians NZ, the directory of musicians from Aotearoa New Zealand.`;
    return {
      meta: [
        { title },
        { name: "description", content: description },
        { property: "og:title", content: title },
        { property: "og:description", content: description },
        { property: "og:type", content: "profile" },
        { name: "twitter:card", content: "summary" },
      ],
    };
  },
  component: MusicianPage,
  errorComponent: RouteError,
  notFoundComponent: ListingNotFound,
});

/** Only http(s) links are shown, so a mistyped entry can never become a script link. */
function safeUrl(value: string | null | undefined): string | null {
  if (!value) return null;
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
  const portraitUrl = safeUrl(musician.image_url);
  const portraitSourceUrl = safeUrl(musician.image_source_url);
  const facts = [
    { label: "Genre", value: musician.genre?.trim() || null },
    { label: "Based in", value: place },
  ];

  return (
    <article className="mx-auto max-w-5xl px-5 pb-8 pt-8 sm:px-8 sm:pt-12">
      <Link
        to="/"
        className="inline-flex items-center gap-1.5 rounded-sm text-sm text-muted-foreground transition-colors hover:text-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
      >
        <ArrowLeft className="size-4" aria-hidden />
        Directory
      </Link>

      <header className="mt-10 border-b border-border pb-10 sm:mt-14 sm:pb-14">
        {musician.active ? null : (
          <p className="mb-4 font-mono text-xs uppercase tracking-widest text-muted-foreground">
            No longer active
          </p>
        )}
        <h1 className="font-display text-5xl leading-[0.95] tracking-tight text-balance wrap-break-word sm:text-7xl">
          {musician.name}
        </h1>
      </header>

      <div className="grid gap-x-12 gap-y-10 py-10 md:grid-cols-[minmax(0,1.6fr)_minmax(0,1fr)] sm:py-14">
        <section aria-labelledby="about-heading">
          <h2
            id="about-heading"
            className="font-mono text-xs uppercase tracking-widest text-muted-foreground"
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

          <dl className="mt-10 grid max-w-prose grid-cols-[7rem_minmax(0,1fr)] gap-y-3 border-t border-border pt-6 text-sm">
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
                alt={`${musician.name} portrait`}
                license={musician.image_license}
                sourceUrl={portraitSourceUrl}
                caption={musician.name}
              />
            </div>
          ) : null}

          <section aria-labelledby="links-heading">
            <h2
              id="links-heading"
              className="font-mono text-xs uppercase tracking-widest text-muted-foreground"
            >
              Links
            </h2>
            {links.length > 0 ? (
              <ul className="mt-4 border-t border-border">
                {links.map((link) => (
                  <li key={link.label} className="border-b border-border">
                    <a
                      href={link.url}
                      target="_blank"
                      rel="noreferrer"
                      className="group grid grid-cols-[minmax(0,1fr)_auto] items-center gap-3 py-3.5 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
                    >
                      <span className="min-w-0">
                        <span className="block transition-colors group-hover:text-primary">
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
