// Connects the typing engine to the screen: draws the code, catches keys, shows coaching and statistics.
import { TypingEngine, MAX_AHEAD } from '../engine/typing.js';
import { settings, saveSettings } from '../progress/store.js';
import { createKeyboard } from './keyboard.js';
import { BACKSPACE, strokeFor } from './keyboard-layout.js';
import { h, tokens, copyButton } from './dom.js';

const shown = (ch) => ({ ' ': 'Space', '\n': 'Enter' })[ch] ?? ch;
const keysFor = (ch) => (strokeFor(ch)?.combo ?? [shown(ch)]).flatMap((k, i) => (i ? [' + ', h('kbd', {}, k)] : [h('kbd', {}, k)]));
export const percent = (x) => (x === null ? '–' : `${Math.floor(x * 100)}%`); // floor: 100% must mean perfect
export const clock = (ms) => `${Math.floor(ms / 60000)}:${String(Math.floor(ms / 1000) % 60).padStart(2, '0')}`;

export function createTypingArea({ code, fileName, tag, copyLabel, wrap, plain, onDone }) {
  let engine = new TypingEngine(code);
  let note = null; // a one-off message that replaces the usual hint until the next key
  let movingTimer;
  let shownY = -1;

  // One span per character. The Enter sign at a line end is drawn by CSS, so it is never copied.
  const chars = [];
  const lineEls = code.split('\n').map((line, i, all) => {
    const el = h('div', { class: 'ln', 'data-n': i + 1 });
    for (const t of plain ? [{ text: line, kind: '' }] : tokens(line)) for (const ch of t.text) chars.push({ span: h('span', {}, ch), base: `ch ${t.kind}`, line: i });
    if (i < all.length - 1) chars.push({ span: h('span'), base: 'ch ret', line: i });
    el.append(...chars.filter((c) => c.line === i).map((c) => c.span));
    return el;
  });

  const input = h('textarea', {
    'aria-label': 'Type the text here', 'aria-describedby': 'coach',
    autocomplete: 'off', autocorrect: 'off', autocapitalize: 'off', spellcheck: 'false', rows: '1',
  });
  const area = h('div', { class: `listing typing-area${wrap ? ' wrap' : ''}` }, h('div', { 'aria-hidden': 'true' }, lineEls), input);
  const coach = h('div', { class: 'coach', id: 'coach', 'aria-live': 'off' });
  const restart = h('button', { class: 'btn slim', type: 'button', onclick: () => { reset(); input.focus(); } }, 'Start again');
  const copy = copyButton(code, copyLabel);
  copy.style.marginLeft = '0';
  const sheet = h('section', { class: 'sheet', 'aria-label': 'Typing exercise' },
    h('div', { class: 'sheet-head' }, h('strong', {}, h('code', {}, fileName)), tag, restart, copy),
    area, coach);

  const value = {};
  const stat = (name, label) => h('div', {}, h('dt', {}, label), (value[name] = h('dd', {}, '–')));
  const fill = h('b');
  const typed = h('dt', {});
  const stats = h('dl', { class: 'stats' },
    stat('wpm', 'Speed (WPM)'), stat('accuracy', 'Accuracy'), stat('errors', 'Mistakes'), stat('time', 'Time'),
    h('div', { class: 'bar' }, typed, h('dd', {}, h('i', { 'aria-hidden': 'true' }, fill))));

  // Keyboard panel
  const prefs = settings();
  const board = createKeyboard({ hands: prefs.hands });
  const fingerText = h('p', { class: 'small' });
  const toggle = (name, label, apply) => {
    const button = h('button', { class: 'btn slim', type: 'button', onclick: () => {
      const on = !settings()[name];
      saveSettings({ [name]: on });
      paint(on);
    } });
    const paint = (on) => { button.textContent = `${on ? 'Hide' : 'Show'} ${label}`; apply(on); };
    paint(prefs[name]);
    return button;
  };
  const handsToggle = toggle('hands', 'hands', (on) => board.setHands(on));
  const panel = h('section', { class: 'card keyboard-panel', 'aria-label': 'Keyboard guide' },
    h('div', { class: 'row' }, fingerText, handsToggle,
      toggle('keyboard', 'keyboard', (on) => { board.el.hidden = !on; area.classList.toggle('short', on); handsToggle.hidden = !on; })),
    board.el);

  function drawStats() {
    const now = engine.stats();
    value.wpm.textContent = now.wpm === null ? '–' : Math.round(now.wpm);
    value.accuracy.textContent = percent(now.accuracy);
    value.errors.textContent = now.errors;
    value.time.textContent = clock(now.ms);
    typed.textContent = `${now.correct} of ${now.total} characters`;
    fill.style.width = `${(100 * now.correct) / now.total}%`;
  }

  function drawCoach() {
    const live = document.activeElement === input;
    const at = engine.errorAt;
    const bad = at !== -1 || note?.bad;
    let message;
    if (engine.done) message = ['Finished. Your result is below.'];
    else if (note) message = note.message;
    else if (at !== -1) {
      const extra = engine.pos - at;
      const stuck = extra >= MAX_AHEAD || engine.expected === undefined;
      message = [
        h('strong', {}, `You typed ${shown(engine.typed[at])} where ${shown(engine.target[at])} belongs.`), ' ',
        h('span', {}, stuck ? 'Stop here. ' : '', 'Press ', h('kbd', {}, 'Backspace'), extra > 1 ? ` ${extra} times, then ` : ', then ', ...keysFor(engine.target[at]), '.'),
      ];
    } else if (!live) message = [h('strong', {}, engine.pos ? 'Paused.' : 'Ready?'), ' Click the text, then type what you see.'];
    else {
      const keys = keysFor(engine.expected);
      message = ['Next: ', h('kbd', {}, shown(engine.expected)), ...(keys.length > 1 ? [' press ', ...keys] : [])];
    }
    coach.classList.toggle('bad', Boolean(bad));
    coach.setAttribute('aria-live', bad || note || engine.done ? 'polite' : 'off'); // do not read out every key
    coach.replaceChildren(h('span', {}, ...message));
  }

  function draw() {
    const pos = engine.pos;
    chars.forEach(({ span, base }, i) => {
      const state = i >= pos ? '' : engine.typed[i] === engine.target[i] ? ' hit' : ' miss';
      const name = base + state + (i === pos ? ' here' : '');
      if (span.className !== name) span.className = name;
    });
    const at = chars[Math.min(pos, chars.length - 1)];
    lineEls.forEach((el, i) => el.classList.toggle('now', i === at.line && !engine.done));

    // Keep the hidden input next to the cursor, so the browser scrolls to the right place.
    input.style.left = `${at.span.offsetLeft}px`;
    const y = lineEls[at.line].offsetTop + at.span.offsetTop;
    input.style.top = `${y}px`;
    if (y !== shownY) { // keep the current row in view, a little above the middle
      shownY = y;
      area.scrollTop = y - area.clientHeight * 0.4;
    }
    const x = at.span.offsetLeft;
    if (x > area.scrollLeft + area.clientWidth - 80) area.scrollLeft = x - area.clientWidth / 2;
    else if (x < area.scrollLeft + 60) area.scrollLeft = Math.max(0, x - area.clientWidth / 2);

    const next = engine.errorAt !== -1 ? BACKSPACE : engine.expected;
    board.show(next);
    const stroke = next && strokeFor(next);
    fingerText.replaceChildren(...(stroke
      ? [h('strong', {}, stroke.combo.join(' + ')), `: ${stroke.finger}${stroke.shift ? `, with the ${stroke.shift.finger[0] === 'l' ? 'left' : 'right'} little finger on Shift` : ''}`]
      : ['Keyboard guide']));
    drawStats();
    drawCoach();
  }

  function press(text) {
    note = null;
    for (const ch of text) {
      if (engine.done) break;
      const wanted = engine.expected;
      const result = engine.type(ch);
      if (result === 'stay') {
        note = { bad: true, message: ch === '\n'
          ? [h('strong', {}, 'This line is not finished.'), ' Next: ', ...keysFor(wanted)]
          : [h('strong', {}, 'End of the line.'), ' Press ', h('kbd', {}, 'Enter'), '.'] };
      }
      if (result === 'done') { finish(); return; }
    }
    // The cursor stays solid while keys arrive and blinks when they stop.
    area.classList.add('moving');
    clearTimeout(movingTimer);
    movingTimer = setTimeout(() => area.classList.remove('moving'), 600);
    document.body.classList.add('typing');
    draw();
  }

  function finish() {
    document.body.classList.remove('typing');
    draw();
    input.blur();
    onDone(engine.stats(), engine.keys);
  }

  function reset() {
    engine = new TypingEngine(code);
    note = null;
    input.value = '';
    draw();
  }

  // beforeinput gives the character that was really produced, whatever the keyboard layout.
  let composing = false;
  input.addEventListener('beforeinput', (e) => {
    if (composing || e.inputType === 'insertCompositionText') return; // handled at compositionend
    e.preventDefault();
    if (e.inputType === 'insertText' && e.data) press(e.data);
    else if (e.inputType === 'insertLineBreak' || e.inputType === 'insertParagraph') press('\n');
    else if (e.inputType === 'deleteContentBackward') { note = null; engine.backspace(); draw(); }
    else if (e.inputType === 'deleteWordBackward') { note = null; engine.backspaceWord(); draw(); }
    else if (e.inputType === 'insertFromPaste' || e.inputType === 'insertFromDrop') {
      note = { message: ['Pasting is off here. Typing is the exercise.'] };
      draw();
    }
  });
  input.addEventListener('compositionstart', () => { composing = true; });
  input.addEventListener('compositionend', (e) => {
    composing = false;
    input.value = '';
    if (e.data) press(e.data);
  });
  input.addEventListener('keydown', (e) => {
    if (e.key === 'Escape') input.blur();
    if (e.key === 'Dead') {
      note = { message: [h('strong', {}, 'Your keyboard is in INTL mode.'), ' Press ', h('kbd', {}, 'Space'), ' to get this symbol, or switch Windows to ENG US.'] };
      drawCoach();
    } else if (e.getModifierState?.('CapsLock') && /^[a-z]$/i.test(e.key)) {
      queueMicrotask(() => { note ??= { message: [h('strong', {}, 'Caps Lock is on.')] }; drawCoach(); });
    }
  });
  input.addEventListener('focus', () => { area.classList.add('live'); drawCoach(); });
  input.addEventListener('blur', () => {
    area.classList.remove('live');
    document.body.classList.remove('typing');
    engine.pause();
    drawStats();
    drawCoach();
  });
  // A click starts typing. Dragging selects code to copy, so it must not move the focus.
  area.addEventListener('click', () => { if (getSelection().isCollapsed) input.focus({ preventScroll: true }); });
  input.addEventListener('copy', (e) => {
    e.preventDefault();
    e.clipboardData.setData('text/plain', code);
    note = { message: ['The whole text is copied.'] };
    drawCoach();
  });

  const timer = setInterval(() => { if (engine.last !== null && !engine.done) drawStats(); }, 500);
  const destroy = () => {
    clearInterval(timer);
    clearTimeout(movingTimer);
    document.body.classList.remove('typing');
  };

  return { sheet, stats, panel, draw, reset, destroy, focus: () => input.focus({ preventScroll: true }) };
}
