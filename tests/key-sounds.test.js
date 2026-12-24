import { test } from 'node:test';
import assert from 'node:assert/strict';
import { KINDS, RATE, samples } from '../js/key-sounds.js';
import { defaults } from '../js/progress/store.js';

test('every sound starts at once, is never too loud and ends in silence', () => {
  assert.ok(KINDS.includes(defaults.soundKind));
  for (const kind of KINDS) {
    const s = samples(kind);
    assert.ok(s.every((v) => Math.abs(v) <= 1), kind);
    assert.ok(s.findIndex((v) => Math.abs(v) > 0.05) < RATE / 1000, `${kind} starts within 1 ms`);
    const peak = Math.max(...s.map(Math.abs));
    assert.ok(s.findIndex((v) => Math.abs(v) === peak) < 0.004 * RATE, `${kind} is loudest within 4 ms, or it feels late`);
    assert.ok(Math.abs(s.at(-1)) < 0.001, `${kind} ends in silence`);
    assert.notDeepEqual(s, samples(kind, 2));
  }
});
