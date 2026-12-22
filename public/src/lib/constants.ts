export const ADMIN_URL = "https://admin.divebubble.io";

export const API_URL = process.env.NEXT_PUBLIC_API_URL ?? "https://api.divebubble.io";

export const SUPPORT_EMAIL = "support@divebubble.io";

// Same legal entity as foreignreader_public — no separate company set up for DiveBubble yet.
export const COMPANY = {
  legalName: "NP Platforms",
  legalForm: "a Danish sole proprietorship",
  cvr: "44888548",
  address: "Martha Christensens Vej 29, 6. tv., 2300 Copenhagen S, Denmark",
  website: "divebubble.io",
};

// Effective date of the current Terms (and Privacy Policy until it changed on its own); set to the day a version goes live.
export const LEGAL_EFFECTIVE_DATE = "19 December 2026";
// Privacy changed on its own when dive originals started being kept.
export const PRIVACY_EFFECTIVE_DATE = "22 December 2026";
