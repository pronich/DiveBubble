"use client";

import { useEffect, useRef } from "react";
import { LOCALE_COOKIE, LOCALE_NAMES, LOCALES, localePath, type Locale } from "@/i18n/config";

function remember(lang: Locale) {
  document.cookie = `${LOCALE_COOKIE}=${lang}; path=/; max-age=31536000; samesite=lax`;
}

// Dropdown of languages; the pick is saved in a cookie so "/" opens in it next time.
export function LanguageSwitcher({ lang, path, label }: { lang: Locale; path: "/" | "/faq"; label: string }) {
  const ref = useRef<HTMLDetailsElement>(null);

  // Closes on a click outside or Escape, like a regular menu.
  useEffect(() => {
    const close = (e: Event) => {
      const el = ref.current;
      if (!el?.open) return;
      if (e instanceof KeyboardEvent ? e.key === "Escape" : !el.contains(e.target as Node)) el.open = false;
    };
    document.addEventListener("click", close);
    document.addEventListener("keydown", close);
    return () => {
      document.removeEventListener("click", close);
      document.removeEventListener("keydown", close);
    };
  }, []);

  return (
    <details ref={ref} className="group relative select-none">
      <summary
        aria-label={label}
        className="flex cursor-pointer list-none items-center gap-1.5 rounded-full px-2.5 py-1.5 text-sm text-white/85 hover:bg-white/10 hover:text-white"
      >
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" aria-hidden>
          <circle cx="12" cy="12" r="9" stroke="currentColor" strokeWidth={1.8} />
          <path d="M3 12h18M12 3c2.5 2.6 3.8 5.6 3.8 9s-1.3 6.4-3.8 9c-2.5-2.6-3.8-5.6-3.8-9S9.5 5.6 12 3z" stroke="currentColor" strokeWidth={1.8} />
        </svg>
        {lang.toUpperCase()}
      </summary>
      <ul className="absolute right-0 top-full z-50 mt-2 w-40 overflow-hidden rounded-xl bg-white py-1 text-sm text-brand-blue shadow-xl">
        {LOCALES.map((l) => (
          <li key={l}>
            <a
              href={localePath(l, path)}
              hrefLang={l}
              lang={l}
              onClick={() => remember(l)}
              className={`block px-4 py-2 hover:bg-brand-blue/5 ${l === lang ? "font-semibold" : ""}`}
            >
              {LOCALE_NAMES[l]}
            </a>
          </li>
        ))}
      </ul>
    </details>
  );
}
