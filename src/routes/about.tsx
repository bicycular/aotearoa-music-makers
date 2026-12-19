import { createFileRoute, Link } from "@tanstack/react-router";

const TITLE = "About — Musicians NZ";
const DESCRIPTION =
  "What Musicians NZ is, where its listings come from, and what each entry in the directory contains.";

export const Route = createFileRoute("/about")({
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
  component: About,
});

const link =
  "underline decoration-border underline-offset-4 transition-colors hover:text-primary hover:decoration-primary";

function About() {
  return (
    <div className="mx-auto max-w-5xl px-5 pb-8 pt-14 sm:px-8 sm:pt-24">
      <p className="font-mono text-xs uppercase tracking-widest text-muted-foreground">About</p>
      <h1 className="mt-4 max-w-3xl font-display text-5xl leading-[0.95] tracking-tight text-balance sm:text-7xl">
        A plain directory for <span className="italic text-primary">New Zealand music.</span>
      </h1>

      <div className="mt-12 grid gap-x-12 gap-y-10 border-t border-border pt-10 md:grid-cols-2">
        <section>
          <h2 className="font-display text-3xl">What it is</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Musicians NZ lists bands, singers, composers and players from Aotearoa New Zealand in
            one alphabetical index. There is no cover art and nothing to sign up for — just names,
            a few facts, and links to where each act can be found.
          </p>
          <p className="mt-4">
            <Link to="/" className={link}>
              Browse the directory
            </Link>
          </p>
        </section>

        <section>
          <h2 className="font-display text-3xl">What a listing holds</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Each entry can carry a genre, a home town and region, a short biography, and links to
            the act's own website, Bandcamp and Wikipedia pages. Details are being added over time,
            so some listings currently show a name and a Wikipedia link only.
          </p>
        </section>

        <section>
          <h2 className="font-display text-3xl">Where the names come from</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            The starting list is taken from Wikipedia's{" "}
            <a
              href="https://en.wikipedia.org/wiki/List_of_New_Zealand_musicians"
              target="_blank"
              rel="noreferrer"
              className={link}
            >
              List of New Zealand musicians
            </a>
            , which is available under the{" "}
            <a
              href="https://creativecommons.org/licenses/by-sa/4.0/"
              target="_blank"
              rel="noreferrer"
              className={link}
            >
              Creative Commons Attribution-ShareAlike 4.0
            </a>{" "}
            licence.
          </p>
        </section>

        <section>
          <h2 className="font-display text-3xl">How it is ordered</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Names are filed by their first letter, ignoring a leading “The”, with numbers first.
            Search ignores macrons and capitals, so “patea maori” finds Pātea Māori Club.
          </p>
        </section>
      </div>
    </div>
  );
}
