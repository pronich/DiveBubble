export const LOCALES = ["en", "ru", "es", "de", "da", "sv", "fr"] as const;
export type Locale = (typeof LOCALES)[number];
export const DEFAULT_LOCALE: Locale = "en";

// Remembers the visitor's choice so "/" stops guessing from the browser.
export const LOCALE_COOKIE = "lang";

export const LOCALE_NAMES: Record<Locale, string> = {
  en: "English",
  ru: "Русский",
  es: "Español",
  de: "Deutsch",
  da: "Dansk",
  sv: "Svenska",
  fr: "Français",
};

export const isLocale = (value: string): value is Locale => (LOCALES as readonly string[]).includes(value);

// English lives without a prefix: localePath("ru", "/faq") is "/ru/faq", localePath("en", "/faq") is "/faq".
export function localePath(lang: Locale, path: "/" | "/faq") {
  if (lang === DEFAULT_LOCALE) return path;
  return path === "/" ? `/${lang}` : `/${lang}${path}`;
}
