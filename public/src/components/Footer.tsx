import Link from "next/link";
import { DEFAULT_LOCALE, localePath, type Locale } from "@/i18n/config";
import { getDictionary } from "@/i18n/dictionaries";

export function Footer({ lang = DEFAULT_LOCALE }: { lang?: Locale }) {
  const t = getDictionary(lang).nav;
  return (
    <footer className="border-t border-white/10">
      <div className="mx-auto flex max-w-6xl flex-col items-center justify-between gap-4 px-6 py-8 text-sm text-white/70 sm:flex-row">
        <span className="font-serif text-base font-semibold text-white">DiveBubble</span>
        <nav className="flex items-center gap-6">
          <Link href={localePath(lang, "/faq")} className="hover:text-white">
            {t.faq}
          </Link>
          <Link href="/privacy" className="hover:text-white">
            {t.privacy}
          </Link>
          <Link href="/terms" className="hover:text-white">
            {t.terms}
          </Link>
        </nav>
        <span>&copy; {new Date().getFullYear()} DiveBubble</span>
      </div>
    </footer>
  );
}
