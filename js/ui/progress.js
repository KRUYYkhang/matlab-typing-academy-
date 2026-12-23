import { progress } from '../progress/store.js';
import { weakKeys } from '../practice.js';
import { TARGET } from './exercise.js';
import { percent } from './typing-area.js';
import { h, keySign } from './dom.js';

const dayKey = (d) => `${d.getFullYear()}-${d.getMonth()}-${d.getDate()}`;

function lastSevenDays(runs) {
  const practised = new Set(runs.map((r) => dayKey(new Date(r.at))));
  return Array.from({ length: 7 }, (_, i) => {
    const d = new Date();
    d.setDate(d.getDate() - 6 + i);
    return { name: d.toLocaleDateString('en', { weekday: 'short' }).slice(0, 2), full: d.toLocaleDateString('en', { weekday: 'long' }), on: practised.has(dayKey(d)) };
  });
}

export function progressView() {
  const p = progress();
  const days = lastSevenDays(p.runs);
  const recent = p.runs.slice(-10);
  const average = (field) => recent.reduce((sum, r) => sum + (r[field] ?? 0), 0) / recent.length;
  const best = Math.max(0, ...p.runs.filter((r) => r.accuracy >= TARGET).map((r) => r.wpm ?? 0));
  const weak = weakKeys(p.keys);
  const fact = (label, value) => h('div', {}, h('dt', {}, label), h('dd', {}, value));
  return {
    title: 'Progress', nav: 'progress',
    el: h('div', { class: 'stack' }, h('h1', { tabindex: '-1' }, 'Progress'),
      h('section', { class: 'card stack tight' },
        h('p', { class: 'small muted' }, `Typing days in the last week: ${days.filter((d) => d.on).length}`),
        h('ul', { class: 'days' }, days.map((d) => h('li', { class: d.on && 'on', 'aria-label': `${d.full}: ${d.on ? 'practised' : 'no typing'}` }, d.name))),
        h('dl', { class: 'facts' },
          fact('Speed, last 10 texts', recent.length ? `${Math.round(average('wpm'))} WPM` : 'None yet'),
          fact('Accuracy, last 10 texts', recent.length ? percent(average('accuracy')) : 'None yet'),
          fact('Best speed at 95% or more', best ? `${Math.round(best)} WPM` : 'None yet'),
          fact('Lessons finished', Object.keys(p.done).length),
          fact('Weak keys', weak ? [...weak].join(' ') : 'None found')),
        h('div', { class: 'row' }, h('a', { class: 'btn primary', href: weak ? '#/practice/weak' : '#/practice', 'data-next': true }, weak ? 'Practise my weak keys' : 'Practise', keySign('Enter'))))),
  };
}
