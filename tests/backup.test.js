import { test } from 'node:test';
import assert from 'node:assert/strict';
import { makeBackup, readBackup } from '../js/progress/backup.js';
import { defaults, emptyProgress } from '../js/progress/store.js';

const run = { at: 5, source: 'practice', kind: 'line', wpm: 30, accuracy: 0.9, errors: 2, ms: 9000 };
const data = {
  settings: { ...defaults, theme: 'light', codeSize: 26 },
  progress: { ...emptyProgress(), runs: [run], keys: { r: { n: 3, miss: 1, ms: 9, timed: 2, wrote: { t: 1 } } }, pairs: { ');': { n: 2, miss: 1 } }, days: { '2026-12-24': { runs: 1, ms: 9000 } }, done: { 'u1-1': 0.97 }, shown: { '1-abc': 2 }, concepts: { '1 pi': 4 } },
  texts: [{ id: 'k1', name: 'mine', text: 'x = 1' }],
};

test('a backup comes back unchanged', () => {
  const { error, data: back } = readBackup(makeBackup(data));
  assert.equal(error, undefined);
  assert.deepEqual(back, data);
});

test('wrong files are refused with a reason', () => {
  for (const text of ['', 'hello', '[]', 'null', '{"app":"other"}', '{"app":"matlab-typing-academy","version":9}', '{"app":"matlab-typing-academy","version":2}']) {
    assert.ok(readBackup(text).error, text);
  }
});

test('damaged entries are dropped, good ones stay', () => {
  const bad = JSON.parse(makeBackup(data));
  bad.settings = { sound: 'yes', soundKind: 'loud', volume: 'x', theme: 'pink', codeSize: '9; color: red', extra: 1, choice: { topic: 4, format: 'code' } };
  bad.progress.runs.push({ at: 'x' }, null, { ...run, wpm: 'fast' });
  bad.progress.keys.toolong = { n: 1, miss: 0, ms: 0, timed: 0 };
  bad.progress.done.broken = 'yes';
  bad.texts.push({ id: '../x', name: 'a', text: 'b' }, { id: 'ok', name: 'a', text: 'y'.repeat(20_001) }, 7);
  const { data: back } = readBackup(JSON.stringify(bad));
  assert.deepEqual(back.progress, data.progress);
  assert.deepEqual(back.texts, data.texts);
  assert.deepEqual([back.settings.sound, back.settings.soundKind, back.settings.volume], [false, 'deep', defaults.volume]);
  assert.equal(back.settings.theme, 'system');
  assert.equal(back.settings.codeSize, defaults.codeSize);
  assert.deepEqual(back.settings.choice, { ...defaults.choice, format: 'code' });
  assert.ok(!('extra' in back.settings));
});
