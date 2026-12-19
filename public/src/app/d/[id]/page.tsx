import type { Metadata } from "next";
import { BubbleBackground } from "@/components/BubbleBackground";
import { SharedDiveCard } from "@/components/SharedDiveCard";
import { StoreLinks } from "@/components/StoreLinks";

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

          <StoreLinks className="mt-8" qrCaption="Scan to get the app" />
        </div>
      </main>
    </>
  );
}
