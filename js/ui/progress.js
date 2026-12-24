import { dayKey, progress } from '../progress/store.js';
import { weakKeys, weakPairs } from '../library.js';
import { TARGET } from './typing-page.js';
import { loadUnits } from './content.js';
import { createKeyboard } from './keyboard.js';
import { h, keySign, percent } from './dom.js';

const DAYS = 28;

function chart(label, values, unit, [low, high]) {
  const W = 560;
  const H = 120;
  const x = (i) => (values.length === 1 ? W / 2 : 8 + (i * (W - 16)) / (values.length - 1));
  const y = (v) => H - 8 - ((v - low) * (H - 16)) / (high - low);
  const ns = 'http://www.w3.org/2000/svg';
  const svg = document.createElementNS(ns, 'svg');
  svg.setAttribute('viewBox', `0 0 ${W} ${H}`);
  svg.setAttribute('role', 'img');
  svg.setAttribute('aria-label', `${label}, last ${values.length} texts: from ${values[0]}${unit} to ${values.at(-1)}${unit}`);
  const add = (tag, props) => { const e = document.createElementNS(ns, tag); for (const [k, v] of Object.entries(props)) e.setAttribute(k, v); svg.append(e); };
  for (const v of [low, high]) add('line', { x1: 0, x2: W, y1: y(v), y2: y(v), class: 'rule' });
  add('polyline', { points: values.map((v, i) => `${x(i)},${y(v)}`).join(' '), class: 'trend' });
  add('circle', { cx: x(values.length - 1), cy: y(values.at(-1)), r: 4, class: 'last' });
  return h('figure', {}, h('figcaption', {}, label, h('strong', {}, `${values.at(-1)}${unit}`)),
    h('div', { class: 'plot' }, h('div', { class: 'ends', 'aria-hidden': 'true' }, h('span', {}, `${high}${unit}`), h('span', {}, `${low}${unit}`)), svg));
}

export async function progressView() {
  const units = await loadUnits();
  const p = progress();
  const top = h('h1', { tabindex: '-1' }, 'Progress');
  if (!p.runs.length) {
    return { title: 'Progress', nav: 'progress', el: h('div', { class: 'stack page' }, top, h('p', {}, 'Nothing to show yet. Type one text and your speed, accuracy and difficult keys appear here.'),
      h('div', {}, h('a', { class: 'btn primary', href: '#/practice', 'data-next': true }, 'Start typing', keySign('Enter')))) };
  }
  const recent = p.runs.slice(-10);
  const average = (field) => {
    const known = recent.map((r) => r[field]).filter((v) => v !== null);
    return known.length ? known.reduce((sum, v) => sum + v, 0) / known.length : null;
  };
  const speed = average('wpm');
  const best = Math.max(0, ...p.runs.filter((r) => r.accuracy >= TARGET).map((r) => r.wpm ?? 0));
  const fact = (label, value) => h('div', {}, h('dd', {}, value), h('dt', {}, label));
  const minutes = Object.values(p.days).reduce((sum, d) => sum + d.ms, 0) / 60_000;

  const days = Array.from({ length: DAYS }, (_, i) => {
    const d = new Date();
    d.setDate(d.getDate() - DAYS + 1 + i);
    const n = p.days[dayKey(d)]?.runs ?? 0;
    return h('li', { class: n ? (n >= 10 ? 'much' : 'some') : null, title: `${d.toLocaleDateString('en', { day: 'numeric', month: 'long' })}: ${n} ${n === 1 ? 'text' : 'texts'}` });
  });
  const practised = days.filter((d) => d.className).length;

  const last = p.runs.slice(-50);
  const speeds = last.filter((r) => r.wpm !== null).map((r) => Math.round(r.wpm));
  const right = last.filter((r) => r.accuracy !== null).map((r) => Math.floor(r.accuracy * 100));
  const board = createKeyboard({ hands: false });
  board.heat(Object.fromEntries(Object.entries(p.keys).filter(([, k]) => k.n >= 5).map(([ch, k]) => [ch, k.miss / k.n])));
  const weak = weakKeys(p.keys);
  const pairs = weakPairs(p.pairs);
  const list = (items) => items.flatMap((x) => [h('kbd', {}, x)]);

  return {
    title: 'Progress', nav: 'progress',
    el: h('div', { class: 'stack page' }, top,
      h('dl', { class: 'facts-row' },
        fact('WPM, last 10 texts', speed === null ? '–' : Math.round(speed)), fact('CPM, last 10 texts', speed === null ? '–' : Math.round(speed * 5)), fact('accuracy, last 10 texts', percent(average('accuracy'))),
        fact(`best WPM at ${TARGET * 100}% or more`, best ? Math.round(best) : '–'), fact('minutes typed', Math.round(minutes))),
      h('div', { class: 'pair' }, speeds.length ? chart('Speed', speeds, ' WPM', [0, Math.max(40, Math.ceil(Math.max(...speeds) / 20) * 20)]) : '',
        right.length ? chart('Accuracy', right, '%', [Math.min(80, Math.floor(Math.min(...right) / 10) * 10), 100]) : ''),
      h('section', { class: 'stack tight' }, h('h2', {}, 'Practice days'), h('p', {}, `${practised} of the last ${DAYS} days.`),
        h('ul', { class: 'days', 'aria-hidden': 'true' }, days)),
      h('section', { class: 'stack tight' }, h('h2', {}, 'Difficult keys'),
        h('p', {}, 'The stronger the red, the more often your first try was wrong.'),
        board.el,
        weak ? h('p', { class: 'row' }, 'Keys', list([...weak]), pairs.length ? 'Pairs' : '', list(pairs)) : h('p', {}, 'No difficult keys found yet. A key counts after 10 presses.'),
        h('div', {}, h('a', { class: 'btn primary', href: '#/practice', 'data-next': true }, 'Go to Practice', keySign('Enter')))),
      h('section', { class: 'stack tight' }, h('h2', {}, 'MATLAB you have typed'),
        h('p', {}, 'Concepts you have met at least once. This counts what you typed, not what you understand.'),
        h('ul', { class: 'known' }, units.map((u) => {
          const all = new Set([...u.lessons.flatMap((l) => l.items), ...u.practice].flatMap((x) => x.concepts));
          const met = [...all].filter((c) => p.concepts[`${u.n} ${c}`]).length;
          return h('li', {}, h('span', {}, `${u.n}. ${u.name}`), h('i', { 'aria-hidden': 'true' }, h('b', { style: `width:${(100 * met) / all.size}%` })), h('span', { class: 'muted' }, `${met} of ${all.size}`));
        })))),
  };
}
