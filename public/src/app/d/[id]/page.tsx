import type { Metadata } from "next";
import { BubbleBackground } from "@/components/BubbleBackground";
import { AppQrCode } from "@/components/AppQrCode";
import { SharedDiveCard } from "@/components/SharedDiveCard";
import { StoreBadge } from "@/components/StoreBadge";
import { APP_LINKS_LIVE, APP_STORE_URL, GOOGLE_PLAY_URL } from "@/config/appLaunch";

export const metadata: Metadata = {
  title: "Shared Dive",
  robots: { index: false },
};

// Opened from a buddy's dive QR or link when the app isn't installed; with the app, the same link opens in it.
export default async function SharedDivePage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;

  return (
    <>
      <BubbleBackground />
      <main className="relative flex flex-1 items-center justify-center px-4 py-16">
        <div className="flex w-full max-w-sm flex-col">
          <SharedDiveCard id={id} />

          <h2 className="mt-8 font-serif text-2xl font-semibold">Dived together?</h2>
          <p className="mt-2 text-white/75">
            Install DiveBubble and open this link again: the dive will appear in your log.
          </p>

          <div className="mt-8 hidden flex-col items-center gap-3 md:flex">
            <div className="rounded-2xl bg-white p-3">
              <AppQrCode size={140} />
            </div>
            <p className="text-sm text-white/60">Scan to get the app</p>
          </div>

          <div className="mt-8 flex items-center justify-center gap-3 md:hidden">
            <StoreBadge
              href={APP_STORE_URL}
              live={APP_LINKS_LIVE}
              src="/images/app-store-badge.svg"
              alt="Download on the App Store"
              width={150}
              height={50}
            />
            <StoreBadge
              href={GOOGLE_PLAY_URL}
              live={APP_LINKS_LIVE}
              src="/images/google-play-badge.svg"
              alt="Get it on Google Play"
              width={169}
              height={50}
              tag="Beta"
            />
          </div>
        </div>
      </main>
    </>
  );
}
