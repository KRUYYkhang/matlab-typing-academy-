// Settings and progress, kept in this browser only.
// shortcut: localStorage holds the last 200 runs, move to IndexedDB when full history is needed.
const SETTINGS = 'mta.settings';
const PROGRESS = 'mta.progress';
const TEXTS = 'mta.texts';
const MAX_RUNS = 200;

const emptyProgress = () => ({ version: 1, last: null, lessons: {}, runs: [], keys: {} });
const defaults = { theme: 'system', codeSize: 20, physicalKeyboard: null, keyboard: true, hands: true };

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

export const settings = () => read(SETTINGS, defaults);
export const saveSettings = (change) => write(SETTINGS, { ...settings(), ...change });
export const progress = () => read(PROGRESS, emptyProgress());
export const resetProgress = () => write(PROGRESS, emptyProgress());

// Always re-reads first, so two open tabs do not wipe each other's work.
function update(change) {
  const p = progress();
  change(p);
  write(PROGRESS, p);
}

const lessonOf = (p, id) => (p.lessons[id] ??= { steps: {}, answers: {} });

export const visit = (lesson, step) => update((p) => { p.last = { lesson, step }; });
export const finishStep = (lesson, step) => update((p) => { lessonOf(p, lesson).steps[step] = true; });

// Only the first answer counts, so the score shows what was understood without help.
export const recordAnswer = (lesson, question, right) => update((p) => { lessonOf(p, lesson).answers[question] ??= right; });

export const recordRun = (lesson, stats, keys) => update((p) => {
  p.runs.push({ at: Date.now(), lesson, wpm: stats.wpm, accuracy: stats.accuracy, errors: stats.errors, ms: stats.ms });
  p.runs = p.runs.slice(-MAX_RUNS);
  for (const [ch, k] of Object.entries(keys)) {
    const total = (p.keys[ch] ??= { n: 0, miss: 0, ms: 0, timed: 0, wrote: {} });
    for (const f of ['n', 'miss', 'ms', 'timed']) total[f] += k[f];
    for (const [w, n] of Object.entries(k.wrote)) total.wrote[w] = (total.wrote[w] ?? 0) + n;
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
