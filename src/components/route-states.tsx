import { Link, useRouter, type ErrorComponentProps } from "@tanstack/react-router";

const button =
  "inline-flex items-center justify-center rounded-md border border-input px-4 py-2 text-sm font-medium transition-colors hover:bg-accent focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring";

export function RouteError({ reset }: ErrorComponentProps) {
  const router = useRouter();
  return (
    <div className="mx-auto max-w-5xl px-5 py-24 sm:px-8">
      <h1 className="font-display text-4xl">This page didn't load</h1>
      <p className="mt-3 max-w-prose text-muted-foreground">
        The directory couldn't be reached just now. Please try again in a moment.
      </p>
      <button
        type="button"
        className={`${button} mt-6`}
        onClick={() => {
          void router.invalidate();
          reset();
        }}
      >
        Try again
      </button>
    </div>
  );
}

export function ListingNotFound() {
  return (
    <div className="mx-auto max-w-5xl px-5 py-24 sm:px-8">
      <p className="font-mono text-xs uppercase tracking-widest text-muted-foreground">Not found</p>
      <h1 className="mt-3 font-display text-4xl sm:text-5xl">No listing at this address</h1>
      <p className="mt-3 max-w-prose text-muted-foreground">
        It may have been renamed or removed. The full directory is one click away.
      </p>
      <Link to="/" className={`${button} mt-6`}>
        Browse the directory
      </Link>
    </div>
  );
}
