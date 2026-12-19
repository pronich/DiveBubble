import type { Metadata } from "next";
import { BubbleBackground } from "@/components/BubbleBackground";
import { StoreLinks } from "@/components/StoreLinks";
import { BuddyInviteText } from "@/components/BuddyInviteText";
import { DiverProfileCard } from "@/components/DiverProfileCard";

export const metadata: Metadata = {
  title: "Buddy Invite",
  robots: { index: false },
};

// A diver's profile link opened without the app: their profile if they opened it, and a way to get the app.
export default async function BuddyInvitePage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  return (
    <>
      <BubbleBackground />
      <main className="relative flex flex-1 items-center justify-center px-6 py-20">
        <div className="flex w-full max-w-sm flex-col items-center text-center">
          <DiverProfileCard id={id} />
          <BuddyInviteText id={id} />

          <StoreLinks className="mt-10" qrCaption="Scan to get the app" />
        </div>
      </main>
    </>
  );
}
