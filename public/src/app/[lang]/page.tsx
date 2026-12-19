import { BubbleBackground } from "@/components/BubbleBackground";
import { DownloadSection } from "@/components/DownloadSection";
import { Header } from "@/components/Header";
import { Footer } from "@/components/Footer";
import type { Metadata } from "next";
import { isLocale } from "@/i18n/config";
import { getDictionary } from "@/i18n/dictionaries";
import { localeAlternates } from "@/i18n/metadata";

// Mock depth profile for the hero card: minutes and metres, drawn upside down like in the app.
const PROFILE = [
  [0, 0], [2, 9], [4, 16], [6, 18.4], [12, 17], [18, 15], [24, 16.5], [30, 12],
  [36, 10], [40, 6], [42, 5], [45, 5], [47, 0],
];

function profilePath(width: number, height: number) {
  const pts = PROFILE.map(([t, d]) => `${((t / 47) * width).toFixed(1)},${((d / 20) * height).toFixed(1)}`);
  return { line: `M${pts.join(" L")}`, area: `M0,0 L${pts.join(" L")} L${width},0 Z` };
}

export async function generateMetadata({ params }: PageProps<"/[lang]">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  const { meta } = getDictionary(lang);
  return {
    title: { absolute: meta.homeTitle },
    description: meta.homeDescription,
    alternates: localeAlternates(lang, "/"),
  };
}

export default async function HomePage({ params }: PageProps<"/[lang]">) {
  const { lang: param } = await params;
  const lang = isLocale(param) ? param : "en";
  const t = getDictionary(lang);
  const { line, area } = profilePath(300, 90);

  return (
    <>
      <BubbleBackground />
      <Header lang={lang} path="/" />
      <main className="relative flex-1">
        <section className="mx-auto max-w-6xl px-6 pt-16 pb-20">
          <div className="grid gap-12 lg:grid-cols-2 lg:items-center">
            <div>
              <span className="rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-white/70">
                {t.home.badge}
              </span>
              <h1 className="mt-6 font-serif text-5xl font-semibold leading-tight sm:text-6xl">
                {t.home.title}
              </h1>
              <p className="mt-6 max-w-md text-white/75">
                {t.home.lead}
              </p>
              <div className="mt-8">
                <DownloadSection t={t} />
              </div>
            </div>

            <div className="rounded-2xl bg-white p-6 text-brand-blue shadow-xl">
              <span className="text-xs font-semibold uppercase tracking-wide text-brand-blue/60">{t.home.card.date}</span>
              <h2 className="mt-2 font-serif text-2xl font-semibold">Kelp Forest · Monterey</h2>
              <div className="mt-4 grid grid-cols-3 gap-2 text-center">
                {t.home.card.stats.map(([value, label]) => (
                  <div key={label} className="rounded-xl bg-brand-blue/5 py-3">
                    <div className="font-serif text-lg font-semibold">{value}</div>
                    <div className="text-xs text-brand-blue/60">{label}</div>
                  </div>
                ))}
              </div>
              <svg viewBox="0 0 300 90" preserveAspectRatio="none" className="mt-4 h-24 w-full" aria-hidden>
                <path d={area} fill="currentColor" opacity={0.08} />
                <path d={line} fill="none" stroke="currentColor" strokeWidth={2} strokeLinejoin="round" vectorEffect="non-scaling-stroke" />
              </svg>
              <div className="mt-4 flex items-center gap-3 rounded-xl bg-brand-blue/5 px-4 py-3 text-sm">
                <div className="flex -space-x-2">
                  {t.home.card.buddies.map((name) => name[0]).map((letter) => (
                    <div
                      key={letter}
                      className="flex h-8 w-8 items-center justify-center rounded-full bg-brand-blue/15 text-xs font-semibold ring-2 ring-white"
                    >
                      {letter}
                    </div>
                  ))}
                </div>
                <span>
                  {t.home.card.divedWith} <span className="font-semibold">{t.home.card.buddies[0]}</span> {t.home.card.and}{" "}
                  <span className="font-semibold">{t.home.card.buddies[1]}</span>
                </span>
              </div>
            </div>
          </div>

          <div className="mt-16 grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {t.home.features.map((f) => (
              <div key={f.title} className="rounded-2xl bg-white/10 p-6">
                <h3 className="font-serif text-lg font-semibold">{f.title}</h3>
                <p className="mt-2 text-sm text-white/70">{f.body}</p>
              </div>
            ))}
          </div>
        </section>
      </main>
      <Footer lang={lang} />
    </>
  );
}
