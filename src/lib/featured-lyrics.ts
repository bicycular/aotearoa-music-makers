/**
 * Optional magazine-style "iconic lyric" pull-quotes for artist profile pages.
 * Keyed by musician slug. A profile only shows the pull-quote when it has an entry here,
 * so quotes can be added one act at a time.
 */

export interface FeaturedLyric {
  /** A single short lyric line, without surrounding quotation marks (the component adds them). */
  quote: string;
  /** Song title, when verified. Left undefined rather than guessed. */
  song?: string;
  /** Release year, when verified. */
  year?: number;
}

const FEATURED_LYRICS: Readonly<Record<string, FeaturedLyric>> = {
  "home-brew": {
    quote: "Lennon loved Yoko, my parents love coco, so if you love speed like Joe Rokocoko",
  },
};

export function getFeaturedLyric(slug: string | null | undefined): FeaturedLyric | undefined {
  if (!slug) return undefined;
  return Object.prototype.hasOwnProperty.call(FEATURED_LYRICS, slug)
    ? FEATURED_LYRICS[slug]
    : undefined;
}

/** Attribution line: "— Home Brew" or, when known, '— Home Brew, "<song>" (<year>)'. */
export function featuredLyricAttribution(artistName: string, lyric: FeaturedLyric): string {
  let attribution = `— ${artistName}`;
  if (lyric.song) {
    attribution += `, "${lyric.song}"`;
    if (lyric.year) attribution += ` (${lyric.year})`;
  }
  return attribution;
}
