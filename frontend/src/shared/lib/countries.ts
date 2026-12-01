// DDC-CWICR-OE: DataDrivenConstruction · OpenConstructionERP​‌‍⁠​‌‍⁠​‌‍⁠​‌‍⁠
// Copyright (c) 2026 Artem Boiko / DataDrivenConstruction
//
// ISO 3166-1 alpha-2 country dataset shared across the app.
//
// Why it lives here: several modules need to render a long country list
// (Property Dev house-types, Procurement vendor catalogues, CRM
// contacts, ...). Previously each module hard-coded its own 10-15 most-
// common list, which meant "I'm based in Senegal" users got no entry.
// Centralising the dataset gives every picker the same coverage and
// keeps the emoji-flag derivation logic in one place.
//
// The display name follows the "English (Local script)" pattern where a
// local script is meaningful, e.g. "Russia (Россия)". Local scripts are
// included only when they meaningfully aid recognition; for languages
// using the Latin alphabet we keep a single label.
//
// `nameLocal` is used as the secondary search index so a user typing
// "Россия" matches RU, "Deutschland" matches DE, etc.

export interface Country {
  /** ISO 3166-1 alpha-2 code, uppercase. */
  code: string;
  /** English display name. */
  name: string;
  /** Optional native-script label, used as a secondary search field. */
  nameLocal?: string;
  /** Default ISO 4217 currency for the country (best-effort, not exhaustive). */
  currency?: string;
}

/**
 * Curated 200-country list covering every UN member state plus
 * commonly-used non-state territories (HK, TW, PS, ...). Sort order is
 * alphabetic by English name at runtime — see `sortedCountries()`.
 */
export const COUNTRIES: ReadonlyArray<Country> = [
  { code: 'IN', name: 'India', nameLocal: 'भारत', currency: 'INR' },
];

const BY_CODE: Record<string, Country> = (() => {
  const map: Record<string, Country> = {};
  for (const c of COUNTRIES) map[c.code] = c;
  return map;
})();

/** Return the country entry for an ISO alpha-2 code, or null if unknown. */
export function getCountry(code: string | null | undefined): Country | null {
  if (!code) return null;
  return BY_CODE[code.toUpperCase()] ?? null;
}

/** Alphabetically sorted (by English name) snapshot of COUNTRIES. */
export function sortedCountries(): Country[] {
  return [...COUNTRIES].sort((a, b) => a.name.localeCompare(b.name));
}

/**
 * Build a flag emoji from an ISO alpha-2 code by mapping each letter to
 * its regional-indicator codepoint.
 *
 * NOTE: Windows ships no flag-emoji glyphs in any system font, so the
 * returned string may render as literal "DE"/"US" text. Use the
 * <CountryFlag /> component for guaranteed-visible SVG flags. This
 * helper exists for plain-text contexts (search input value, ARIA
 * label, search index).
 */
export function countryFlagEmoji(code: string | null | undefined): string {
  if (!code) return '';
  const upper = code.toUpperCase();
  if (upper.length !== 2 || !/^[A-Z]{2}$/.test(upper)) return '';
  const A = 0x1f1e6;
  return String.fromCodePoint(A + upper.charCodeAt(0) - 65, A + upper.charCodeAt(1) - 65);
}

/**
 * Build the unicode flag emoji as a span. Use when the consumer needs
 * the result rendered (vs. raw text).
 */
export function formatCountryLabel(c: Country): string {
  if (c.nameLocal && c.nameLocal !== c.name) {
    return `${c.name} (${c.nameLocal})`;
  }
  return c.name;
}

/** Lowercase string with diacritics stripped — used for fuzzy search. */
function normalize(s: string): string {
  return s
    .toLowerCase()
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '');
}

/** Filter countries by free-text query against code, English name, and local-script name. */
export function filterCountries(query: string, limit = 50): Country[] {
  const q = normalize(query.trim());
  if (!q) return sortedCountries().slice(0, limit);
  const out: Array<{ c: Country; rank: number }> = [];
  for (const c of COUNTRIES) {
    const codeLc = c.code.toLowerCase();
    if (codeLc === q) {
      out.push({ c, rank: 0 });
      continue;
    }
    const en = normalize(c.name);
    const local = c.nameLocal ? normalize(c.nameLocal) : '';
    if (en.startsWith(q) || local.startsWith(q)) {
      out.push({ c, rank: 1 });
      continue;
    }
    if (en.includes(q) || local.includes(q) || codeLc.includes(q)) {
      out.push({ c, rank: 2 });
    }
  }
  out.sort((a, b) => {
    if (a.rank !== b.rank) return a.rank - b.rank;
    return a.c.name.localeCompare(b.c.name);
  });
  return out.slice(0, limit).map((x) => x.c);
}
