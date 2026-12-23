import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { cleanCode, matchesBlank, matchesFix, matchesNumber, withoutExplanations } from '../js/lesson-rules.js';

const root = new URL('../courses/matlab/', import.meta.url);
const read = (path) => readFileSync(new URL(path, root), 'utf8');
const course = JSON.parse(read('course.json'));

for (const { id } of course.lessons.filter((l) => l.ready)) {
  const lesson = JSON.parse(read(`${id}/lesson.json`));
  const code = cleanCode(read(`${id}/demo.m`));
  const lines = withoutExplanations(code).split('\n');

  test(`${id}: every part is present`, () => {
    for (const part of ['objective', 'concept', 'syntax', 'predict', 'output', 'workspace', 'meaning', 'complete', 'debug', 'practice']) {
      assert.ok(lesson[part]?.length !== 0 && lesson[part], part);
    }
    assert.match(code, /^[\x20-\x7e\n]+$/, 'only characters found on a US keyboard, no tabs');
  });

  test(`${id}: "verified" is null or matches the current code`, () => {
    if (lesson.verified === null) return;
    assert.ok(lesson.verified.release && lesson.verified.date);
    assert.equal(lesson.verified.sha256, createHash('sha256').update(code).digest('hex'), 'demo.m changed after it was verified');
  });

  test(`${id}: questions, blanks and fixes agree with demo.m`, () => {
    for (const q of lesson.predict) assert.ok(q.options[q.answer], q.id);
    for (const b of lesson.complete) {
      assert.ok(b.accept.some((a) => lines[b.line - 1].startsWith(b.before + a + b.after)), b.id);
      assert.ok(matchesBlank(` ${b.accept[0]} `, b.accept));
      assert.ok(!matchesBlank('', b.accept));
    }
    for (const bug of lesson.debug) {
      assert.ok(matchesFix(bug.line, lines[bug.line - 1], bug.fixes), `${bug.id}: original line is a fix`);
      assert.ok(!matchesFix(bug.line, bug.broken, bug.fixes), `${bug.id}: broken line is not a fix`);
    }
    const ids = [...lesson.predict, ...lesson.complete, ...lesson.debug, lesson.practice].map((q) => q.id);
    assert.equal(new Set(ids).size, ids.length, 'ids are unique');
  });
}

test('lesson 1 still contains the owner\'s exact script', () => {
  assert.equal(withoutExplanations(cleanCode(read('01-stress-in-a-bar/demo.m'))), [
    '% Axial stress in a round bar',
    'F = 12000; % axial load (N)',
    'd = 20e-3; % diameter (m)',
    'A = pi*d^2/4; % cross-section area (m^2)',
    'sigma = F/A; % normal stress (Pa)',
    'sigma_MPa = sigma/1e6;',
    "fprintf('Stress = %.2f MPa\\n', sigma_MPa)",
  ].join('\n'));
});

test('lesson 1 numbers agree with an independent calculation', () => {
  const lesson = JSON.parse(read('01-stress-in-a-bar/lesson.json'));
  const mpa = (F, d) => F / (Math.PI * d ** 2 / 4) / 1e6;
  assert.equal(lesson.output, `Stress = ${mpa(12000, 20e-3).toFixed(2)} MPa`);
  assert.ok(matchesNumber(mpa(25000, 16e-3).toFixed(2), lesson.practice.answer, lesson.practice.tolerance));
  assert.equal(mpa(12000, 20).toFixed(2), '0.00');
});

test('number answers accept a decimal comma and reject blanks', () => {
  assert.ok(matchesNumber('124,34', 124.34, 0.011));
  assert.ok(!matchesNumber('', 0, 1));
  assert.ok(!matchesNumber('abc', 124.34, 0.011));
});
