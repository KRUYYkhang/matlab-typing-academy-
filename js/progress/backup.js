// Backup files: one JSON file with settings, progress and texts.
import { MAX_CHARS } from '../custom-text.js';
import { MAX_RUNS, defaults, emptyProgress } from './store.js';

const APP = 'matlab-typing-academy';
export const makeBackup = (data, now = new Date()) => JSON.stringify({ app: APP, version: 2, saved: now.toISOString(), ...data });

const isObject = (v) => typeof v === 'object' && v !== null && !Array.isArray(v);
const count = (v) => Number.isFinite(v) && v >= 0;
const part = (v) => v === null || (Number.isFinite(v) && v >= 0);
// Keeps only the entries that pass the test, so a damaged or edited file cannot break the pages.
const only = (object, test, clean = (v) => v) => Object.fromEntries(Object.entries(isObject(object) ? object : {}).filter(([k, v]) => k !== '__proto__' && test(v, k)).map(([k, v]) => [k, clean(v)]));

// Returns { error } or { saved, data } with data ready for replaceEverything().
export function readBackup(text) {
  let raw;
  try { raw = JSON.parse(text); } catch { return { error: 'This file is not a backup. It cannot be read as JSON.' }; }
  if (!isObject(raw) || raw.app !== APP) return { error: 'This file is not a backup of this site.' };
  if (raw.version !== 2) return { error: `This backup has version ${raw.version}. This site reads version 2.` };
  if (!isObject(raw.progress) || !Array.isArray(raw.progress.runs) || !Array.isArray(raw.texts) || !isObject(raw.settings)) return { error: 'This backup is not complete.' };
  const p = raw.progress;
  const s = only(raw.settings, (v, k) => k in defaults && (k === 'choice' ? isObject(v) : ['string', 'number', 'boolean'].includes(typeof v) || v === null));
  return {
    saved: raw.saved,
    data: {
      settings: { ...defaults, ...s, theme: ['dark', 'light'].includes(s.theme) ? s.theme : 'system', codeSize: [18, 22, 26].includes(s.codeSize) ? s.codeSize : defaults.codeSize,
        sound: s.sound === true, soundKind: ['clicky', 'soft'].includes(s.soundKind) ? s.soundKind : 'deep', volume: count(s.volume) && s.volume <= 100 ? s.volume : defaults.volume,
        choice: { ...defaults.choice, ...only(s.choice, (v, k) => k in defaults.choice && typeof v === 'string') } },
      progress: {
        ...emptyProgress(),
        runs: p.runs.filter((r) => isObject(r) && count(r.at) && count(r.ms) && part(r.wpm) && part(r.accuracy) && count(r.errors)).slice(-MAX_RUNS)
          .map((r) => ({ at: r.at, source: String(r.source), kind: String(r.kind), wpm: r.wpm, accuracy: r.accuracy, errors: r.errors, ms: r.ms })),
        keys: only(p.keys, (k, ch) => [...ch].length === 1 && isObject(k) && count(k.n) && count(k.miss) && count(k.ms) && count(k.timed), (k) => ({ n: k.n, miss: k.miss, ms: k.ms, timed: k.timed, wrote: only(k.wrote, count) })),
        pairs: only(p.pairs, (k, two) => [...two].length === 2 && isObject(k) && count(k.n) && count(k.miss), (k) => ({ n: k.n, miss: k.miss })),
        days: only(p.days, (d, day) => /^\d{4}-\d\d-\d\d$/.test(day) && isObject(d) && count(d.runs) && count(d.ms), (d) => ({ runs: d.runs, ms: d.ms })),
        done: only(p.done, (v) => v === true || count(v)),
        shown: only(p.shown, count),
        concepts: only(p.concepts, count),
      },
      texts: raw.texts.filter((t) => isObject(t) && [t.id, t.name, t.text].every((v) => typeof v === 'string') && /^\w+$/.test(t.id) && t.text && t.text.length <= MAX_CHARS)
        .map(({ id, name, text: body }) => ({ id, name: name.slice(0, 80), text: body })),
    },
  };
}
