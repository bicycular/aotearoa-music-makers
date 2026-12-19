import { useEffect, useRef, useState } from "react";

export interface MagazinePortraitProps {
  imageUrl: string;
  alt: string;
  license?: string | null | undefined;
  sourceUrl?: string | null | undefined;
  caption?: string | null | undefined;
}

type LicenseKind = "pd" | "cc" | "other";

/** Classify the stored image_license so the right credit treatment is rendered. */
export function licenseKind(license: string | null | undefined): LicenseKind {
  const value = (license ?? "").trim().toLowerCase();
  if (!value) return "other";
  if (/\bcc[- ]?by\b/.test(value)) return "cc";
  if (/public domain|^pd\b|\bcc0\b|cc-zero/.test(value)) return "pd";
  return "other";
}

function shortBadgeLabel(license: string | null | undefined): string {
  if (license && /cc0/i.test(license)) return "CC0";
  return "PD";
}

/**
 * Editorial magazine-style portrait with scroll-reveal pop-out and hover rotate.
 * Public Domain / CC0 images keep the spinning PD/CC0 stamp badge.
 * CC BY / CC BY-SA images show a small attribution credit (licence + link to the
 * Wikimedia Commons file page) instead of the stamp. Respects prefers-reduced-motion.
 */
export function MagazinePortrait({
  imageUrl,
  alt,
  license,
  sourceUrl,
  caption,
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
  const licenseLabel = license?.trim() || "Licence not listed";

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
                Commons ({license ?? "Public domain"})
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
                target="_blank"
                rel="noreferrer license"
                className="magazine-popout__credit"
              >
                Wikimedia Commons
              </a>
            ) : (
              <span>Wikimedia Commons</span>
            )}
            <span> · {licenseLabel}</span>
          </p>
        ) : null}
      </div>
    </figure>
  );
}
