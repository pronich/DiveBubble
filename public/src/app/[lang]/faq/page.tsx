import { BubbleBackground } from "@/components/BubbleBackground";
import { Header } from "@/components/Header";
import { FaqHashOpener } from "@/components/FaqHashOpener";
import { Footer } from "@/components/Footer";
import type { Metadata } from "next";
import { SUPPORT_EMAIL } from "@/lib/constants";
import { isLocale } from "@/i18n/config";
import { getDictionary } from "@/i18n/dictionaries";
import { localeAlternates } from "@/i18n/metadata";

export async function generateMetadata({ params }: PageProps<"/[lang]/faq">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  const { meta } = getDictionary(lang);
  return { title: meta.faqTitle, description: meta.faqDescription, alternates: localeAlternates(lang, "/faq") };
}

export default async function FaqPage({ params }: PageProps<"/[lang]/faq">) {
  const { lang: param } = await params;
  const lang = isLocale(param) ? param : "en";
  const t = getDictionary(lang).faq;
  return (
    <>
      <BubbleBackground />
      <Header lang={lang} path="/faq" />
      <main className="relative flex-1">
        <section className="mx-auto max-w-4xl px-6 pt-16 pb-24">
          <span className="rounded-full bg-white/10 px-3 py-1 text-xs font-semibold uppercase tracking-wide text-white/70">
            {t.badge}
          </span>
          <h1 className="mt-6 font-serif text-5xl font-semibold">{t.title}</h1>
          <p className="mt-4 max-w-xl text-white/75">
            {t.intro}{" "}
            <a href={`mailto:${SUPPORT_EMAIL}`} className="underline underline-offset-2 hover:text-white">
              {SUPPORT_EMAIL}
            </a>
            .
          </p>

          <div className="mt-10 overflow-hidden rounded-2xl bg-white text-brand-blue">
            {t.items.map((item, i) => (
              <details
                key={item.q}
                id={item.id}
                className={`group px-6 py-5 ${i > 0 ? "border-t border-brand-blue/10" : ""}`}
                open={i === 0}
              >
                <summary className="flex cursor-pointer list-none items-center justify-between gap-4 font-serif text-lg font-semibold">
                  {item.q}
                  <span className="flex h-6 w-6 flex-none items-center justify-center rounded-full bg-brand-blue/10 text-sm group-open:rotate-45">
                    +
                  </span>
                </summary>
                <p className="mt-3 text-sm text-brand-blue/70">{item.a}</p>
              </details>
            ))}
          </div>
        </section>
      </main>
      <FaqHashOpener />
      <Footer lang={lang} />
    </>
  );
}
