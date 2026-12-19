import { notFound } from "next/navigation";
import { PivotBanner } from "@/components/PivotBanner";
import { isLocale, LOCALES } from "@/i18n/config";
import { getDictionary } from "@/i18n/dictionaries";

export const dynamicParams = false;

export function generateStaticParams() {
  return LOCALES.map((lang) => ({ lang }));
}

// The root <html> stays lang="en" for the English-only pages; this wrapper marks the language of translated ones.
export default async function LocaleLayout({ children, params }: LayoutProps<"/[lang]">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();

  return (
    <div lang={lang} className="contents">
      <PivotBanner lang={lang} text={getDictionary(lang).banner} />
      {children}
    </div>
  );
}
