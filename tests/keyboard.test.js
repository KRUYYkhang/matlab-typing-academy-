import { test } from 'node:test';
import assert from 'node:assert/strict';
import { ROWS, strokeFor } from '../js/ui/keyboard-layout.js';

test('all rows are 15 keys wide', () => {
  for (const row of ROWS) assert.equal(row.reduce((sum, k) => sum + k[2], 0), 15);
});

test('every printable character has a key', () => {
  for (let c = 32; c < 127; c++) assert.ok(strokeFor(String.fromCharCode(c)), String.fromCharCode(c));
  assert.equal(strokeFor('\n').key.label, 'Enter');
  assert.equal(strokeFor('σ'), null);
});

test('symbols use Shift with the opposite hand', () => {
  const caret = strokeFor('^');
  assert.deepEqual(caret.combo, ['Shift', '6']);
  assert.equal(caret.finger, 'right index finger');
  assert.equal(caret.shift.id, 'lShift');
  assert.equal(strokeFor('%').shift.id, 'rShift');
  assert.equal(strokeFor('r').shift, null);
  assert.equal(strokeFor('r').finger, 'left index finger');
});
