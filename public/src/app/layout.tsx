import type { Metadata } from "next";
import { Fraunces, Inter } from "next/font/google";
import "./globals.css";

// Same font pairing as app/'s AppTextTheme and admin/'s AdminTheme: Fraunces for headings, Inter for body text.
// Fraunces has no Cyrillic, so Russian headings fall back to the browser's serif.
const fraunces = Fraunces({
  variable: "--font-fraunces",
  subsets: ["latin"],
  display: "swap",
});

const inter = Inter({
  variable: "--font-inter",
  subsets: ["latin", "cyrillic"],
  display: "swap",
});

export const metadata: Metadata = {
  metadataBase: new URL("https://divebubble.io"),
  title: {
    default: "DiveBubble",
    template: "%s — DiveBubble",
  },
  description:
    "DiveBubble is a simple dive log. Load dives from your dive computer and link them with your buddies.",
  // og:image/twitter:image come from opengraph-image.tsx; these supply the rest of the link-preview card.
  openGraph: {
    type: "website",
    siteName: "DiveBubble",
    title: "DiveBubble: a dive log that stays simple",
    description:
      "Load dives from your dive computer and link them with your buddies.",
    locale: "en_US",
  },
  twitter: {
    card: "summary_large_image",
    title: "DiveBubble: a dive log that stays simple",
    description:
      "Load dives from your dive computer and link them with your buddies.",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" className={`${fraunces.variable} ${inter.variable} h-full antialiased`}>
      {/* suppressHydrationWarning: the Grammarly browser extension injects
          data-gr-ext-installed/data-new-gr-c-s-check-loaded onto <body> before React
          hydrates — a false-positive mismatch Next.js itself calls out as a known
          extension-caused case, not a real rendering bug. */}
      <body className="min-h-full flex flex-col bg-[#0b3d91] text-white font-sans" suppressHydrationWarning>
        {children}
      </body>
    </html>
  );
}
