import { AppQrCode } from "@/components/AppQrCode";
import { ComingSoon } from "@/components/ComingSoon";
import { StoreBadge } from "@/components/StoreBadge";
import type { Dictionary } from "@/i18n/dictionaries";
import { APP_LINKS_LIVE, APP_STORE_URL, GOOGLE_PLAY_URL } from "@/config/appLaunch";

export function DownloadSection({ t }: { t: Pick<Dictionary, "download" | "comingSoon"> }) {
  if (!APP_LINKS_LIVE) return <ComingSoon light text={t.comingSoon} />;

  return (
    <div>
      {/* Desktop/tablet: QR + copy + badges, a QR code reads better than tappable badges here anyway. */}
      <div className="hidden max-w-md items-center gap-6 rounded-2xl bg-white p-5 text-brand-blue md:flex">
        <div className="flex flex-none flex-col items-center gap-2">
          <AppQrCode size={136} />
          <span className="font-serif text-[11px] font-semibold uppercase tracking-[0.2em]">{t.download.scan}</span>
        </div>
        <div className="flex flex-col items-center gap-5 text-center">
          <p className="font-serif text-lg font-semibold leading-snug">
            {t.download.title}
            <br />
            {t.download.subtitle}
          </p>
          <div className="flex items-center gap-2">
            <StoreBadge
              href={APP_STORE_URL}
              live={APP_LINKS_LIVE}
              src="/images/app-store-badge.svg"
              alt="Download on the App Store"
              width={96}
              height={32}
            />
            <StoreBadge
              href={GOOGLE_PLAY_URL}
              live={APP_LINKS_LIVE}
              src="/images/google-play-badge.svg"
              alt="Get it on Google Play"
              width={108}
              height={32}
            />
          </div>
        </div>
      </div>

      {/* Mobile browser: badges are the useful affordance here, a QR code pointing at the
          same page you're already on isn't. */}
      <div className="flex items-center gap-3 md:hidden">
        <StoreBadge
          href={APP_STORE_URL}
          live={APP_LINKS_LIVE}
          src="/images/app-store-badge.svg"
          alt="Download on the App Store"
          width={120}
          height={40}
        />
        <StoreBadge
          href={GOOGLE_PLAY_URL}
          live={APP_LINKS_LIVE}
          src="/images/google-play-badge.svg"
          alt="Get it on Google Play"
          width={135}
          height={40}
          tag="Beta"
        />
      </div>
    </div>
  );
}
