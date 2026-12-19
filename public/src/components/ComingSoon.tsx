// Stands in for the QR code and store badges while 2.0 is in store review.
export function ComingSoon({ light = false }: { light?: boolean }) {
  return (
    <div
      className={`max-w-sm rounded-2xl p-5 text-left ${light ? "bg-white text-brand-blue" : "bg-white/10 text-white"}`}
    >
      <span className="font-serif text-[11px] font-semibold uppercase tracking-[0.2em] opacity-70">Coming soon</span>
      <p className="mt-2 font-serif text-lg font-semibold leading-snug">
        The new DiveBubble is in review at the App Store and Google Play.
      </p>
      <p className="mt-2 text-sm opacity-70">It will be ready to download here in a few days.</p>
    </div>
  );
}
