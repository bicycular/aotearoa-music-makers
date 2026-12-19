import { Link } from "@tanstack/react-router";
import logo from "../assets/musicians-logo.png.asset.json";

import { ThemeToggle } from "./theme-toggle";

const navLink =
  "rounded-md px-2.5 py-1.5 text-sm text-muted-foreground transition-colors hover:text-foreground focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-ring";

export function SiteHeader() {
  return (
    <header className="border-b border-border">
      <div className="mx-auto grid max-w-5xl grid-cols-[minmax(0,1fr)_auto] items-center gap-2 px-5 py-3 sm:px-8">
        <Link
          to="/"
          aria-label="Musicians NZ home"
          className="min-w-0 w-full max-w-44 rounded-md focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-ring sm:max-w-60"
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
        <nav aria-label="Main" className="flex shrink-0 items-center gap-0.5">
          <Link
            to="/"
            className={navLink}
            activeOptions={{ exact: true, includeSearch: false }}
            activeProps={{ className: "text-foreground" }}
          >
            Directory
          </Link>
          <Link to="/about" className={navLink} activeProps={{ className: "text-foreground" }}>
            About
          </Link>
          <ThemeToggle />
        </nav>
      </div>
    </header>
  );
}

export function SiteFooter() {
  return (
    <footer className="mt-24 border-t border-border">
      <div className="mx-auto flex max-w-5xl flex-col gap-2 px-5 py-8 text-sm text-muted-foreground sm:flex-row sm:items-center sm:justify-between sm:px-8">
        <p>
          <span className="text-foreground">musicians.co.nz</span> — a directory of musicians from
          Aotearoa New Zealand.
        </p>
        <p>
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
      </div>
    </footer>
  );
}
