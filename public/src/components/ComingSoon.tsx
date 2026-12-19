import en from "@/i18n/dictionaries/en";
import type { Dictionary } from "@/i18n/dictionaries";

// Stands in for the QR code and store badges while 2.0 is in store review.
export function ComingSoon({ light = false, text = en.comingSoon }: { light?: boolean; text?: Dictionary["comingSoon"] }) {
  return (
    <div
      className={`max-w-sm rounded-2xl p-5 text-left ${light ? "bg-white text-brand-blue" : "bg-white/10 text-white"}`}
    >
      <span className="font-serif text-[11px] font-semibold uppercase tracking-[0.2em] opacity-70">{text.label}</span>
      <p className="mt-2 font-serif text-lg font-semibold leading-snug">{text.title}</p>
      <p className="mt-2 text-sm opacity-70">{text.body}</p>
    </div>
  );
}
