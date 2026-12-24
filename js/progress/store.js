// Settings, progress and texts, kept in this browser only.
// shortcut: localStorage holds the last 200 runs, move to IndexedDB when full history is needed.
const SETTINGS = 'mta.settings';
const PROGRESS = 'mta.progress';
const TEXTS = 'mta.texts';
export const MAX_RUNS = 200;

export const emptyProgress = () => ({ version: 2, runs: [], keys: {}, pairs: {}, days: {}, done: {}, shown: {}, concepts: {} });
export const defaults = {
  theme: 'system', codeSize: 22, physicalKeyboard: null, guide: false, hands: true, focus: false,
  sound: false, soundKind: 'deep', volume: 60,
  choice: { topic: '1', format: 'line', level: 'easy', keys: 'all', session: 'text' },
};

const memory = {}; // holds only what the browser refused to save

function read(name, fallback) {
  if (memory[name]) return memory[name];
  let raw;
  try { raw = localStorage.getItem(name); } catch { return fallback; }
  if (!raw) return fallback;
  try {
    return { ...fallback, ...JSON.parse(raw) };
  } catch {
    write(`${name}.damaged`, raw); // keep a copy instead of silently overwriting it
    return fallback;
  }
}

function write(name, value) {
  try {
    localStorage.setItem(name, typeof value === 'string' ? value : JSON.stringify(value));
    delete memory[name];
  } catch {
    memory[name] = value;
  }
  document.getElementById('save-warning').hidden = !Object.keys(memory).length;
}

export const dayKey = (d) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;

export const settings = () => {
  const s = read(SETTINGS, defaults);
  return { ...s, choice: { ...defaults.choice, ...s.choice }, codeSize: { 17: 18, 20: 22, 24: 26 }[s.codeSize] ?? s.codeSize }; // sizes of the first version
};
export const saveSettings = (change) => write(SETTINGS, { ...settings(), ...change });

// Progress saved by the first version is kept as a copy, then used with the new fields added.
export function progress() {
  const p = read(PROGRESS, emptyProgress());
  if (p.version === 2) return p;
  write(`${PROGRESS}.v1`, { ...p });
  const next = { ...p, version: 2, days: {} };
  for (const r of p.runs) addDay(next.days, r);
  write(PROGRESS, next);
  return next;
}
export const resetProgress = () => write(PROGRESS, emptyProgress());

function addDay(days, run) {
  const day = (days[dayKey(new Date(run.at))] ??= { runs: 0, ms: 0 });
  day.runs++;
  day.ms += run.ms;
}

// Always re-reads first, so two open tabs do not wipe each other's work.
function update(change) {
  const p = progress();
  change(p);
  write(PROGRESS, p);
}

export const markShown = (ids) => update((p) => { for (const id of ids) p.shown[id] = (p.shown[id] ?? 0) + 1; });

// run: { source, kind, items }. kind groups results that can be compared. lesson is set for lessons only.
export const recordRun = ({ source, kind, items = [], lesson }, stats, { keys, pairs }) => update((p) => {
  const run = { at: Date.now(), source, kind, wpm: stats.wpm, accuracy: stats.accuracy, errors: stats.errors, ms: stats.ms };
  p.runs = [...p.runs, run].slice(-MAX_RUNS);
  addDay(p.days, run);
  if (lesson) p.done[lesson] = Math.max(Number(p.done[lesson]) || 0, stats.accuracy);
  for (const x of items) for (const c of x.concepts) p.concepts[`${x.unit} ${c}`] = (p.concepts[`${x.unit} ${c}`] ?? 0) + 1;
  for (const [ch, k] of Object.entries(keys)) {
    const total = (p.keys[ch] ??= { n: 0, miss: 0, ms: 0, timed: 0, wrote: {} });
    for (const f of ['n', 'miss', 'ms', 'timed']) total[f] += k[f];
    for (const [w, n] of Object.entries(k.wrote)) total.wrote[w] = (total.wrote[w] ?? 0) + n;
  }
  for (const [two, k] of Object.entries(pairs)) {
    const total = (p.pairs[two] ??= { n: 0, miss: 0 });
    total.n += k.n;
    total.miss += k.miss;
  }
});

export const texts = () => read(TEXTS, { items: [] }).items;
export const deleteText = (id) => write(TEXTS, { items: texts().filter((t) => t.id !== id) });

// A new text goes first. An edited one keeps its place.
export function saveText({ id, name, text }) {
  const items = [...texts()];
  const at = items.findIndex((t) => t.id === id);
  const item = { id: at === -1 ? Date.now().toString(36) : id, name, text };
  if (at === -1) items.unshift(item);
  else items[at] = item;
  write(TEXTS, { items });
  return item.id;
}

export const everything = () => ({ settings: settings(), progress: progress(), texts: texts() });
// Replaces all saved data. What was there before is kept once, under its own name.
export function replaceEverything(data) {
  write('mta.before-import', everything());
  write(SETTINGS, data.settings);
  write(PROGRESS, data.progress);
  write(TEXTS, { items: data.texts });
}
