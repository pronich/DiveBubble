import Link from "next/link";
import { SHOW_PIVOT_BANNER } from "@/config/appLaunch";

// Thin top bar about the switch from trips to a dive log.
export function PivotBanner() {
  if (!SHOW_PIVOT_BANNER) return null;

  return (
    <div className="relative z-50 bg-white px-6 py-2.5 text-center text-sm text-brand-blue">
      DiveBubble is becoming a dive log: trips and chats are going away.{" "}
      <Link href="/faq#trips" className="font-semibold underline underline-offset-2">
        Why the change
      </Link>
    </div>
  );
}
