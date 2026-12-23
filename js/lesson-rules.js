// Text checks for the exercises. They compare text only: this site cannot run MATLAB.

const squeeze = (s) => s.replace(/\s+/g, '');

export const matchesBlank = (value, accept) => accept.some((a) => squeeze(a) === squeeze(value));

// Ignores spaces, a trailing comment and the final semicolon.
const statement = (s) => squeeze(s.replace(/%.*$/, '')).replace(/;$/, '');

export const matchesFix = (line, value, fixes) =>
  fixes.some((f) => f.line === line && f.accept.some((a) => statement(a) === statement(value)));

export function matchesNumber(value, answer, tolerance) {
  const text = value.trim().replace(',', '.');
  return text !== '' && Math.abs(Number(text) - answer) <= tolerance;
}

// Git on Windows may change line endings, and a final empty line should not have to be typed.
export const cleanCode = (text) => text.replace(/\r\n/g, '\n').trimEnd();

// The script without its explanation lines (whole-line comments after the title).
// Questions use this version, because the explanations would give the answers away.
export const withoutExplanations = (code) => code.split('\n').filter((line, i) => i === 0 || !line.startsWith('%')).join('\n');
