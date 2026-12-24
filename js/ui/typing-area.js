// The code on the screen: draws it, catches every key, and tells the page what happened.
import { TypingEngine, MAX_AHEAD } from '../engine/typing.js';
import { tokens } from '../matlab-tokens.js';
import { BACKSPACE, strokeFor } from './keyboard-layout.js';
import { h, signFor } from './dom.js';
import { playKey } from './sound.js';

const keysFor = (ch) => (strokeFor(ch)?.combo ?? [signFor(ch)]).flatMap((k, i) => (i ? [' + ', h('kbd', {}, k)] : [h('kbd', {}, k)]));

// onChange(stats, nextKey, message) runs after every change. copyText is what Ctrl+C gives.
// limit: milliseconds until the session ends. exact: a mistake starts the line again. memory: the code of a line hides once it is started.
export function createTypingArea({ code, copyText = code, plain, limit = Infinity, exact, memory, intro = 'Start typing. The clock starts with your first key.', onChange, onDone }) {
  let engine = new TypingEngine(code);
  let note = null; // a one-off message that replaces the usual hint until the next key
  let movingTimer;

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
    'aria-label': 'Type the code here', 'aria-describedby': 'coach',
    autocomplete: 'off', autocorrect: 'off', autocapitalize: 'off', spellcheck: 'false', rows: '1',
  });
  const caret = h('i', { class: 'caret' });
  const sheet = h('div', { class: 'code' }, h('div', { 'aria-hidden': 'true' }, lineEls, caret), input);
  const el = h('section', { class: 'workspace', 'aria-label': 'Typing exercise' }, sheet);

  function message() {
    const at = engine.errorAt;
    if (engine.done) return { text: [] };
    if (note) return note;
    if (at !== -1) {
      const extra = engine.pos - at;
      const stuck = extra >= MAX_AHEAD || engine.expected === undefined;
      return { bad: true, text: [
        h('strong', {}, `You typed ${signFor(engine.typed[at])} where ${signFor(engine.target[at])} belongs.`), ' ',
        h('span', {}, stuck ? 'Stop here. ' : '', 'Press ', h('kbd', {}, 'Backspace'), extra > 1 ? ` ${extra} times, then ` : ', then ', ...keysFor(engine.target[at]), '.'),
      ] };
    }
    if (!engine.pos && engine.last === null) return { text: [intro] };
    if (engine.last === null) return { text: ['Paused. Type to go on.'] };
    return { text: [] };
  }

  let hidden = false; // the code of this line is hidden, so the keyboard guide must not show the next key
  const tell = () => onChange(engine.stats(), engine.done || hidden ? undefined : engine.errorAt !== -1 ? BACKSPACE : engine.expected, message());

  function draw() {
    const pos = engine.pos;
    chars.forEach(({ span, base }, i) => {
      const state = i >= pos ? '' : engine.typed[i] === engine.target[i] ? ' hit' : ' miss';
      const name = base + state + (i === pos ? ' here' : '');
      if (span.className !== name) span.className = name;
    });
    const at = chars[Math.min(pos, chars.length - 1)];
    const line = lineEls[at.line];
    hidden = Boolean(memory) && !engine.done && engine.errorAt === -1 && started(at.line);
    lineEls.forEach((ln, i) => {
      ln.classList.toggle('now', i === at.line && !engine.done);
      ln.classList.toggle('recall', hidden && i === at.line);
    });

    // The hidden input stays next to the cursor, so accent menus open in the right place.
    const x = line.offsetLeft + at.span.offsetLeft + (pos === chars.length ? at.span.offsetWidth : 0);
    const y = line.offsetTop + at.span.offsetTop;
    caret.style.transform = input.style.transform = `translate(${x}px, ${y}px)`;
    // Long code scrolls so that the current row stays a little above the middle.
    el.scrollTop = sheet.offsetTop + y - el.clientHeight * 0.4;
    tell();
  }

  // Is anything but filled-in spaces typed on this line?
  const started = (line) => chars.findIndex((c, i) => c.line === line && !engine.indent.has(i)) < engine.pos;

  function finish() {
    document.body.classList.remove('typing');
    draw();
    input.blur();
    onDone(engine.stats(), engine);
  }

  function press(text) {
    note = null;
    for (const ch of text) {
      if (engine.done) break;
      const wanted = engine.expected;
      const result = engine.type(ch);
      playKey(ch, ['wrong', 'stay', 'blocked'].includes(result)); // before drawing, so the sound is not late
      if (result === 'stay') {
        note = { bad: true, text: ch === '\n'
          ? [h('strong', {}, 'This line is not finished.'), ' Next: ', ...keysFor(wanted)]
          : [h('strong', {}, 'End of the line.'), ' Press ', h('kbd', {}, 'Enter'), '.'] };
      }
      if (exact && (result === 'wrong' || result === 'stay')) {
        engine.restartLine();
        note = { bad: true, text: [h('strong', {}, `You typed ${signFor(ch)} where ${signFor(wanted)} belongs.`), ' Type this line again.'] };
      }
      if (result === 'done') { finish(); return; }
    }
    // The cursor stays solid while keys arrive and blinks when they stop.
    el.classList.add('moving');
    clearTimeout(movingTimer);
    movingTimer = setTimeout(() => el.classList.remove('moving'), 600);
    document.body.classList.add('typing');
    draw();
  }

  function reset() {
    engine = new TypingEngine(code);
    note = null;
    input.value = '';
    draw();
  }

  const say = (...text) => { note = { text }; tell(); };

  // beforeinput gives the character that was really produced, whatever the keyboard layout.
  let composing = false;
  input.addEventListener('beforeinput', (e) => {
    if (composing || e.inputType === 'insertCompositionText') return; // handled at compositionend
    e.preventDefault();
    if (e.inputType === 'insertText' && e.data) press(e.data);
    else if (e.inputType === 'insertLineBreak' || e.inputType === 'insertParagraph') press('\n');
    else if (e.inputType === 'deleteContentBackward') { playKey('back'); note = null; engine.backspace(); draw(); }
    else if (e.inputType === 'deleteWordBackward') { playKey('back'); note = null; engine.backspaceWord(); draw(); }
    else if (e.inputType === 'insertFromPaste' || e.inputType === 'insertFromDrop') say('Pasting is off here. Typing is the exercise.');
  });
  input.addEventListener('compositionstart', () => { composing = true; });
  input.addEventListener('compositionend', (e) => {
    composing = false;
    input.value = '';
    if (e.data) press(e.data);
  });
  input.addEventListener('keydown', (e) => {
    if (e.key === 'Dead') say(h('strong', {}, 'Your keyboard is in INTL mode.'), ' Press ', h('kbd', {}, 'Space'), ' to get this symbol, or switch Windows to ENG US.');
    else if (e.getModifierState?.('CapsLock') && /^[a-z]$/i.test(e.key)) queueMicrotask(() => { if (!note) say(h('strong', {}, 'Caps Lock is on.')); });
  });
  input.addEventListener('focus', () => { el.classList.add('live'); tell(); });
  input.addEventListener('blur', () => {
    el.classList.remove('live');
    document.body.classList.remove('typing');
    engine.pause();
    tell();
  });
  input.addEventListener('copy', (e) => {
    e.preventDefault();
    e.clipboardData.setData('text/plain', copyText);
    say('The code is copied. Paste it into MATLAB.');
  });

  const timer = setInterval(() => {
    if (engine.last === null || engine.done) return;
    if (engine.stats().ms >= limit) { engine.end(); finish(); } else tell();
  }, limit === Infinity ? 500 : 100);
  const size = new ResizeObserver(() => draw());
  size.observe(el);
  const destroy = () => {
    clearInterval(timer);
    clearTimeout(movingTimer);
    size.disconnect();
    document.body.classList.remove('typing');
  };

  return { el, input, draw, reset, destroy, isDone: () => engine.done, focus: () => input.focus({ preventScroll: true }) };
}
