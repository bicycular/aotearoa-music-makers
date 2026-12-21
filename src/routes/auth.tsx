import { createFileRoute, useNavigate } from "@tanstack/react-router";
import { LovableMark } from "@lovable.dev/cloud-auth-js/react";
import { useEffect, useState } from "react";

import { Button } from "@/components/ui/button";
import { lovable } from "@/integrations/lovable/index";
import { supabase } from "@/integrations/supabase/client";

const TITLE = "Sign in | Musicians NZ";
const DESCRIPTION = "Sign in to review listings sent to the Musicians NZ directory.";

export const Route = createFileRoute("/auth")({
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
  component: Auth,
});

/** Google's own mark, kept exactly as their branding guidelines give it. */
function GoogleMark() {
  return (
    <svg
      aria-hidden="true"
      width={18}
      height={18}
      viewBox="0 0 24 24"
      xmlns="http://www.w3.org/2000/svg"
    >
      <path
        fill="#4285F4"
        d="M23.49 12.27c0-.79-.07-1.54-.19-2.27H12v4.51h6.47c-.29 1.48-1.14 2.73-2.4 3.58v3h3.86c2.26-2.09 3.56-5.17 3.56-8.82z"
      />
      <path
        fill="#34A853"
        d="M12 24c3.24 0 5.95-1.08 7.93-2.91l-3.86-3c-1.08.72-2.45 1.16-4.07 1.16-3.13 0-5.78-2.11-6.73-4.96H1.29v3.09C3.26 21.3 7.31 24 12 24z"
      />
      <path
        fill="#FBBC05"
        d="M5.27 14.29c-.25-.72-.38-1.49-.38-2.29s.14-1.57.38-2.29V6.62H1.29C.47 8.24 0 10.06 0 12s.47 3.76 1.29 5.38l3.98-3.09z"
      />
      <path
        fill="#EA4335"
        d="M12 4.75c1.77 0 3.35.61 4.6 1.8l3.42-3.42C17.95 1.19 15.24 0 12 0 7.31 0 3.26 2.7 1.29 6.62l3.98 3.09c.95-2.85 3.6-4.96 6.73-4.96z"
      />
    </svg>
  );
}

const providerButton =
  "h-12 w-full gap-2.5 rounded-full border px-3 text-sm font-medium shadow-none";

function Auth() {
  const navigate = useNavigate();
  const [busy, setBusy] = useState<"google" | "lovable" | null>(null);
  const [error, setError] = useState<string | null>(null);

  // Someone who is already signed in has nothing to do here.
  useEffect(() => {
    let active = true;
    void supabase.auth.getSession().then(({ data }) => {
      if (active && data.session?.user) void navigate({ to: "/review", replace: true });
    });
    return () => {
      active = false;
    };
  }, [navigate]);

  async function signIn(provider: "google" | "lovable") {
    if (busy) return;
    setError(null);
    setBusy(provider);
    const result = await lovable.auth.signInWithOAuth(provider, {
      redirect_uri: `${window.location.origin}/auth`,
    });
    if (result.error) {
      setError("Sign-in didn't finish. Please try again.");
      setBusy(null);
      return;
    }
    // A full-page redirect has already left for the provider.
    if (result.redirected) return;
    await navigate({ to: "/review", replace: true });
  }

  return (
    <div className="mx-auto max-w-md px-5 py-16 sm:py-24">
      <p className="inline-flex rounded-full bg-accent px-3 py-1.5 font-mono text-[0.65rem] font-medium uppercase tracking-[0.16em] text-accent-foreground">
        Reviewers
      </p>
      <h1 className="mt-6 font-display text-4xl font-semibold leading-[0.95] tracking-[-0.05em] sm:text-5xl">
        Sign in to review{" "}
        <span className="font-editorial font-normal italic tracking-[-0.02em] text-primary">
          submissions
        </span>
      </h1>
      <p className="mt-4 leading-relaxed text-muted-foreground">
        Only administrator accounts can approve or turn down a listing.
      </p>

      <div className="mt-10 space-y-3">
        <Button
          type="button"
          variant="outline"
          disabled={busy !== null}
          onClick={() => void signIn("google")}
          className={`${providerButton} border-[#747775] bg-white text-[#1F1F1F] hover:bg-white/90 dark:border-[#8E918F] dark:bg-[#131314] dark:text-[#E3E3E3] dark:hover:bg-[#131314]/90`}
        >
          <GoogleMark />
          {busy === "google" ? "Signing in…" : "Continue with Google"}
        </Button>

        <Button
          type="button"
          variant="outline"
          disabled={busy !== null}
          onClick={() => void signIn("lovable")}
          className={`${providerButton} border-border bg-card text-foreground hover:bg-accent hover:text-accent-foreground`}
        >
          <LovableMark className="size-[18px]" />
          {busy === "lovable" ? "Signing in…" : "Continue with Lovable"}
        </Button>
      </div>

      {error ? (
        <p role="alert" className="mt-6 rounded-xl border-2 border-destructive p-4 text-sm font-medium text-destructive">
          {error}
        </p>
      ) : null}
    </div>
  );
}
