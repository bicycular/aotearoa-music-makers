import { featuredLyricAttribution, type FeaturedLyric } from "@/lib/featured-lyrics";

/** Editorial magazine pull-quote for an artist's iconic lyric. */
export function LyricPullQuote({
  lyric,
  artistName,
}: {
  lyric: FeaturedLyric;
  artistName: string;
}) {
  return (
    <figure className="relative mt-10 max-w-prose rounded-xl border border-border bg-card py-6 pl-8 pr-6 sm:pl-10 sm:pr-8">
      <span aria-hidden className="absolute inset-y-0 left-0 w-1.5 rounded-l-xl bg-accent" />
      <span
        aria-hidden
        className="pointer-events-none absolute -top-3 left-4 select-none font-editorial text-7xl leading-none text-primary sm:left-6"
      >
        &ldquo;
      </span>
      <blockquote className="pt-4 font-editorial text-3xl italic leading-[1.15] tracking-[-0.01em] text-balance sm:text-4xl">
        <p>&ldquo;{lyric.quote}&rdquo;</p>
      </blockquote>
      <figcaption className="mt-4 font-mono text-[0.7rem] font-medium uppercase tracking-[0.16em] text-muted-foreground">
        {featuredLyricAttribution(artistName, lyric)}
      </figcaption>
    </figure>
  );
}
