import { Link } from "@tanstack/react-router";
import { useEffect, useState } from "react";
import { selectMontage, type MusicianPortrait } from "@/lib/musicians";
import { sourceLabel } from "./magazine-portrait";
import { buildPortraitAlt } from "@/lib/seo";

export function PortraitMontage({ portraits }: { portraits: MusicianPortrait[] }) {
  const [selection, setSelection] = useState<MusicianPortrait[] | null>(null);
  useEffect(() => {
    let cancelled = false;
    // Check a few spares so a missing source never leaves a blank tile.
    const candidates = selectMontage(portraits, 24);
    void Promise.all(candidates.map((portrait) => new Promise<MusicianPortrait | null>((resolve) => {
      const image = new Image();
      image.onload = () => resolve(portrait);
      image.onerror = () => resolve(null);
      image.src = portrait.image_url ?? "";
    }))).then((loaded) => {
      if (!cancelled) setSelection(loaded.filter((p): p is MusicianPortrait => p !== null).slice(0, 12));
    });
    return () => { cancelled = true; };
  }, [portraits]);

  if (portraits.length === 0) return null;
  return (
    <section aria-label="Musician portrait montage">
      <div className="portrait-montage" data-testid="portrait-montage" data-ready={selection !== null}>
        {selection?.map((portrait, index) => (
          <Link key={portrait.slug} to="/musicians/$slug" params={{ slug: portrait.slug }}
            aria-label={`Explore ${portrait.name}`} className="portrait-montage__tile group">
            <img src={portrait.image_url ?? ""} alt={buildPortraitAlt(portrait)} width={480} height={480}
              fetchPriority={index === 0 ? "high" : "auto"} decoding="async" />
            <span className="portrait-montage__name">{portrait.name}</span>
          </Link>
        ))}
      </div>
      <div className="mt-3 flex flex-wrap items-start justify-between gap-3 font-mono text-[0.65rem] text-muted-foreground">
        <p className="uppercase tracking-widest">A fresh mix every visit</p>
        {selection ? (
          <details className="max-w-2xl">
            <summary className="cursor-pointer text-right underline underline-offset-4 focus-visible:outline-2 focus-visible:outline-ring">Photo credits</summary>
            <ul className="mt-3 space-y-2 text-right leading-relaxed">
              {selection.map((portrait) => (
                <li key={portrait.slug}>
                  <a href={portrait.image_source_url ?? ""} target="_blank" rel="noreferrer license" className="underline underline-offset-4 hover:text-foreground">
                    {portrait.name}: {sourceLabel(portrait.image_source_url)}
                  </a>{" · "}{portrait.image_license}{" · cropped"}
                </li>
              ))}
            </ul>
          </details>
        ) : null}
      </div>
    </section>
  );
}