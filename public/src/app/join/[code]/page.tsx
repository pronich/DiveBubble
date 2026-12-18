import Image from "next/image";
import type { Metadata } from "next";
import { BubbleBackground } from "@/components/BubbleBackground";
import { AppQrCode } from "@/components/AppQrCode";
import { StoreBadge } from "@/components/StoreBadge";
import { APP_LINKS_LIVE, APP_STORE_URL, GOOGLE_PLAY_URL } from "@/config/appLaunch";

export const metadata: Metadata = {
  title: "Trip invite",
};

// Old trip invite links still land here; trips are gone since 2.0, so it points to the dive log instead.
export default function JoinPage() {
  return (
    <>
      <BubbleBackground />
      <main className="relative flex flex-1 items-center justify-center px-6 py-20">
        <div className="flex w-full max-w-sm flex-col items-center text-center">
          <Image src="/images/logo.png" alt="" width={72} height={72} className="rounded-2xl shadow-lg" />
          <h1 className="mt-6 font-serif text-3xl font-semibold">Trips have moved on</h1>
          <p className="mt-3 text-white/75">
            This link was an invite to a dive trip. DiveBubble is now a simple dive log, and trips are no longer in
            the app. Load dives from your computer and link them with your buddies by QR.
          </p>

          <div className="mt-10 hidden flex-col items-center gap-3 md:flex">
            <div className="rounded-2xl bg-white p-3">
              <AppQrCode size={140} />
            </div>
            <p className="text-sm text-white/60">Don&apos;t have the app yet? Scan to get it</p>
          </div>

          <div className="mt-10 flex items-center justify-center gap-3 md:hidden">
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
