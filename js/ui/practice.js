// Practice: you choose topic, format and difficulty, the library shuffles.
import { FORMATS, LEVELS, SESSIONS, codeForMatlab, joinCode, matching, pick, pickLong, settle, spareFor, weakKeys } from '../library.js';
import { markShown, progress, recordRun, saveSettings, settings } from '../progress/store.js';
import { loadUnits } from './content.js';
import { typingPage } from './typing-page.js';
import { h } from './dom.js';

const trail = []; // the texts of this visit, so Previous can bring them back
const HINTS = { exact: 'A mistake starts the line again.', memory: 'Read a line, then type its code from memory. A mistake shows it again.' };
let finished = true; // is the newest text typed to the end?

export async function practiceView(number, reload) {
  const units = await loadUnits();
  const all = units.flatMap((u) => u.practice);
  const choice = settle(all, settings().choice);
  const at = Number(number ?? Math.max(0, trail.length - (finished ? 0 : 1))) || 0; // no number: the text in progress, or a new one

  const select = (name, label, options) => h('label', {}, h('span', { class: 'sr-only' }, label),
    h('select', { onchange: (e) => {
      saveSettings({ choice: settle(all, { ...settings().choice, [name]: e.target.value }, name) });
      trail.length = at; // the new choice replaces this text
      reload();
    } }, options.map(([v, text]) => h('option', { value: v, selected: v === choice[name] }, text))));
  const pool = matching(all, choice);
  const left = [
    select('topic', 'Topic', [['any', 'Any topic'], ...units.map((u) => [String(u.n), `${u.n}. ${u.name}`])]),
    select('format', 'Format', [['any', 'Any format'], ...FORMATS]),
    select('level', 'Difficulty', [['any', 'Any difficulty'], ...LEVELS]),
    select('keys', 'Keys', [['all', 'All keys'], ['weak', 'My weak keys']]),
    select('session', 'Session', SESSIONS),
    h('span', { class: 'muted count' }, `${pool.length} ${pool.length === 1 ? 'exercise' : 'exercises'}`),
  ];

  const minutes = Number(choice.session) || 0;
  const weak = weakKeys(progress().keys);
  if (!trail[at]) {
    const options = { keys: weak, onlyKeys: choice.keys === 'weak', last: trail[at - 1] ?? [], spare: spareFor(all, choice) };
    // 700 characters a minute is faster than 130 WPM.
    // shortcut: a copied timed text can have functions in its middle, which needs MATLAB R2024a. Move them to the end if someone runs timed texts.
    trail[at] = minutes ? pickLong(pool, progress().shown, minutes * 700, options) : pick(pool, progress().shown, options);
    if (!minutes) markShown(trail[at].map((x) => x.id));
    finished = false;
  }
  const items = trail[at];
  const filled = choice.level !== 'any' && items.some((x) => x.level !== choice.level);
  return typingPage({
    title: 'Practice', nav: 'practice', left, reload,
    code: joinCode(items), copyText: codeForMatlab(items),
    minutes, exact: choice.session === 'exact', memory: choice.session === 'memory',
    hint: HINTS[choice.session] ?? (filled ? `This topic has few ${choice.level} exercises, so other levels fill the text.` : choice.keys !== 'weak' ? '' : weak ? `Your weak keys: ${[...weak].join(' ')}` : 'No weak keys found yet. Type a few texts first.'),
    next: `#/practice/${at + 1}`, previous: at > 0 && `#/practice/${at - 1}`,
    kind: choice.session === 'text' ? items[0].format : choice.session,
    record: (stats, engine) => {
      if (at === trail.length - 1) finished = true;
      const typed = items.filter((_, i) => joinCode(items.slice(0, i + 1)).length <= engine.pos); // a timed session may stop earlier
      if (minutes) markShown(typed.map((x) => x.id));
      recordRun({ source: 'practice', kind: choice.session === 'text' ? items[0].format : choice.session, items: typed }, stats, engine);
    },
  });
}
