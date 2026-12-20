// Single switch gating both the store badges and the /app_launch redirect — flip via the Vercel env var once Apple approves, so both platforms launch together rather than trickling out.
// True while 2.0 is in store review: the site shows "Coming soon" instead of the QR and badges. Set to false once both stores approve.
export const APP_IN_REVIEW = false;

export const APP_LINKS_LIVE = !APP_IN_REVIEW && process.env.APP_LINKS_LIVE === "true";

// Top banner about the switch from trips to a dive log.
export const SHOW_PIVOT_BANNER = false;

export const APP_STORE_URL = "https://apps.apple.com/app/id6792323983";
export const GOOGLE_PLAY_URL = "https://play.google.com/store/apps/details?id=io.divebubble.app";
export const APP_LAUNCH_URL = "https://divebubble.io/app_launch";
