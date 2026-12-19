import type { Metadata } from "next";
import { LOCALES, localePath, type Locale } from "@/i18n/config";

// Canonical URL plus hreflang links to every translation of the same page.
export function localeAlternates(lang: Locale, path: "/" | "/faq"): Metadata["alternates"] {
  const languages: Record<string, string> = Object.fromEntries(LOCALES.map((l) => [l, localePath(l, path)]));
  languages["x-default"] = path;
  return { canonical: localePath(lang, path), languages };
}
