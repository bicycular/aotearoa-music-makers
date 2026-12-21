import { createFileRoute, Link } from "@tanstack/react-router";
import { useServerFn } from "@tanstack/react-start";
import { useEffect, useState, type FormEvent } from "react";
import { z } from "zod";

import { Input } from "@/components/ui/input";
import { Textarea } from "@/components/ui/textarea";
import {
  BIO_MAX,
  IMAGE_ACCEPT,
  imageProblem,
  submissionSchema,
  submitListing,
} from "@/lib/submissions";
import { notifyOfSubmission } from "@/lib/submissions.functions";
import { canonicalLinks } from "@/lib/seo";

const TITLE = "Submit a listing | Musicians NZ";
const DESCRIPTION =
  "Add yourself or your band to Musicians NZ. Send a name, bio and photo for review before it is published.";

export const Route = createFileRoute("/submit")({
  head: () => ({
    links: canonicalLinks("/submit"),
    meta: [
      { title: TITLE },
      { name: "description", content: DESCRIPTION },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESCRIPTION },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  component: Submit,
});

const field =
  "h-12 rounded-xl border-2 border-foreground bg-background px-4 text-base shadow-none focus-visible:border-primary focus-visible:ring-0 md:text-base";
const labelClass = "block font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em]";
const errorClass = "mt-2 text-sm font-medium text-destructive";

type FieldErrors = Partial<Record<"name" | "genre" | "location" | "bio" | "image", string>>;

const EMPTY = { name: "", genre: "", location: "", bio: "" };

function Submit() {
  const [values, setValues] = useState(EMPTY);
  const [image, setImage] = useState<File | null>(null);
  const [preview, setPreview] = useState<string | null>(null);
  const [errors, setErrors] = useState<FieldErrors>({});
  const [formError, setFormError] = useState<string | null>(null);
  const [sending, setSending] = useState(false);
  const [sent, setSent] = useState(false);
  const [trap, setTrap] = useState("");
  const notify = useServerFn(notifyOfSubmission);

  useEffect(() => {
    if (!image) {
      setPreview(null);
      return;
    }
    const url = URL.createObjectURL(image);
    setPreview(url);
    return () => URL.revokeObjectURL(url);
  }, [image]);

  const set = (key: keyof typeof EMPTY) => (value: string) => {
    setValues((current) => ({ ...current, [key]: value }));
    setErrors((current) => {
      const { [key]: _cleared, ...rest } = current;
      return rest;
    });
  };

  async function onSubmit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (sending) return;
    setFormError(null);

    const parsed = submissionSchema.safeParse(values);
    const next: FieldErrors = {};
    if (!parsed.success) {
      const found = z.flattenError(parsed.error).fieldErrors;
      for (const key of ["name", "genre", "location", "bio"] as const) {
        const message = found[key]?.[0];
        if (message) next[key] = message;
      }
    }
    const photoProblem = image ? imageProblem(image) : null;
    if (photoProblem) next.image = photoProblem;
    setErrors(next);
    if (!parsed.success || photoProblem) return;

    setSending(true);
    try {
      const id = await submitListing(parsed.data, image);
      // The submission is already saved; the owner's email is best effort and skipped for bots.
      if (!trap) void notify({ data: { id } }).catch(() => undefined);
      setSent(true);
      setValues(EMPTY);
      setImage(null);
    } catch (error) {
      setFormError(
        error instanceof Error ? error.message : "Your submission could not be sent. Please try again.",
      );
    } finally {
      setSending(false);
    }
  }

  return (
    <div className="mx-auto max-w-6xl px-5 pb-8 pt-12 sm:px-8 sm:pt-20">
      <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
        Submit
      </p>
      <h1 className="mt-6 max-w-4xl font-display text-5xl font-semibold leading-[0.92] tracking-[-0.05em] text-balance sm:text-7xl">
        Add yourself to{" "}
        <span className="font-editorial font-normal italic tracking-[-0.02em] text-primary">
          the directory
        </span>
      </h1>
      <p className="mt-6 max-w-2xl leading-relaxed text-muted-foreground sm:text-lg">
        Make music in Aotearoa New Zealand? Send us your name, a bio and a photo. Every submission
        is reviewed before it is published.
      </p>

      <div className="mt-12 grid gap-10 border-t-2 border-foreground pt-10 lg:grid-cols-[minmax(0,1fr)_18rem] lg:gap-16">
        {sent ? (
          <div role="status" className="rounded-2xl border border-border bg-card p-6 sm:p-10">
            <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
              Received
            </p>
            <h2 className="mt-5 font-display text-3xl font-semibold tracking-[-0.04em] sm:text-5xl">
              Thanks, your submission is in.
            </h2>
            <p className="mt-4 max-w-prose leading-relaxed text-muted-foreground sm:text-lg">
              It will be reviewed before it is published in the directory.
            </p>
            <div className="mt-8 flex flex-wrap gap-3">
              <button
                type="button"
                onClick={() => setSent(false)}
                className="inline-flex items-center justify-center rounded-full border-2 border-foreground px-5 py-2.5 text-sm font-medium transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
              >
                Submit another
              </button>
              <Link
                to="/"
                className="inline-flex items-center justify-center rounded-full px-5 py-2.5 text-sm font-medium underline decoration-primary/50 underline-offset-4 transition-colors hover:text-primary hover:decoration-primary"
              >
                Browse the directory
              </Link>
            </div>
          </div>
        ) : (
          <form onSubmit={onSubmit} noValidate className="space-y-7">
            <div>
              <label htmlFor="submission-name" className={labelClass}>
                Name
              </label>
              <Input
                id="submission-name"
                name="name"
                value={values.name}
                onChange={(event) => set("name")(event.target.value)}
                maxLength={120}
                autoComplete="off"
                aria-invalid={errors.name ? true : undefined}
                aria-describedby={errors.name ? "submission-name-error" : undefined}
                placeholder="Band or musician name"
                className={`mt-2 ${field}`}
              />
              {errors.name ? (
                <p id="submission-name-error" className={errorClass}>
                  {errors.name}
                </p>
              ) : null}
            </div>

            <div className="grid gap-7 sm:grid-cols-2">
              <div>
                <label htmlFor="submission-genre" className={labelClass}>
                  Genre <span className="text-muted-foreground">(optional)</span>
                </label>
                <Input
                  id="submission-genre"
                  name="genre"
                  value={values.genre}
                  onChange={(event) => set("genre")(event.target.value)}
                  maxLength={80}
                  aria-invalid={errors.genre ? true : undefined}
                  placeholder="Indie rock, jazz, waiata"
                  className={`mt-2 ${field}`}
                />
                {errors.genre ? <p className={errorClass}>{errors.genre}</p> : null}
              </div>
              <div>
                <label htmlFor="submission-location" className={labelClass}>
                  Location <span className="text-muted-foreground">(optional)</span>
                </label>
                <Input
                  id="submission-location"
                  name="location"
                  value={values.location}
                  onChange={(event) => set("location")(event.target.value)}
                  maxLength={120}
                  aria-invalid={errors.location ? true : undefined}
                  placeholder="Town or city, region"
                  className={`mt-2 ${field}`}
                />
                {errors.location ? <p className={errorClass}>{errors.location}</p> : null}
              </div>
            </div>

            <div>
              <div className="flex items-baseline justify-between gap-3">
                <label htmlFor="submission-bio" className={labelClass}>
                  Bio
                </label>
                <span className="font-mono text-[0.65rem] tracking-[0.1em] text-muted-foreground">
                  {values.bio.length}/{BIO_MAX}
                </span>
              </div>
              <Textarea
                id="submission-bio"
                name="bio"
                value={values.bio}
                onChange={(event) => set("bio")(event.target.value)}
                maxLength={BIO_MAX}
                rows={8}
                aria-invalid={errors.bio ? true : undefined}
                aria-describedby={errors.bio ? "submission-bio-error" : undefined}
                placeholder="Who you are, what you play, and where people might have heard you."
                className={`mt-2 ${field} h-auto py-3 leading-relaxed`}
              />
              {errors.bio ? (
                <p id="submission-bio-error" className={errorClass}>
                  {errors.bio}
                </p>
              ) : null}
            </div>

            <div>
              <label htmlFor="submission-image" className={labelClass}>
                Photo <span className="text-muted-foreground">(optional)</span>
              </label>
              <div className="mt-2 grid grid-cols-[auto_minmax(0,1fr)] items-center gap-4 rounded-xl border-2 border-dashed border-foreground/60 p-4">
                <div className="size-20 shrink-0 overflow-hidden rounded-lg border border-border bg-card">
                  {preview ? (
                    <img src={preview} alt="Chosen photo preview" className="size-full object-cover" />
                  ) : null}
                </div>
                <div className="min-w-0">
                  <input
                    id="submission-image"
                    name="image"
                    type="file"
                    accept={IMAGE_ACCEPT}
                    onChange={(event) => {
                      setImage(event.target.files?.[0] ?? null);
                      setErrors(({ image: _cleared, ...rest }) => rest);
                    }}
                    aria-invalid={errors.image ? true : undefined}
                    aria-describedby="submission-image-hint"
                    className="block w-full text-sm text-muted-foreground file:mr-3 file:cursor-pointer file:rounded-full file:border-0 file:bg-foreground file:px-4 file:py-2 file:text-sm file:font-medium file:text-background focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring"
                  />
                  <p id="submission-image-hint" className="mt-2 text-sm text-muted-foreground">
                    JPG, PNG or WebP, up to 5 MB. Only send a photo you have the right to share.
                  </p>
                </div>
              </div>
              {errors.image ? <p className={errorClass}>{errors.image}</p> : null}
            </div>

            <div aria-hidden className="hidden">
              <label htmlFor="submission-website">Website</label>
              <input
                id="submission-website"
                name="website"
                tabIndex={-1}
                autoComplete="off"
                value={trap}
                onChange={(event) => setTrap(event.target.value)}
              />
            </div>

            {formError ? (
              <p role="alert" className="rounded-xl border-2 border-destructive p-4 text-sm font-medium text-destructive">
                {formError}
              </p>
            ) : null}

            <button
              type="submit"
              disabled={sending}
              className="inline-flex h-14 items-center justify-center rounded-full border-2 border-foreground bg-primary px-8 text-base font-semibold text-primary-foreground shadow-[5px_5px_0_0_var(--color-foreground)] transition-all hover:-translate-y-0.5 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring disabled:translate-y-0 disabled:opacity-60"
            >
              {sending ? "Sending…" : "Send for review"}
            </button>
          </form>
        )}

        <aside className="space-y-6 text-sm leading-relaxed text-muted-foreground">
          <div>
            <h2 className="font-mono text-xs uppercase tracking-widest text-primary">How it works</h2>
            <ol className="mt-3 space-y-3">
              <li>
                <span className="font-medium text-foreground">1. Send your details.</span> A name and
                bio are all that is needed.
              </li>
              <li>
                <span className="font-medium text-foreground">2. We review it.</span> Nothing appears
                on the site until it has been checked.
              </li>
              <li>
                <span className="font-medium text-foreground">3. It joins the A to Z.</span> Approved
                listings are filed alongside everyone else.
              </li>
            </ol>
          </div>
        </aside>
      </div>
    </div>
  );
}
