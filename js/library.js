// Reads the exercise files in courses/matlab/units/ and chooses what to type.
import { tokens } from './matlab-tokens.js';

export const FORMATS = [['line', 'Line'], ['code', 'Code'], ['block', 'Code Block'], ['project', 'Project']];
export const LEVELS = [['easy', 'Easy'], ['medium', 'Medium'], ['advanced', 'Advanced']];
export const SESSIONS = [['text', 'Full text'], ['1', '1 minute'], ['3', '3 minutes'], ['5', '5 minutes'], ['exact', 'No mistakes'], ['memory', 'From memory']];
const ROWS_PER_TEXT = { line: 10, code: 20, block: 1, project: 1 }; // exercises are added until a text has this many lines

// Share of symbols in the code, without comments: 0 to 2 points.
export function typingPoints(code) {
  const plain = code.split('\n').flatMap(tokens).filter((t) => t.kind !== 'tok-comment').map((t) => t.text).join('').replace(/\s/g, '');
  const symbols = plain.replace(/[a-z0-9]/gi, '').length / plain.length;
  return symbols > 0.35 ? 2 : symbols >= 0.25 ? 1 : 0;
}
// A short, stable name for a piece of code, used to count how often it was shown.
const hash = (text) => [...text].reduce((n, ch) => (Math.imul(n, 31) + ch.charCodeAt(0)) >>> 0, 7).toString(36);
const levelFor = (score) => (score <= 3 ? 'easy' : score <= 6 ? 'medium' : 'advanced');

// A unit file is a normal .m file. "%% lesson | Title" starts a lesson, "%% practice" starts the practice set, and every
// exercise starts with "%% format points | concepts", for example "%% line 1101 | mod". README.md explains it.
export function parseUnit(file, unit) {
  const lessons = [];
  const practice = [];
  let list = practice;
  for (const part of file.replace(/\r\n/g, '\n').split(/^%% /m).slice(1)) {
    const cut = part.indexOf('\n');
    const head = part.slice(0, cut).trim();
    const lesson = head.match(/^lesson \| (.+)$/);
    if (lesson) { list = []; lessons.push({ unit, title: lesson[1], items: list }); continue; }
    if (head === 'practice') { list = practice; continue; }
    const m = head.match(/^(line|code|block|project) ([012]{4})(?: (R20\d\d[ab]))? \| (.+)$/);
    if (!m) throw new Error(`Unit ${unit}: cannot read "%% ${head}"`);
    const body = part.slice(cut + 1).trim();
    const at = body.indexOf('\n%>\n'); // lines above this mark only prepare variables
    const code = at === -1 ? body : body.slice(at + 4);
    const score = [...m[2]].reduce((sum, d) => sum + Number(d), 0) + typingPoints(code);
    list.push({ id: `${unit}-${hash(code)}`, unit, format: m[1], score, level: levelFor(score), release: m[3] ?? null,
      concepts: m[4].split(', '), setup: at === -1 ? '' : body.slice(0, at), code });
  }
  return { lessons, practice };
}

// Lines follow each other directly. Longer pieces are separated by an empty line.
export const joinCode = (items, part = (x) => x.code) =>
  items.map((x, i) => (i ? (x.format === 'line' && items[i - 1].format === 'line' ? '\n' : '\n\n') : '') + part(x)).join('');
// What Copy gives: the variables that a line needs are added, so it runs in MATLAB.
export const codeForMatlab = (items) => joinCode(items, (x) => (x.setup ? `${x.setup}\n${x.code}` : x.code));

export const matching = (all, { topic, format, level }) => all.filter((x) =>
  (topic === 'any' || x.unit === Number(topic)) && (format === 'any' || x.format === format) && (level === 'any' || x.level === level));

// Not every topic has a project at every level. The setting that was changed last stays, the others open up until something fits.
export function settle(all, choice, changed) {
  const now = { ...choice };
  for (const name of { topic: ['level', 'format'], format: ['topic', 'level'], level: ['topic', 'format'] }[changed] ?? ['level', 'format', 'topic']) {
    if (matching(all, now).length) break;
    now[name] = 'any';
  }
  return now;
}

// Some topics have only a few exercises at one level. These fill the text then: other levels of the same topic, the nearest first.
export const spareFor = (all, choice) => ({ easy: ['medium', 'advanced'], medium: ['easy', 'advanced'], advanced: ['medium', 'easy'] }[choice.level] ?? [])
  .map((level) => matching(all, { ...choice, level }));

const share = (text, keys) => [...text].filter((ch) => keys.includes(ch)).length / text.length;

// Picks the exercises for one text. The ones shown least often come first, so nothing returns before the rest had a turn.
// keys are the user's weak keys: with onlyKeys every pick looks for them, otherwise about one in three does.
export function pick(pool, shown, { keys = '', onlyKeys = false, last = [], spare = [], random = Math.random } = {}) {
  if (!pool.length) return [];
  const chosen = [];
  const hasFunction = (x) => /^function/m.test(x.code); // MATLAB wants functions at the end of a script
  const formats = [...new Set(pool.map((x) => x.format))];
  const format = formats[Math.floor(random() * formats.length)];
  let rest = pool.filter((x) => x.format === format);
  let before = last.at(-1);
  const more = spare.map((list) => list.filter((x) => x.format === format));
  while (!chosen.length || joinCode(chosen).split('\n').length < ROWS_PER_TEXT[format]) {
    while (!rest.length && more.length) rest = more.shift().filter((x) => !(hasFunction(x) && chosen.some(hasFunction)));
    if (!rest.length) break;
    const wantKeys = keys && (onlyKeys || random() < 1 / 3);
    const least = Math.min(...rest.map((x) => shown[x.id] ?? 0));
    const fresh = onlyKeys ? rest : rest.filter((x) => (shown[x.id] ?? 0) === least);
    const other = fresh.filter((x) => !last.includes(x) && !x.concepts.some((c) => before?.concepts.includes(c)));
    const from = other.length ? other : fresh;
    const next = wantKeys
      ? from.map((x) => [share(x.code, keys) * (0.5 + random()) / (1 + (shown[x.id] ?? 0)), x]).sort((a, b) => b[0] - a[0])[0][1]
      : from[Math.floor(random() * from.length)];
    chosen.push(next);
    rest = rest.filter((x) => x !== next && !(hasFunction(next) && hasFunction(x)));
    before = next;
  }
  return chosen.sort((a, b) => hasFunction(a) - hasFunction(b));
}

// Enough text for a timed session: one pick after the other until it is long enough.
export function pickLong(pool, shown, length, options) {
  const count = { ...shown };
  let items = [];
  while (pool.length && joinCode(items).length < length) {
    const more = pick(pool, count, { ...options, last: items.slice(-6) });
    for (const x of more) count[x.id] = (count[x.id] ?? 0) + 1;
    items = items.concat(more);
  }
  return items;
}

// Lines that use the given keys often, for the key drills.
export function pickLines(lines, count, keys, random = Math.random) {
  return lines.map((x) => [share(x.code, keys) * random(), x]).sort((a, b) => b[0] - a[0]).slice(0, count).map(([, x]) => x);
}

// Real MATLAB words that contain the keys, as one comment line. Empty for symbols.
export function pickWords(words, count, keys, random = Math.random) {
  const chosen = words.filter((w) => share(w, keys)).map((w) => [share(w, keys) * random(), w]).sort((a, b) => b[0] - a[0]).slice(0, count);
  return chosen.length ? `% ${chosen.map(([, w]) => w).join(' ')}\n` : '';
}

const worst = (stats, presses) => Object.entries(stats)
  .filter(([text, k]) => text.trim() && k.n >= presses && k.miss >= 2)
  .sort(([, a], [, b]) => b.miss / b.n - a.miss / a.n).slice(0, 5).map(([text]) => text);
// The keys missed most often, worst first. A key needs 10 presses and 2 misses before it counts, a pair needs 5.
export const weakKeys = (keys) => worst(keys, 10).join('');
export const weakPairs = (pairs) => worst(pairs, 5);
