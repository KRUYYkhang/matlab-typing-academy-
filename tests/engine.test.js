import { test } from 'node:test';
import assert from 'node:assert/strict';
import { TypingEngine, IDLE_MS, MAX_AHEAD } from '../js/engine/typing.js';

function make(text) {
  const clock = { t: 0 };
  const e = new TypingEngine(text, () => clock.t);
  const type = (s, step = 100) => [...s].map((ch) => { clock.t += step; return e.type(ch); }).at(-1);
  return { e, type, clock };
}

test('a perfect run finishes with 100% accuracy', () => {
  const { e, type } = make('A = 1;\nB');
  assert.equal(type('A = 1;\nB'), 'done');
  assert.equal(e.stats().accuracy, 1);
  assert.equal(e.stats().errors, 0);
});

test('fixing a mistake finishes the run but does not erase it', () => {
  const { e, type } = make('d^2');
  assert.equal(type('d6'), 'wrong');
  assert.equal(type('2'), 'ok', 'cursor may run on, but the run is not clean');
  assert.equal(e.done, false);
  e.backspace(); e.backspace();
  assert.equal(type('^2'), 'done');
  assert.equal(e.stats().accuracy, 2 / 3);
  assert.deepEqual(e.keys['^'].wrote, { 6: 1 });
});

test('a skipped letter counts as one mistake, not many', () => {
  const { e, type } = make('sigma = F');
  type('sgma');
  assert.equal(e.stats().errors, 1);
  assert.equal(e.keys.g, undefined, 'g was never judged');
});

test('the cursor stops a few characters after an uncorrected mistake', () => {
  const { e, type } = make('abcdefghijkl');
  assert.equal(type('x' + 'z'.repeat(20)), 'blocked');
  assert.equal(e.pos, MAX_AHEAD);
});

test('a mistake on the last character cannot finish the run', () => {
  const { e, type } = make('ab');
  type('ax');
  assert.equal(e.done, false);
  assert.equal(type('b'), 'blocked');
  e.backspace();
  assert.equal(type('b'), 'done');
});

test('a wrong or missing Enter never moves the cursor', () => {
  const { e, type } = make('ab\nc');
  assert.equal(type('a\n'), 'stay');
  assert.equal(e.pos, 1);
  assert.equal(type('b '), 'stay');
  assert.equal(e.pos, 2);
  assert.equal(type('\nc'), 'done');
  assert.equal(e.stats().errors, 2);
});

test('speed is correct characters / 5 / active minutes', () => {
  const { e, type } = make('a'.repeat(61));
  type('a'.repeat(61), 1000); // the clock starts on the first key, so this is 60 s
  assert.equal(e.stats().ms, 60_000);
  assert.equal(e.stats().wpm, 61 / 5);
});

test('long pauses are cut to the idle limit', () => {
  const { e, type, clock } = make('abc');
  type('a');
  clock.t += 3_600_000;
  assert.equal(e.stats().ms, IDLE_MS);
  type('b', 0);
  assert.equal(e.stats().ms, IDLE_MS);
  assert.equal(e.keys.b.timed, 0, 'a coffee break is not a slow key');
});

test('Ctrl+Backspace removes one word and stops at the line start', () => {
  const { e, type } = make('ab\nF = 12;');
  type('ab\nF = 12');
  e.backspaceWord();
  assert.equal(e.typed.join(''), 'ab\nF = ');
  e.backspaceWord(); e.backspaceWord();
  assert.equal(e.typed.join(''), 'ab\n');
});

test('backspace on empty text is harmless', () => {
  const { e } = make('a');
  e.backspace(); e.backspaceWord();
  assert.equal(e.pos, 0);
  assert.equal(e.stats().accuracy, null);
});

test('indentation is filled in, is not counted as speed, and can be retyped', () => {
  const { e, type } = make('if x\n    y;\nend');
  type('if x\n', 1000);
  assert.equal(e.pos, 9);
  assert.equal(e.stats().correct, 9);
  assert.equal(e.stats().wpm, 5 / 5 / (4000 / 60_000));
  e.backspace();
  assert.equal(type(' y;\nend'), 'done');
});

test('pausing stops the clock at once and the next key starts it again', () => {
  const { e, type, clock } = make('abcd');
  type('ab', 1000);
  clock.t += 500;
  e.pause();
  clock.t += 8000;
  assert.equal(e.stats().ms, 1500);
  type('c', 0);
  assert.equal(e.keys.c.timed, 0);
  type('d', 1000);
  assert.equal(e.stats().ms, 2500);
});

test('pairs of keys are counted without spaces, and CPM is five times WPM', () => {
  const { e, type } = make('a = b);');
  type('a = b(');
  e.backspace();
  type(');', 1000);
  assert.deepEqual(e.pairs, { 'b)': { n: 1, miss: 1 }, ');': { n: 1, miss: 0 } });
  assert.equal(e.stats().cpm, e.stats().wpm * 5);
});

test('a line can start again, behind its filled-in spaces', () => {
  const e = new TypingEngine('if x\n    y\nend', () => 0);
  for (const ch of 'if x\ny') e.type(ch);
  assert.equal(e.pos, 10);
  e.restartLine();
  assert.equal(e.pos, 9);
  e.restartLine();
  assert.equal(e.pos, 9);
});

test('a timed session ends where it stands, and later keys change nothing', () => {
  let t = 0;
  const e = new TypingEngine('abcdef', () => t);
  e.type('a');
  t = 3000;
  e.type('b');
  t = 5000;
  e.end();
  assert.ok(e.done);
  assert.equal(e.stats().ms, 5000);
  t = 9000;
  assert.equal(e.type('c'), 'done');
  assert.equal(e.pos, 2);
  assert.equal(e.stats().ms, 5000);
});
