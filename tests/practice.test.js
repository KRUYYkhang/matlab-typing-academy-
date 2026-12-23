import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { linePairs, pickLines, pickSection, pickWords, sections, weakKeys } from '../js/practice.js';

const read = (f) => readFileSync(new URL(`../courses/matlab/${f}`, import.meta.url), 'utf8');
const pairs = linePairs(read('practice_lines.m'));
const { words, lessons } = JSON.parse(read('keys.json'));

test('every line has an explanation and fits the screen', () => {
  assert.ok(pairs.length > 80);
  for (const { why, code } of pairs) {
    assert.match(why, /^% \S/);
    assert.ok(code && !code.startsWith('%'), why);
  }
  for (const f of ['practice_lines.m', 'practice_blocks.m', 'practice_projects.m', 'topic_lessons.m']) {
    for (const s of sections(read(f)).filter((x) => x.title !== 'Setup')) {
      assert.match(s.code, /^[\x20-\x7e\n]+$/, s.title);
      for (const line of s.code.split('\n')) assert.ok(line && line.length <= 62, `${s.title}: ${line}`);
    }
  }
});

test('levels get longer: lines, blocks, projects', () => {
  const size = (f) => sections(read(f)).reduce((sum, s, _, all) => sum + s.code.length / all.length, 0);
  assert.ok(size('practice_blocks.m') < size('practice_projects.m'));
  assert.equal(pickLines(pairs, 4).split('\n').length, 8);
});

test('every key of every key lesson appears in enough code', () => {
  for (const l of lessons) for (const key of l.keys) {
    const uses = pairs.filter((p) => p.code.includes(key)).length + words.filter((w) => w.includes(key)).length;
    assert.ok(uses >= 3, `${l.name}: ${key} in ${uses}`);
  }
  for (const l of lessons) for (let i = 0; i < 50; i++) {
    const text = pickWords(words, 7, l.keys) + pickLines(pairs, 3, l.keys);
    assert.ok([...text].filter((ch) => l.keys.includes(ch)).length >= 3, l.name);
  }
});

test('blocks do not repeat at once', () => {
  const list = [{ title: 'a' }, { title: 'b' }];
  for (let i = 0; i < 20; i++) assert.equal(pickSection(list, 'a').title, 'b');
});

test('a missed r leads to more r', () => {
  const stats = { r: { n: 20, miss: 8 }, e: { n: 40, miss: 2 }, a: { n: 50, miss: 1 }, q: { n: 3, miss: 3 }, ' ': { n: 90, miss: 50 } };
  assert.equal(weakKeys(stats), 're');
  assert.equal(weakKeys({}), '');
  const rate = (text) => [...text].filter((c) => c === 'r').length / text.length;
  const many = (make) => Array.from({ length: 200 }, () => rate(make())).reduce((a, b) => a + b) / 200;
  assert.ok(many(() => pickWords(words, 7, 'r') + pickLines(pairs, 3, 'r')) > 1.8 * many(() => pickLines(pairs, 4)));
});

test('every topic lesson explains itself: at least a quarter of its lines are comments', () => {
  const topics = sections(read('topic_lessons.m'));
  assert.ok(topics.length >= 10);
  for (const { title, code } of topics) {
    const lines = code.split('\n');
    assert.ok(lines[0].startsWith('% '), title);
    assert.ok(lines.filter((l) => l.trim().startsWith('%')).length >= lines.length / 4, title);
  }
});

test('the stress lesson still contains the owner\'s exact script', () => {
  const lines = sections(read('topic_lessons.m'))[0].code.split('\n');
  assert.deepEqual(lines.filter((l, i) => i === 0 || !l.startsWith('%')), [
    '% Axial stress in a round bar',
    'F = 12000; % axial load (N)',
    'd = 20e-3; % diameter (m)',
    'A = pi*d^2/4; % cross-section area (m^2)',
    'sigma = F/A; % normal stress (Pa)',
    'sigma_MPa = sigma/1e6;',
    "fprintf('Stress = %.2f MPa\\n', sigma_MPa)",
  ]);
});

test('files saved with Windows line endings give the same code', () => {
  assert.deepEqual(sections(read('practice_blocks.m').replace(/\n/g, '\r\n')), sections(read('practice_blocks.m')));
});
