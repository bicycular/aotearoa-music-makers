import { useQueryClient } from "@tanstack/react-query";
import { Link, useNavigate } from "@tanstack/react-router";
import logo from "../assets/musicians-logo.png.asset.json";

import { supabase } from "@/integrations/supabase/client";
import { useSession } from "@/lib/session";

import { ThemeToggle } from "./theme-toggle";

const navLink =
  "rounded-full px-3 py-1.5 text-xs font-medium transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring sm:text-sm";

/** Review controls stay in the header for the signed-in site owner. */
function ReviewerSessionControls() {
  const { user, ready } = useSession();
  const navigate = useNavigate();
  const queryClient = useQueryClient();

  if (!ready || !user) return null;

  async function signOut() {
    await queryClient.cancelQueries();
    queryClient.clear();
    await supabase.auth.signOut();
    await navigate({ to: "/", replace: true });
  }

  return (
    <>
      <Link
        to="/review"
        className={navLink}
        activeProps={{ className: "bg-accent text-accent-foreground" }}
      >
        Review
      </Link>
      <button type="button" onClick={() => void signOut()} className={navLink}>
        Sign out
      </button>
    </>
  );
}

export function SiteHeader() {
  return (
    <header className="border-b border-border bg-background">
      <div className="mx-auto grid max-w-6xl grid-cols-[minmax(0,1fr)_auto] items-center gap-3 px-5 py-4 sm:px-8">
        <Link
          to="/"
          aria-label="Musicians NZ home"
          className="min-w-0 w-full max-w-40 rounded-md focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring sm:max-w-52"
        >
          <img
            src={logo.url}
            alt="Musicians.co.nz"
            width={915}
            height={284}
            fetchPriority="high"
            className="block h-auto w-full dark:invert"
          />
        </Link>
        <nav
          aria-label="Main"
          className="flex shrink-0 items-center gap-0.5 rounded-full border border-border bg-card p-1"
        >
          <Link
            to="/"
            className={navLink}
            activeOptions={{ exact: true, includeSearch: false }}
            activeProps={{ className: "bg-accent text-accent-foreground" }}
          >
            Directory
          </Link>
          <Link
            to="/about"
            className={navLink}
            activeProps={{ className: "bg-accent text-accent-foreground" }}
          >
            About
          </Link>
          <Link
            to="/submit"
            className={navLink}
            activeProps={{ className: "bg-accent text-accent-foreground" }}
          >
            Submit
          </Link>
          <ReviewerSessionControls />
          <ThemeToggle />
        </nav>
      </div>
    </header>
  );
}

/** Visitors use Google or Lovable to sign in; there is no public sign-up. */
function FooterSignIn() {
  const { user, ready } = useSession();
  if (!ready || user) return null;

  return (
    <Link
      to="/auth"
      className="inline-flex w-fit items-center justify-center rounded-full border-2 border-foreground px-4 py-2 text-sm font-medium text-foreground transition-colors hover:bg-accent hover:text-accent-foreground focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring"
    >
      Sign in
    </Link>
  );
}

export function SiteFooter() {
  return (
    <footer className="mt-20 border-t-2 border-foreground">
      <div className="mx-auto flex max-w-6xl flex-col gap-5 px-5 py-8 text-sm text-muted-foreground sm:flex-row sm:items-end sm:justify-between sm:px-8">
        <p className="max-w-md leading-relaxed">
          <span className="block font-display text-2xl font-semibold tracking-tight text-foreground">
            musicians.co.nz
          </span>
          <span className="mt-1 block">A directory of musicians from Aotearoa New Zealand.</span>
        </p>
        <div className="flex max-w-xs flex-col items-start gap-5 sm:items-end">
          <p className="leading-relaxed sm:text-right">
            Listings start from{" "}
            <a
              href="https://en.wikipedia.org/wiki/List_of_New_Zealand_musicians"
              target="_blank"
              rel="noreferrer"
              className="underline decoration-border underline-offset-4 transition-colors hover:text-foreground hover:decoration-primary"
            >
              Wikipedia
            </a>{" "}
            (CC BY-SA 4.0).
          </p>
          <FooterSignIn />
        </div>
      </div>
    </footer>
  );
}
