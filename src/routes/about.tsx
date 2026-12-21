import { createFileRoute, Link } from "@tanstack/react-router";
import portrait from "@/assets/iain-mackay-portrait.png.asset.json";
import seatedPortrait from "@/assets/iain-mackay-seated.png.asset.json";
import { canonicalLinks } from "@/lib/seo";

const TITLE = "About | Musicians NZ";
const DESCRIPTION =
  "Meet Musicians NZ curator Iain Mackay, and learn about the directory, its listings and their sources.";

export const Route = createFileRoute("/about")({
  head: () => ({
    links: canonicalLinks("/about"),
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
  "font-medium underline decoration-primary/50 underline-offset-4 transition-colors hover:text-primary hover:decoration-primary";

function About() {
  return (
    <div className="mx-auto max-w-6xl px-5 pb-8 pt-12 sm:px-8 sm:pt-20">
      <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
        About
      </p>
      <h1 className="mt-6 max-w-4xl font-display text-5xl font-semibold leading-[0.92] tracking-[-0.05em] text-balance sm:text-7xl">
        A plain directory for{" "}
        <span className="font-editorial font-normal italic tracking-[-0.02em] text-primary">
          New Zealand Musicians
        </span>
      </h1>

      <div className="mt-12 grid gap-px overflow-hidden rounded-2xl border border-border bg-border md:grid-cols-2">
        <section className="bg-card p-6 sm:p-8">
          <h2 className="font-display text-2xl font-semibold tracking-tight">What it is</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Musicians NZ lists bands, singers, composers and players from Aotearoa New Zealand in
            one alphabetical index. There is no cover art and nothing to sign up for: just names,
            a few facts, and links to where each act can be found.
          </p>
          <p className="mt-4">
            <Link to="/" className={link}>
              Browse the directory
            </Link>
          </p>
        </section>

        <section className="bg-card p-6 sm:p-8">
          <h2 className="font-display text-2xl font-semibold tracking-tight">What a listing holds</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Each entry can carry a genre, a home town and region, a short biography, and links to
            the act's own website, Bandcamp and Wikipedia pages. Details are being added over time,
            so some listings currently show a name and a Wikipedia link only.
          </p>
        </section>

        <section className="bg-card p-6 sm:p-8">
          <h2 className="font-display text-2xl font-semibold tracking-tight">Where the names come from</h2>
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

        <section className="bg-card p-6 sm:p-8">
          <h2 className="font-display text-2xl font-semibold tracking-tight">How it is ordered</h2>
          <p className="mt-3 leading-relaxed text-muted-foreground">
            Names are filed by their first letter, ignoring a leading “The”, with numbers first.
            Search ignores macrons and capitals, so “patea maori” finds Pātea Māori Club.
          </p>
        </section>
      </div>

      <section aria-labelledby="curator-heading" className="mt-16 border-t-2 border-foreground pt-10">
        <p className="font-mono text-xs uppercase tracking-widest text-muted-foreground">
          The curator
        </p>
        <h2
          id="curator-heading"
          className="mt-3 font-display text-4xl font-semibold tracking-[-0.04em] sm:text-6xl"
        >
          Iain Mackay
        </h2>
        <p className="mt-4 inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.14em] text-accent-foreground">
          Auckland-based bassist · Classical roots, restless spirit
        </p>

        <div className="mt-8 grid max-w-xl grid-cols-2 gap-4 sm:gap-6">
          <img
            src={portrait.url}
            alt="Portrait of Iain Mackay in a grey jacket"
            width={1505}
            height={1920}
            loading="lazy"
            className="h-auto w-full rounded-xl border border-border bg-card"
          />
          <img
            src={seatedPortrait.url}
            alt="Iain Mackay seated in a dark suit"
            width={1505}
            height={1920}
            loading="lazy"
            className="h-auto w-full rounded-xl border border-border bg-card"
          />
        </div>

        <div className="mt-8 max-w-3xl space-y-5 leading-relaxed text-muted-foreground sm:text-lg">
          <p>
            Musicians NZ curator Iain Mackay has a musical history that runs from classical
            discipline to pick-driven grit and disco-floor grooves. Trained in the Franz Simandl
            tradition by the late, legendary New Zealand bassist Kenny Pearson, he built his
            foundations on scales, posture and precision before finding his own way to make
            the instrument speak.
          </p>
          <p>
            Iain began playing electric bass in the mid-1980s, moving from a Fender Precision to
            a Fender Jazz Bass. In 1987, an oil-finish Kramer Spector NS2 and a Trace Elliot stack
            became his signature setup: deep lows, bright tops and scooped mids, capturing the
            unmistakable sound of the era. His playing took him into line-ups with the Sloane
            Rangers, Berm, Johnny Spacific, Billy TK Jnr, Fingerknife and Dreadmore.
          </p>
          <p>
            Some of his earliest lessons happened on stage. At just 17, Iain would cover for
            Pearson at his Stanley’s Nightclub residency while his mentor hustled between gigs.
            Fresh-faced and armed with sheet music, he sight-read ’70s and ’80s covers alongside
            musicians including Lyn Buchanan until Kenny arrived to take over. It was a practical
            education in listening, keeping up and holding down the groove.
          </p>
          <p>
            By the late ’80s, the discipline that had shaped him was also something to push
            against. Tired of the hours spent refining scales and technique, Iain traded the
            classical rulebook for a harder attack: “I dumped it all and started playing with a
            pick as hard as I could without breaking strings.”
          </p>
          <p>
            The UK followed in the 1990s. With Britain in a deep recession, Britpop beginning to
            stir and grunge chiming with his new approach, Iain teamed up with two fellow Kiwi
            musicians in Paddington to chase a place in London’s music scene. The cost of living
            and the realities of the business eventually called for a rethink. He pivoted to
            DJing, but kept the bass around his neck, cueing disco tracks and firing slap-bass
            lines over them in the spirit of Norman Cook.
          </p>
        </div>
      </section>
    </div>
  );
}
