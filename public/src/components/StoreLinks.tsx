import { AppQrCode } from "@/components/AppQrCode";
import { ComingSoon } from "@/components/ComingSoon";
import { StoreBadge } from "@/components/StoreBadge";
import { APP_LINKS_LIVE, APP_STORE_URL, GOOGLE_PLAY_URL } from "@/config/appLaunch";

// QR on desktop, store badges on mobile, or "Coming soon" while the app is in review.
export function StoreLinks({ qrCaption, className = "mt-10" }: { qrCaption: string; className?: string }) {
  if (!APP_LINKS_LIVE) {
    return (
      <div className={`${className} flex justify-center`}>
        <ComingSoon />
      </div>
    );
  }

  return (
    <>
      <div className={`${className} hidden flex-col items-center gap-3 md:flex`}>
        <div className="rounded-2xl bg-white p-3">
          <AppQrCode size={140} />
        </div>
        <p className="text-sm text-white/60">{qrCaption}</p>
      </div>

      <div className={`${className} flex items-center justify-center gap-3 md:hidden`}>
        <StoreBadge
          href={APP_STORE_URL}
          live
          src="/images/app-store-badge.svg"
          alt="Download on the App Store"
          width={150}
          height={50}
        />
        <StoreBadge
          href={GOOGLE_PLAY_URL}
          live
          src="/images/google-play-badge.svg"
          alt="Get it on Google Play"
          width={169}
          height={50}
          tag="Beta"
        />
      </div>
    </>
  );
}
