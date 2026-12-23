// Prepares pasted or imported text for typing.
export const MAX_CHARS = 5000; // about 20 minutes of typing, and still fast to draw

// Word processors and web pages use signs that no keyboard key produces. This swaps them for the plain ones.
export const cleanText = (text) => text.normalize('NFC')
  .replace(/\r\n?/g, '\n')
  .replace(/[\u200B-\u200D\u2060\uFEFF\u00AD]/g, '')
  .replace(/[\u2018\u2019\u201A\u2032]/g, "'")
  .replace(/[\u201C\u201D\u201E\u2033]/g, '"')
  .replace(/[\u2010-\u2015\u2212]/g, '-')
  .replace(/\u2026/g, '...')
  .replace(/\t/g, '    ')
  .replace(/[^\S\n]/g, ' ')
  .replace(/ +$/gm, '')
  .replace(/\n{3,}/g, '\n\n')
  .trim();

// Characters that are not on a US keyboard, each listed once.
export const unusualChars = (text) => [...new Set(text.match(/[^\x20-\x7e\n]/gu) ?? [])];

// Older Windows files are often not UTF-8. Returns null when the file is not text at all.
export function decodeFile(bytes) {
  if (bytes.includes(0) || String.fromCharCode(...bytes.slice(0, 5)) === '%PDF-') return null;
  try {
    return new TextDecoder('utf-8', { fatal: true }).decode(bytes);
  } catch {
    return new TextDecoder('windows-1252').decode(bytes);
  }
}
