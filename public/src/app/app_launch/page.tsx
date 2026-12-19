import Image from "next/image";
import type { Metadata } from "next";
import { BubbleBackground } from "@/components/BubbleBackground";
import { StoreLinks } from "@/components/StoreLinks";

// Reached only when next.config.ts's User-Agent redirect doesn't fire (desktop, bots, or APP_LINKS_LIVE off) — iOS/Android visitors go straight to their store instead.
export const metadata: Metadata = {
  title: "Get the App",
};

export default function AppLaunchPage() {
  return (
    <>
      <BubbleBackground />
      <main className="relative flex flex-1 items-center justify-center px-6 py-20">
        <div className="flex w-full max-w-sm flex-col items-center text-center">
          <Image src="/images/logo.png" alt="" width={72} height={72} className="rounded-2xl shadow-lg" />
          <h1 className="mt-6 font-serif text-3xl font-semibold">DiveBubble</h1>
          <p className="mt-3 text-white/75">A simple dive log. Load dives from your computer and link them with your buddies.</p>

          <StoreLinks className="mt-8" qrCaption="Scan to open on your phone" />
        </div>
      </main>
    </>
  );
}
