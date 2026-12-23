// Chooses the MATLAB code to type. The code itself is in courses/matlab/.

// Splits a .m file at its "%% Title" lines into { title, code }.
export const sections = (file) => file.replace(/\r\n/g, '\n').split(/^%% /m).slice(1).map((part) => {
  const end = part.indexOf('\n');
  return { title: part.slice(0, end), code: part.slice(end + 1).trimEnd() };
});

// practice_lines.m holds pairs: one comment, then the code it explains.
export function linePairs(file) {
  const rows = sections(file).find((s) => s.title === 'Lines').code.split('\n');
  return Array.from({ length: rows.length / 2 }, (_, i) => ({ why: rows[2 * i], code: rows[2 * i + 1] }));
}

const shuffled = (list, random) => list.map((item) => [random(), item]).sort((a, b) => a[0] - b[0]).map(([, item]) => item);
const share = (text, keys) => [...text].filter((ch) => keys.includes(ch)).length / text.length;

// Random lines. With keys given, lines that use them often are more likely.
export function pickLines(pairs, count, keys = '', random = Math.random) {
  const chosen = keys
    ? pairs.map((p) => [share(p.code, keys) * random(), p]).sort((a, b) => b[0] - a[0]).slice(0, count).map(([, p]) => p)
    : shuffled(pairs, random).slice(0, count);
  return chosen.map((p) => `${p.why}\n${p.code}`).join('\n');
}

// Real MATLAB words that contain the keys, as one comment line. Empty for symbols.
export function pickWords(words, count, keys, random = Math.random) {
  const chosen = words.filter((w) => share(w, keys)).map((w) => [share(w, keys) * random(), w]).sort((a, b) => b[0] - a[0]).slice(0, count);
  return chosen.length ? `% ${chosen.map(([, w]) => w).join(' ')}\n` : '';
}

// Never the same section twice in a row.
export function pickSection(list, previous, random = Math.random) {
  const rest = list.filter((s) => s.title !== previous);
  return rest[Math.floor(random() * rest.length)];
}

// The keys missed most often, worst first. A key needs 10 presses and 2 misses before it counts.
export const weakKeys = (stats) => Object.entries(stats)
  .filter(([ch, k]) => ch.trim() && k.n >= 10 && k.miss >= 2)
  .sort(([, a], [, b]) => b.miss / b.n - a.miss / a.n)
  .slice(0, 5).map(([ch]) => ch).join('');
