import { queryOptions, useQueryClient, useSuspenseQuery } from "@tanstack/react-query";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useServerFn } from "@tanstack/react-start";
import { Suspense, useState } from "react";

import {
  approveSubmission,
  listSubmissions,
  rejectSubmission,
  type ReviewSubmission,
} from "@/lib/review.functions";
import { useSession } from "@/lib/session";

const TITLE = "Review submissions | Musicians NZ";
const DESCRIPTION = "Approve or turn down listings sent to the Musicians NZ directory.";

const submissionsQuery = queryOptions({
  queryKey: ["submissions", "review"],
  queryFn: () => listSubmissions(),
  staleTime: 0,
});

export const Route = createFileRoute("/_authenticated/review")({
  head: () => ({
    meta: [
      { title: TITLE },
      { name: "description", content: DESCRIPTION },
      { name: "robots", content: "noindex" },
      { property: "og:title", content: TITLE },
      { property: "og:description", content: DESCRIPTION },
      { property: "og:type", content: "website" },
      { name: "twitter:card", content: "summary" },
    ],
  }),
  loader: ({ context }) => context.queryClient.ensureQueryData(submissionsQuery),
  component: () => (
    <Suspense fallback={<ReviewSkeleton />}>
      <Review />
    </Suspense>
  ),
});

function ReviewSkeleton() {
  return (
    <div className="mx-auto max-w-4xl px-5 py-16 sm:px-8">
      <p className="h-6 w-28 animate-pulse rounded-full bg-muted" />
      <p className="mt-6 h-12 w-2/3 animate-pulse rounded-lg bg-muted" />
      <p className="mt-10 h-40 animate-pulse rounded-2xl bg-muted" />
    </div>
  );
}

function formatDate(value: string): string {
  return new Date(value).toLocaleDateString("en-NZ", {
    day: "numeric",
    month: "long",
    year: "numeric",
  });
}

function SubmissionCard({
  submission,
  busy,
  onApprove,
  onReject,
}: {
  submission: ReviewSubmission;
  busy: boolean;
  onApprove: () => void;
  onReject: () => void;
}) {
  const pending = submission.status === "pending";

  return (
    <article className="rounded-2xl border border-border bg-card p-6 sm:p-8">
      <div className="grid gap-6 sm:grid-cols-[7rem_minmax(0,1fr)]">
        <div className="size-28 shrink-0 overflow-hidden rounded-xl border border-border bg-background sm:size-28">
          {submission.imageUrl ? (
            <img
              src={submission.imageUrl}
              alt={`Photo sent with ${submission.name}`}
              loading="lazy"
              className="size-full object-cover"
            />
          ) : (
            <div className="grid size-full place-items-center font-mono text-[0.6rem] uppercase tracking-[0.14em] text-muted-foreground">
              No photo
            </div>
          )}
        </div>

        <div className="min-w-0">
          <h3 className="font-display text-2xl font-semibold tracking-[-0.04em] text-foreground">
            {submission.name}
          </h3>
          <p className="mt-1 font-mono text-[0.65rem] uppercase tracking-[0.14em] text-muted-foreground">
            {[submission.genre, submission.location].filter(Boolean).join(" · ") ||
              "No genre or location given"}
          </p>
          <p className="mt-4 whitespace-pre-line leading-relaxed text-muted-foreground">
            {submission.bio}
          </p>
          <p className="mt-4 text-xs text-muted-foreground">
            Sent {formatDate(submission.created_at)}
            {pending ? "" : ` · ${submission.status}`}
          </p>

          {pending ? (
            <div className="mt-6 flex flex-wrap gap-3">
              <button
                type="button"
                disabled={busy}
                onClick={onApprove}
                className="inline-flex h-11 items-center justify-center rounded-full border-2 border-foreground bg-primary px-5 text-sm font-semibold text-primary-foreground shadow-[4px_4px_0_0_var(--color-foreground)] transition-all hover:-translate-y-0.5 focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring disabled:translate-y-0 disabled:opacity-60"
              >
                Add to directory
              </button>
              <button
                type="button"
                disabled={busy}
                onClick={onReject}
                className="inline-flex h-11 items-center justify-center rounded-full border-2 border-foreground px-5 text-sm font-medium transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring disabled:opacity-60"
              >
                Reject
              </button>
            </div>
          ) : null}
        </div>
      </div>
    </article>
  );
}

function Review() {
  const { data } = useSuspenseQuery(submissionsQuery);
  const { user } = useSession();
  const queryClient = useQueryClient();
  const approve = useServerFn(approveSubmission);
  const reject = useServerFn(rejectSubmission);
  const [busy, setBusy] = useState<string | null>(null);
  const [message, setMessage] = useState<string | null>(null);

  if (!data.allowed) {
    return (
      <div className="mx-auto max-w-2xl px-5 py-16 sm:px-8 sm:py-24">
        <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
          Review
        </p>
        <h1 className="mt-6 font-display text-4xl font-semibold tracking-[-0.05em] sm:text-5xl">
          No reviewer access yet
        </h1>
        <p className="mt-4 leading-relaxed text-muted-foreground">
          You're signed in as {user?.email ?? "your account"}, but that account isn't an
          administrator yet. Ask the site owner to add it.
        </p>
        <Link
          to="/"
          className="mt-8 inline-flex items-center justify-center rounded-full border-2 border-foreground px-5 py-2.5 text-sm font-medium transition-colors hover:bg-accent hover:text-accent-foreground"
        >
          Back to the directory
        </Link>
      </div>
    );
  }

  const pending = data.submissions.filter((entry) => entry.status === "pending");
  const reviewed = data.submissions.filter((entry) => entry.status !== "pending");

  async function run(id: string, action: "approve" | "reject") {
    setBusy(id);
    setMessage(null);
    try {
      if (action === "approve") await approve({ data: { id } });
      else await reject({ data: { id } });
      await queryClient.invalidateQueries({ queryKey: ["submissions"] });
      await queryClient.invalidateQueries({ queryKey: ["musicians"] });
      setMessage(action === "approve" ? "Added to the directory." : "Submission rejected.");
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "That didn't work. Please try again.");
    } finally {
      setBusy(null);
    }
  }

  return (
    <div className="mx-auto max-w-4xl px-5 py-12 sm:px-8 sm:py-20">
      <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
        Review
      </p>
      <h1 className="mt-6 font-display text-5xl font-semibold leading-[0.92] tracking-[-0.05em] sm:text-6xl">
        Submissions to{" "}
        <span className="font-editorial font-normal italic tracking-[-0.02em] text-primary">
          review
        </span>
      </h1>
      <p className="mt-4 leading-relaxed text-muted-foreground">
        {pending.length === 0
          ? "Nothing is waiting."
          : `${pending.length} ${pending.length === 1 ? "submission is" : "submissions are"} waiting.`}
      </p>

      {message ? (
        <p role="status" className="mt-6 rounded-xl border-2 border-primary p-4 text-sm font-medium text-foreground">
          {message}
        </p>
      ) : null}

      <div className="mt-10 space-y-6">
        {pending.length === 0 ? (
          <p className="rounded-2xl border border-dashed border-border p-8 text-center text-sm text-muted-foreground">
            No new submissions right now.
          </p>
        ) : (
          pending.map((submission) => (
            <SubmissionCard
              key={submission.id}
              submission={submission}
              busy={busy === submission.id}
              onApprove={() => void run(submission.id, "approve")}
              onReject={() => void run(submission.id, "reject")}
            />
          ))
        )}
      </div>

      {reviewed.length > 0 ? (
        <section className="mt-16 border-t-2 border-foreground pt-8">
          <h2 className="font-mono text-xs uppercase tracking-widest text-primary">Already reviewed</h2>
          <ul className="mt-4 divide-y divide-border rounded-2xl border border-border bg-card">
            {reviewed.map((submission) => (
              <li key={submission.id} className="flex flex-wrap items-baseline justify-between gap-2 p-4">
                <span className="font-medium text-foreground">{submission.name}</span>
                <span className="font-mono text-[0.65rem] uppercase tracking-[0.14em] text-muted-foreground">
                  {submission.status} · {formatDate(submission.created_at)}
                </span>
              </li>
            ))}
          </ul>
        </section>
      ) : null}
    </div>
  );
}
