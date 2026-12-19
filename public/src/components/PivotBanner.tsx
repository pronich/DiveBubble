import { SHOW_PIVOT_BANNER } from "@/config/appLaunch";
import { localePath, type Locale } from "@/i18n/config";
import type { Dictionary } from "@/i18n/dictionaries";

// Thin top bar about the switch from trips to a dive log.
export function PivotBanner({ lang, text }: { lang: Locale; text: Dictionary["banner"] }) {
  if (!SHOW_PIVOT_BANNER) return null;

  return (
    <div className="relative z-50 bg-white px-6 py-2.5 text-center text-sm text-brand-blue">
      {text.text}{" "}
      {/* Plain <a>: client-side navigation and same-page clicks skip hashchange, so the answer would stay closed. */}
      <a href={`${localePath(lang, "/faq")}#trips`} className="font-semibold underline underline-offset-2">
        {text.link}
      </a>
    </div>
  );
}
