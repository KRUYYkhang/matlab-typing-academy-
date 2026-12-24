import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { codeForMatlab, joinCode, matching, parseUnit, pick, pickLines, pickLong, settle, spareFor, pickWords, typingPoints, weakKeys, weakPairs } from '../js/library.js';
import { tokens } from '../js/matlab-tokens.js';

const read = (f) => readFileSync(new URL(`../courses/matlab/${f}`, import.meta.url), 'utf8');
const units = JSON.parse(read('units.json')).map((u) => ({ ...u, ...parseUnit(read(`units/${u.file}`), u.n) }));
const practice = units.flatMap((u) => u.practice);
const taught = units.flatMap((u) => u.lessons.flatMap((l) => l.items));
const everything = [...taught, ...practice];
const count = (list, format, level) => list.filter((x) => x.format === format && (!level || x.level === level)).length;

test('every unit teaches with 8 lines and 6 pieces of code, and has every short format at every level it needs', () => {
  for (const u of units) {
    const items = u.lessons.flatMap((l) => l.items);
    assert.deepEqual(['line', 'code', 'block', 'project'].map((f) => count(items, f)), [8, 6, 0, 0], u.name);
    for (const [format, least] of [['line', 7], ['code', 10], ['block', 1]]) {
      assert.ok(count(u.practice, format) >= least, `${u.name}: ${format} has ${count(u.practice, format)}`);
    }
    if (u.n > 4) continue;
    for (const level of ['easy', 'medium', 'advanced']) {
      for (const [format, least] of [['line', 6], ['code', 8]]) {
        assert.ok(count(u.practice, format, level) >= least, `${u.name}: ${format} ${level} has ${count(u.practice, format, level)}`);
      }
    }
  }
  for (const format of ['block', 'project']) for (const level of ['easy', 'medium', 'advanced']) assert.ok(count(practice, format, level) >= 2, `${format} ${level} has ${count(practice, format, level)}`);
});

test('the format sets the length, the difficulty does not', () => {
  const rows = (format) => everything.filter((x) => x.format === format).map((x) => x.code.split('\n').length);
  assert.deepEqual([...new Set(rows('line'))], [1]);
  assert.ok(Math.max(...rows('code')) <= 31, `longest code ${Math.max(...rows('code'))}`);
  assert.ok(Math.min(...rows('block')) >= 40 && Math.max(...rows('block')) <= 95, `blocks ${Math.min(...rows('block'))} to ${Math.max(...rows('block'))}`);
  assert.ok(Math.min(...rows('project')) >= 100, `shortest project ${Math.min(...rows('project'))}`);
});

test('formats keep their rules', () => {
  for (const x of everything) {
    assert.match(x.code, /^[\x20-\x7e\n]+$/, x.code);
    for (const line of x.code.split('\n')) assert.ok(line.length <= 104 && line === line.trimEnd(), line);
    if (x.format === 'line') assert.match(x.code, /^[^%\n].* % [A-Z][^\n]*\.$/, `a line explains itself: ${x.code}`);
    if (x.format === 'block' || x.format === 'project') {
      assert.match(x.code, /^% [A-Z]/, x.code);
      const parts = [...x.code.matchAll(/^ *% Part (\d+):/gm)].map((m) => Number(m[1]));
      assert.ok(parts.length >= 5 && parts.every((n, i) => n === i + 1), `parts are numbered in order: ${x.code.split('\n')[0]} ${parts}`);
    }
  }
  assert.equal(new Set(practice.map((x) => x.code)).size, practice.length, 'no exercise twice');
  assert.equal(new Set(everything.map((x) => x.id)).size, everything.length, 'ids are unique');
  for (const x of taught) assert.ok(!practice.some((y) => y.code === x.code), `lessons and practice share no text: ${x.code}`);
});

test('no exercise uses a function before the unit that teaches it', () => {
  const since = new Map(units.flatMap((u) => u.adds.split(' ').filter(Boolean).map((name) => [name, u.n])));
  for (const u of units) for (const x of [...u.lessons.flatMap((l) => l.items), ...u.practice]) {
    const parts = `${x.setup}\n${x.code}`.split('\n').flatMap((l) => [...tokens(l), { text: ' ' }]).filter((t) => t.kind !== 'tok-comment' && t.kind !== 'tok-string');
    const code = parts.map((t) => t.text).join('').replace(/\.[a-z]\w*/gi, ' ');
    for (const [name] of code.matchAll(/[a-z]\w*/gi)) if (since.has(name)) assert.ok(since.get(name) <= u.n, `${name} in unit ${u.n}: ${x.code}`);
    const own = new Set([...`${taught.filter((y) => y.unit === u.n).map((y) => y.code).join('\n')}\n${x.setup}\n${x.code}`.matchAll(/[a-z]\w*(?=[^=\n]*=)|@\(([^)]*)\)/gi)].flatMap(([a, b]) => (b ?? a).split(/\W+/)));
    for (const [head] of x.code.matchAll(/^function .*$/gm)) for (const name of head.split(/\W+/)) own.add(name);
    for (const [, name] of code.matchAll(/([a-z]\w*)\(/gi)) assert.ok(since.has(name) || own.has(name), `unknown function ${name} in unit ${u.n}: ${x.code}`);
  }
});

test('text and transpose quotes are told apart', () => {
  const kinds = (line) => tokens(line).filter((t) => t.kind).map((t) => `${t.kind.slice(4)}:${t.text}`);
  assert.deepEqual(kinds("c = a' + b'; % sum"), ['comment:% sum']);
  assert.deepEqual(kinds("fprintf('%d it''s\\n', x')"), ["string:'%d it''s\\n'"]);
  assert.deepEqual(kinds("msg = ['F = ' num2str(2) ' N'];"), ["string:'F = '", "string:' N'"]);
  assert.deepEqual(kinds('x = v(end); if x > 1, disp(x), end'), ['keyword:if', 'keyword:end']);
  for (const x of everything) for (const line of x.code.split('\n')) assert.equal(tokens(line).map((t) => t.text).join(''), line);
});

test('typing points look at symbols in the code only', () => {
  assert.equal(typingPoints('total = 5'), 0);
  assert.equal(typingPoints('v(1:2) = [];'), 2);
  assert.equal(typingPoints('total = 5 % ((((((((())))))'), 0);
});

test('every exercise appears once before one returns', () => {
  const pool = matching(practice, { topic: '1', format: 'line', level: 'any' });
  const shown = {};
  for (let round = 0; round < 40; round++) for (const x of pick(pool, shown)) shown[x.id] = (shown[x.id] ?? 0) + 1;
  const times = pool.map((x) => shown[x.id] ?? 0);
  assert.ok(Math.max(...times) - Math.min(...times) <= 1, times.join(' '));
});

test('a choice without exercises keeps the last setting and opens the others', () => {
  const choice = { topic: '1', format: 'project', level: 'easy' };
  assert.deepEqual(settle(practice, choice, 'format'), { topic: 'any', format: 'project', level: 'easy' });
  assert.equal(settle(practice, { topic: '1', format: 'project', level: 'advanced' }, 'level').level, 'advanced');
  for (const topic of ['any', ...units.map((u) => String(u.n))]) for (const format of ['line', 'code', 'block', 'project']) for (const level of ['easy', 'medium', 'advanced']) {
    for (const changed of ['topic', 'format', 'level', undefined]) assert.ok(matching(practice, settle(practice, { topic, format, level }, changed)).length);
  }
});

test('a text of code has enough lines and at most one function, at its end', () => {
  const pool = matching(practice, { topic: '10', format: 'code', level: 'any' });
  for (let i = 0; i < 200; i++) {
    const items = pick(pool, {});
    assert.ok(joinCode(items).split('\n').length >= 20);
    const at = items.findIndex((x) => /^function/m.test(x.code));
    assert.ok(at === -1 || at === items.length - 1);
  }
});

test('no text of lines or code is short, whatever the choice', () => {
  for (const u of units) for (const [format, least] of [['line', 7], ['code', 20]]) for (const level of ['easy', 'medium', 'advanced', 'any']) {
    const choice = settle(practice, { topic: String(u.n), format, level }, 'topic');
    const pool = matching(practice, choice);
    for (let i = 0; i < 10; i++) {
      const items = pick(pool, {}, { spare: spareFor(practice, choice) });
      const own = pool.filter((x) => x.format === items[0].format);
      assert.ok(joinCode(items).split('\n').length >= least, `${u.name} ${format} ${level}`);
      assert.equal(new Set(items).size, items.length);
      if (items.some((x) => !own.includes(x))) assert.ok(own.filter((x) => !items.includes(x)).every((x) => /^function/m.test(x.code)), 'the chosen level comes first');
      assert.ok(items.filter((x) => /^function/m.test(x.code)).length <= 1);
    }
  }
});

test('a timed text is long enough, and short choices start again', () => {
  const pool = matching(practice, { topic: '1', format: 'line', level: 'easy' });
  const items = pickLong(pool, {}, 3500);
  assert.ok(joinCode(items).length >= 3500);
  assert.ok(new Set(items.slice(0, pool.length)).size >= pool.length - 2, 'nearly every exercise comes before one returns');
  assert.deepEqual(pickLong([], {}, 500), []);
});

test('a text has one format, no double, and does not repeat the last text', () => {
  const pool = matching(practice, { topic: 'any', format: 'any', level: 'any' });
  let last = [];
  const seen = new Set();
  for (let i = 0; i < 200; i++) {
    const items = pick(pool, {}, { last });
    seen.add(items[0].format);
    assert.equal(new Set(items.map((x) => x.format)).size, 1);
    assert.equal(new Set(items).size, items.length);
    assert.ok(!items.some((x) => last.includes(x)));
    last = items;
  }
  assert.equal(seen.size, 4);
  assert.deepEqual(pick([], {}), []);
});

test('weak keys: a missed r leads to more r', () => {
  const stats = { r: { n: 20, miss: 8 }, e: { n: 40, miss: 2 }, a: { n: 50, miss: 1 }, q: { n: 3, miss: 3 }, ' ': { n: 90, miss: 50 } };
  assert.equal(weakKeys(stats), 're');
  assert.equal(weakKeys({}), '');
  assert.deepEqual(weakPairs({ ');': { n: 6, miss: 3 }, '.*': { n: 2, miss: 2 } }), [');']);
  const pool = matching(practice, { topic: 'any', format: 'line', level: 'any' });
  const rate = (options) => {
    const text = Array.from({ length: 150 }, () => joinCode(pick(pool, {}, options))).join('');
    return [...text].filter((c) => c === '[').length / text.length;
  };
  assert.ok(rate({ keys: '[', onlyKeys: true }) > 1.8 * rate({}));
  assert.ok(rate({ keys: '[' }) > 1.1 * rate({}));
});

test('copied code contains the variables a line needs, the typed code does not', () => {
  const [x] = practice.filter((e) => e.code.startsWith('v(2) = [];'));
  assert.equal(joinCode([x]).split('\n').length, 1);
  assert.ok(codeForMatlab([x]).startsWith('v = [4 8 15 16 23 42];\nv(2) = [];'));
});

test('every key of every key drill appears in enough code', () => {
  const { words, lessons } = JSON.parse(read('keys.json'));
  const lines = practice.filter((x) => x.format === 'line' && !x.release);
  for (const l of lessons) for (let i = 0; i < 50; i++) {
    const text = pickWords(words, 7, l.keys) + joinCode(pickLines(lines, 5, l.keys));
    assert.ok([...text].filter((ch) => l.keys.includes(ch)).length >= 4, l.name);
  }
});

test('Windows line endings give the same exercises, and a wrong header is reported', () => {
  const file = read('units/04_indexing.m');
  assert.deepEqual(parseUnit(file.replace(/\n/g, '\r\n'), 4), parseUnit(file, 4));
  assert.throws(() => parseUnit('%% practice\n%% lines 0000 | x\nx = 1;', 9), /cannot read/);
});
