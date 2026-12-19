import { NextResponse, type NextRequest } from "next/server";
import { DEFAULT_LOCALE, isLocale, LOCALE_COOKIE, LOCALES, type Locale } from "@/i18n/config";

// Best supported language from Accept-Language, by q-weight; English when nothing matches.
function browserLocale(header: string | null): Locale {
  const ranked = (header ?? "")
    .split(",")
    .map((part) => {
      const [tag, ...params] = part.trim().toLowerCase().split(";");
      const q = params.find((p) => p.trim().startsWith("q="));
      return { lang: tag.split("-")[0], q: q ? Number(q.trim().slice(2)) || 0 : 1 };
    })
    .filter((entry) => entry.lang && entry.q > 0)
    .sort((a, b) => b.q - a.q);
  const hit = ranked.find((entry) => (LOCALES as readonly string[]).includes(entry.lang));
  return hit && isLocale(hit.lang) ? hit.lang : DEFAULT_LOCALE;
}

// English has no prefix: "/" and "/faq" are served from /en, "/en/..." redirects back to the bare path,
// and only "/" guesses the language, once, for visitors who haven't picked one.
export function proxy(request: NextRequest) {
  const { pathname } = request.nextUrl;

  if (pathname === "/en" || pathname.startsWith("/en/")) {
    const url = request.nextUrl.clone();
    url.pathname = pathname.slice(3) || "/";
    return NextResponse.redirect(url, 308);
  }

  if (pathname === "/") {
    const saved = request.cookies.get(LOCALE_COOKIE)?.value;
    const lang = saved && isLocale(saved) ? saved : browserLocale(request.headers.get("accept-language"));
    if (lang !== DEFAULT_LOCALE) {
      const url = request.nextUrl.clone();
      url.pathname = `/${lang}`;
      const res = NextResponse.redirect(url, 307);
      res.headers.set("Cache-Control", "private, no-store");
      res.headers.set("Vary", "Accept-Language, Cookie");
      return res;
    }
  }

  const url = request.nextUrl.clone();
  url.pathname = `/en${pathname === "/" ? "" : pathname}`;
  return NextResponse.rewrite(url);
}

export const config = {
  matcher: ["/", "/faq", "/en", "/en/:path*"],
};
