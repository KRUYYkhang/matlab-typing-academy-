// The full-window typing page: a thin row with choices and numbers, the code, the keyboard guide, the result and the Esc menu.
import { settings, saveSettings, progress } from '../progress/store.js';
import { createTypingArea } from './typing-area.js';
import { createKeyboard } from './keyboard.js';
import { strokeFor } from './keyboard-layout.js';
import { toggleSound } from './sound.js';
import { applySettings, toggleTheme } from './theme.js';
import { clock, copyButton, h, keySign, listing, percent, signFor } from './dom.js';

export const TARGET = 0.95;
const isField = (el) => el.matches?.('input, select, textarea');

// left: what stands at the start of the thin row. next and previous are addresses; nextLabel names the next step.
// kind groups the results that can be compared. record(stats, engine) saves the run.
export function typingPage({ title, nav, left, code, copyText = code, copyLabel, plain, notRun = true, minutes, exact, memory, hint, next, nextLabel = 'Next text', previous, kind, record, reload }) {
  const heading = h('h1', { tabindex: '-1', class: 'sr-only' }, title);
  const copy = () => copyButton(copyText, copyLabel);

  const touchOnly = matchMedia('(pointer: coarse)').matches && !matchMedia('(any-pointer: fine)').matches;
  if (touchOnly && !settings().physicalKeyboard) {
    return { title, nav, el: h('div', { class: 'stack page' }, h('h1', { tabindex: '-1' }, title), h('div', { class: 'row' }, left),
      h('p', {}, 'Typing is made for a laptop or an attached keyboard. Here you can read the code and copy it.'),
      h('div', { class: 'row' }, h('a', { class: 'btn primary', href: next, 'data-next': true }, nextLabel), copy(),
        h('button', { class: 'btn', type: 'button', onclick: () => { saveSettings({ physicalKeyboard: true }); reload(); } }, 'I have a keyboard attached')),
      listing(code.split('\n'))) };
  }

  // Numbers
  const value = {};
  const stat = (name, label) => h('div', {}, (value[name] = h('dd', {}, '–')), h('dt', {}, label));
  const stats = h('dl', { class: 'stats' }, stat('wpm', 'WPM'), stat('accuracy', 'accuracy'), stat('errors', 'errors'), stat('time', minutes ? 'left' : 'time'));
  const done = h('b');
  const coach = h('p', { class: 'coach', id: 'coach' });

  // Keyboard guide
  const board = createKeyboard({ hands: settings().hands });
  const finger = h('p', { class: 'finger' });
  const guide = h('section', { class: 'guide', 'aria-label': 'Keyboard guide' }, finger, board.el);
  function showGuide(on) {
    guide.hidden = !on;
    if (area.el.isConnected) area.draw();
  }

  const area = createTypingArea({
    code, copyText, plain, exact, memory, intro: exact || memory ? hint : undefined, limit: minutes ? minutes * 60_000 : undefined,
    onChange: (now, key, message) => {
      value.wpm.textContent = now.wpm === null ? '–' : Math.round(now.wpm);
      value.accuracy.textContent = percent(now.accuracy);
      value.errors.textContent = now.errors;
      value.time.textContent = clock(minutes ? Math.max(0, minutes * 60_000 - now.ms) : now.ms);
      done.style.clipPath = `inset(0 ${100 - 100 * (minutes ? Math.min(1, now.ms / (minutes * 60_000)) : now.correct / now.total)}% 0 0)`;
      coach.classList.toggle('bad', Boolean(message.bad));
      coach.setAttribute('aria-live', message.text.length ? 'polite' : 'off');
      coach.replaceChildren(h('span', {}, ...(message.text.length ? message.text : [hint ?? ''])));
      if (guide.hidden) return;
      board.show(key);
      const stroke = key && strokeFor(key);
      finger.replaceChildren(...(stroke
        ? [h('strong', {}, stroke.combo.join(' + ')), ` ${stroke.finger}${stroke.shift ? `, ${stroke.shift.finger[0] === 'l' ? 'left' : 'right'} little finger on Shift` : ''}`]
        : ['']));
    },
    onDone: (now, engine) => { showResult(now, engine, record(now, engine)); },
  });

  // Result
  const result = h('section', { class: 'result', hidden: true, tabindex: '-1', 'aria-label': 'Result' });
  const go = (address) => { location.hash = address; };
  const again = () => { result.hidden = true; area.reset(); area.focus(); };

  function showResult(now, engine) {
    const same = progress().runs.filter((r) => r.kind === kind);
    const before = same.at(-2);
    const best = Math.max(0, ...same.filter((r) => r.accuracy >= TARGET).map((r) => r.wpm ?? 0));
    const missed = (list) => Object.entries(list).filter(([, k]) => k.miss).sort((a, b) => b[1].miss - a[1].miss).slice(0, 5)
      .flatMap(([text, k]) => [h('span', {}, h('kbd', {}, [...text].map(signFor).join('')), ` ${k.miss}×`)]);
    const keys = missed(engine.keys);
    const pairs = missed(engine.pairs);
    const fact = (label, text) => h('div', {}, h('dd', {}, text), h('dt', {}, label));
    const nextLink = h('a', { class: 'btn primary', href: next }, nextLabel, keySign('Enter'));
    // Many people press Enter after the last character. Wait a moment so that does not skip the result.
    setTimeout(() => nextLink.setAttribute('data-next', ''), 800);
    result.replaceChildren(
      h('div', { class: 'row wide' },
        h('h2', {}, now.accuracy >= TARGET ? 'Clean run' : 'Finished'),
        h('dl', { class: 'facts-row' }, fact('WPM', now.wpm === null ? '–' : Math.round(now.wpm)), fact('CPM', now.cpm === null ? '–' : Math.round(now.cpm)), fact('accuracy', percent(now.accuracy)),
          fact('errors', now.errors), fact('time', clock(now.ms)),
          fact('previous WPM', before?.wpm ? Math.round(before.wpm) : '–'), fact('best WPM', best ? Math.round(best) : '–'))),
      now.accuracy >= TARGET ? '' : h('p', {}, 'Aim for 95% accuracy first. Go slower and look at each symbol. You can also go on.'),
      keys.length ? h('p', { class: 'row' }, 'Keys to watch', keys, pairs.length ? 'Pairs to watch' : '', pairs) : '',
      h('div', { class: 'row' }, nextLink, h('button', { class: 'btn', type: 'button', onclick: again }, 'Type it again', keySign('R'))));
    result.hidden = false;
    area.draw();
    result.focus({ preventScroll: true });
  }

  // Esc menu. Each entry also works with its letter while the menu is open.
  const flip = (name) => { const on = !settings()[name]; saveSettings({ [name]: on }); return on; };
  const entries = [
    ['r', 'Restart', again],
    ['n', 'Next', () => go(next)],
    previous && ['p', 'Previous', () => go(previous)],
    ['f', 'Focus mode on or off', () => { flip('focus'); applySettings(); area.draw(); }],
    ['k', 'Keyboard and finger guide', () => showGuide(flip('guide'))],
    ['s', 'Sound on or off', toggleSound],
    ['t', 'Dark or light mode', toggleTheme],
    [',', 'Settings', () => go('#/settings')],
  ].filter(Boolean);
  const choose = (run) => { menu.close(); run(); };
  const menu = h('dialog', { class: 'menu', 'aria-label': 'Menu', onkeydown: (e) => {
    const entry = entries.find(([key]) => key === e.key.toLowerCase());
    if (!entry || e.ctrlKey || e.metaKey || e.altKey) return;
    e.preventDefault();
    choose(entry[2]);
  } }, entries.map(([key, label, run]) => h('button', { type: 'button', onclick: () => choose(run) }, h('kbd', {}, key.toUpperCase()), label)),
  h('button', { type: 'button', onclick: () => menu.close() }, h('kbd', {}, 'Esc'), 'Back to typing'));
  menu.addEventListener('close', () => { if (menu.isConnected && !area.isDone()) area.focus(); });

  // Keyboard capture: any key that writes something goes to the code, wherever the focus is.
  function onKey(e) {
    if (menu.open || e.isComposing || !e.key) return; // password managers send keys without a name
    if (e.key === 'Escape') { e.preventDefault(); menu.showModal(); return; }
    if (e.target === area.input || isField(e.target)) return;
    if ((e.ctrlKey || e.metaKey || e.altKey) && !e.getModifierState('AltGraph')) return; // browser shortcuts stay as they are
    if (area.isDone()) {
      if (e.key.toLowerCase() === 'r' && !e.target.closest('button, a')) { e.preventDefault(); again(); }
      return;
    }
    if ((e.key === ' ' || e.key === 'Enter') && e.target.closest?.('button, a')) return; // these press the button
    if (e.key.length === 1 || ['Enter', 'Backspace', 'Dead', 'Process', 'Unidentified'].includes(e.key)) area.focus();
  }
  // A mouse click on anything but a field gives the keyboard back to the code. Selected code stays selected, to copy it.
  function onClick(e) {
    if (e.detail && !menu.open && !area.isDone() && area.el.isConnected && !isField(e.target) && getSelection().isCollapsed) area.focus();
  }

  showGuide(settings().guide);
  return {
    title, nav, desk: true,
    el: h('div', { class: 'desk' }, heading,
      h('div', { class: 'status' }, h('div', { class: 'choices' }, left), stats),
      h('div', { class: 'strip', 'aria-hidden': 'true' }, done),
      area.el, result, guide,
      h('div', { class: 'under' }, h('button', { class: 'plain', type: 'button', onclick: () => menu.showModal() }, h('kbd', {}, 'Esc'), 'Menu'), coach,
        notRun && h('span', { class: 'tag', title: 'This code ran in GNU Octave. Nobody has reported a run in MATLAB yet.' }, 'Not yet run in MATLAB'), copy()),
      menu),
    start: () => {
      addEventListener('keydown', onKey);
      addEventListener('click', onClick);
      area.draw();
      area.focus();
    },
    cleanup: () => {
      removeEventListener('keydown', onKey);
      removeEventListener('click', onClick);
      area.destroy();
    },
  };
}
