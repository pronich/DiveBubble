import type { Locale } from "@/i18n/config";
import da from "./da";
import de from "./de";
import en, { type Dictionary } from "./en";
import es from "./es";
import fr from "./fr";
import ru from "./ru";
import sv from "./sv";

const DICTIONARIES: Record<Locale, Dictionary> = { en, ru, es, de, da, sv, fr };

export type { Dictionary };
export const getDictionary = (lang: Locale) => DICTIONARIES[lang];
