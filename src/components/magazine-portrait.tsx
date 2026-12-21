import { useEffect, useRef, useState } from "react";

export interface MagazinePortraitProps {
  imageUrl: string;
  alt: string;
  license?: string | null | undefined;
  sourceUrl?: string | null | undefined;
  caption?: string | null | undefined;
  /** Optional photographer / rights holder, e.g. "Rykenberg Photography". */
  credit?: string | null | undefined;
  /** Optional holding institution or host, e.g. "Auckland Libraries". */
  sourceName?: string | null | undefined;
}

type LicenseKind = "pd" | "cc" | "other";

/**
 * Classify the stored image_license so the right credit treatment is rendered.
 * "pd" (the spinning stamp) is only returned for genuine Public Domain / CC0 licences.
 * Any Creative Commons licence (including non-commercial CC BY-NC variants) is "cc",
 * and unclear rights ("Unknown", "Rights unknown", "All rights reserved", ...) are "other".
 */
export function licenseKind(license: string | null | undefined): LicenseKind {
  const value = (license ?? "").trim().toLowerCase();
  if (!value) return "other";
  if (/unknown|unclear|undetermined|not determined|all rights reserved|\bnc\b|non-?commercial/.test(value)) {
    return /\bcc[- ]?by\b|creative commons/.test(value) ? "cc" : "other";
  }
  if (/\bcc[- ]?by\b/.test(value)) return "cc";
  if (/public domain|^pd\b|\bcc0\b|cc-zero/.test(value)) return "pd";
  return "other";
}

function shortBadgeLabel(license: string | null | undefined): string {
  if (license && /cc0/i.test(license)) return "CC0";
  return "PD";
}

/** Known image hosts -> the name readers should see in the credit line. */
const SOURCE_NAMES: Array<[RegExp, string]> = [
  [/(^|\.)wikimedia\.org$|(^|\.)wikipedia\.org$/, "Wikimedia Commons"],
  [/(^|\.)aucklandlibraries\.govt\.nz$/, "Auckland Libraries"],
  [/(^|\.)digitalnz\.org$/, "DigitalNZ"],
  [/(^|\.)aucklandmuseum\.com$/, "Auckland Museum"],
  [/(^|\.)tepapa\.govt\.nz$/, "Te Papa"],
  [/(^|\.)canterburystories\.nz$/, "Christchurch City Libraries"],
  [/(^|\.)recollect\.co\.nz$/, "Recollect"],
  [/(^|\.)flickr\.com$|(^|\.)staticflickr\.com$/, "Flickr"],
  [/(^|\.)teara\.govt\.nz$/, "Te Ara"],
  [/(^|\.)knowledgebank\.org\.nz$/, "Hawke's Bay Knowledge Bank"],
  [/(^|\.)pastperfectonline\.com$/, "PastPerfect"],
  [/(^|\.)trove\.nla\.gov\.au$|(^|\.)nla\.gov\.au$/, "Trove"],
];

/** More specific hosts that should win over the general SOURCE_NAMES match. */
const SPECIFIC_SOURCE_NAMES: Array<[RegExp, string]> = [
  [/^tiaki\.natlib\.govt\.nz$|(^|\.)natlib\.govt\.nz$/, "Alexander Turnbull Library"],
  [/^uhcl\.recollect\.co\.nz$/, "Upper Hutt City Library"],
  [/^dunedin\.recollect\.co\.nz$/, "Dunedin Public Libraries"],
  [/^paekoroki\.tauranga\.govt\.nz$/, "Tauranga City Libraries"],
  [/^timdc\.pastperfectonline\.com$/, "South Canterbury Museum"],
];

/**
 * Work out the source label for a credit line.
 * Priority: explicit sourceName > known host of sourceUrl > Wikimedia Commons when there is
 * no source URL (keeps legacy rows unchanged) > the source URL's hostname.
 */
export function sourceLabel(
  sourceUrl: string | null | undefined,
  sourceName?: string | null | undefined,
): string {
  const explicit = sourceName?.trim();
  if (explicit) return explicit;
  const raw = sourceUrl?.trim();
  if (!raw) return "Wikimedia Commons";
  let host = "";
  try {
    host = new URL(raw).hostname.toLowerCase();
  } catch {
    return "Wikimedia Commons";
  }
  for (const [pattern, label] of [...SPECIFIC_SOURCE_NAMES, ...SOURCE_NAMES]) {
    if (pattern.test(host)) return label;
  }
  return host.replace(/^www\./, "") || "Wikimedia Commons";
}

/**
 * Editorial magazine-style portrait with scroll-reveal pop-out and hover rotate.
 * Public Domain / CC0 images keep the spinning PD/CC0 stamp badge.
 * CC BY / CC BY-SA images show a small attribution credit (photographer and/or source +
 * licence, linked to the source page) instead of the stamp. The source defaults to
 * Wikimedia Commons and is inferred from the source URL for other hosts such as
 * DigitalNZ partners. Respects prefers-reduced-motion.
 */
export function MagazinePortrait({
  imageUrl,
  alt,
  license,
  sourceUrl,
  caption,
  credit,
  sourceName,
}: MagazinePortraitProps) {
  const containerRef = useRef<HTMLElement | null>(null);
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    const el = containerRef.current;
    if (!el || typeof IntersectionObserver === "undefined") {
      setVisible(true);
      return;
    }

    const observer = new IntersectionObserver(
      (entries) => {
        if (entries.some((entry) => entry.isIntersecting)) {
          setVisible(true);
          observer.disconnect();
        }
      },
      { threshold: 0.15, rootMargin: "0px 0px -32px 0px" },
    );

    observer.observe(el);
    return () => observer.disconnect();
  }, []);

  const kind = licenseKind(license);
  const showStamp = kind === "pd";
  const badge = shortBadgeLabel(license);
  const submittedPhoto = license?.trim() === "Submitted photo";
  const licenseLabel = submittedPhoto ? null : license?.trim() || "Licence not listed";
  const source = sourceLabel(
    sourceUrl,
    sourceName ?? (submittedPhoto ? "Submitted by the musician" : undefined),
  );
  const creditName = credit?.trim();
  const attribution = creditName
    ? creditName === source
      ? creditName
      : `${creditName}, ${source}`
    : source;
  const externalSource = Boolean(sourceUrl && /^https?:\/\//i.test(sourceUrl));

  return (
    <figure
      ref={containerRef}
      className={`magazine-popout${visible ? " is-visible" : ""}`}
    >
      <div className="magazine-popout__card">
        <div className="magazine-popout__frame">
          <img
            src={imageUrl}
            alt={alt}
            loading="lazy"
            decoding="async"
            className="magazine-popout__img"
          />
        </div>

        {showStamp ? (
          <span
            className="magazine-popout__badge"
            title={license ? `License: ${license}` : "Public Domain"}
            aria-label={license ? `License: ${license}` : "Public Domain"}
          >
            {badge}
          </span>
        ) : null}

        <figcaption className="magazine-popout__caption">
          <span className="truncate">{caption ?? alt}</span>
          {showStamp ? (
            sourceUrl ? (
              <a
                href={sourceUrl}
                target="_blank"
                rel="noreferrer"
                className="magazine-popout__credit shrink-0"
              >
                {source === "Wikimedia Commons" ? "Commons" : source} ({license ?? "Public domain"})
              </a>
            ) : (
              <span className="shrink-0">{license ?? "Public domain"}</span>
            )
          ) : null}
        </figcaption>

        {!showStamp ? (
          <p className="magazine-popout__attribution">
            <span>Photo: </span>
            {sourceUrl ? (
              <a
                href={sourceUrl}
                target={externalSource ? "_blank" : undefined}
                rel="noreferrer license"
                className="magazine-popout__credit"
              >
                {attribution}
              </a>
            ) : (
              <span>{attribution}</span>
            )}
            {licenseLabel ? <span> · {licenseLabel}</span> : null}
          </p>
        ) : null}
      </div>
    </figure>
  );
}
