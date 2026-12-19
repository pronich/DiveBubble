"use client";

import Link from "next/link";
import { useState } from "react";

// Hamburger + dropdown, not a full-screen drawer, since there's only ever a couple of short links.
export function MobileNav({
  faqHref,
  faq,
  openLabel,
  closeLabel,
}: {
  faqHref: string;
  faq: string;
  openLabel: string;
  closeLabel: string;
}) {
  const [open, setOpen] = useState(false);

  return (
    <div className="sm:hidden">
      <button
        type="button"
        aria-label={open ? closeLabel : openLabel}
        onClick={() => setOpen((v) => !v)}
        className="flex h-9 w-9 items-center justify-center rounded-full hover:bg-white/10"
      >
        {open ? (
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden>
            <path d="M6 6l12 12M18 6L6 18" stroke="white" strokeWidth={2} strokeLinecap="round" />
          </svg>
        ) : (
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" aria-hidden>
            <path d="M4 7h16M4 12h16M4 17h16" stroke="white" strokeWidth={2} strokeLinecap="round" />
          </svg>
        )}
      </button>

      {open && (
        <div className="absolute inset-x-0 top-full border-b border-white/10 bg-brand-blue px-6 py-4">
          <nav className="flex flex-col gap-4 text-sm text-white/85">
            <Link href={faqHref} onClick={() => setOpen(false)} className="hover:text-white">
              {faq}
            </Link>
          </nav>
        </div>
      )}
    </div>
  );
}
