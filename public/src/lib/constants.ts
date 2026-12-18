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

// Effective date of the current Privacy Policy and Terms; set to the day this version goes live.
export const LEGAL_EFFECTIVE_DATE = "18 December 2026";
