import { progress } from '../progress/store.js';
import { cleanCode, withoutExplanations } from '../lesson-rules.js';
import { getText } from './lesson.js';
import { STEPS } from './steps.js';
import { percent } from './typing-area.js';
import { h, keySign, progressBar, tokens } from './dom.js';

const dayKey = (d) => `${d.getFullYear()}-${d.getMonth()}-${d.getDate()}`;

function lastSevenDays(runs) {
  const practised = new Set(runs.map((r) => dayKey(new Date(r.at))));
  return Array.from({ length: 7 }, (_, i) => {
    const d = new Date();
    d.setDate(d.getDate() - 6 + i);
    return { name: d.toLocaleDateString('en', { weekday: 'short' }).slice(0, 2), full: d.toLocaleDateString('en', { weekday: 'long' }), on: practised.has(dayKey(d)) };
  });
}

export async function homeView() {
  const course = JSON.parse(await getText('courses/matlab/course.json'));
  const p = progress();
  const current = course.lessons.find((l) => l.ready && l.id === p.last?.lesson) ?? course.lessons.find((l) => l.ready);
  const saved = p.lessons[current.id] ?? { steps: {}, answers: {} };
  const done = STEPS.filter((s) => saved.steps[s.id]).length;
  // Carry on at the last open step, or at the first unfinished one after it was completed.
  const last = STEPS.find((s) => s.id === p.last?.step);
  const step = last && !saved.steps[last.id] ? last : STEPS.find((s) => !saved.steps[s.id]) ?? STEPS[3];
  const code = withoutExplanations(cleanCode(await getText(`courses/matlab/${current.id}/demo.m`))).split('\n')[3];
  const started = Boolean(p.last);
  const complete = done === STEPS.length;

  const answers = Object.values(p.lessons).flatMap((l) => Object.values(l.answers));
  const recent = p.runs.at(-1);
  const best = p.runs.reduce((b, r) => (r.accuracy >= 0.95 && r.wpm > (b?.wpm ?? 0) ? r : b), null);
  const days = lastSevenDays(p.runs);

  return {
    title: 'Home',
    nav: 'home',
    el: h('div', { class: 'stack' },
      h('div', { class: 'split' },
        h('section', { class: 'card hero' },
          h('p', { class: 'muted' }, complete ? 'Lesson finished' : started ? 'Continue where you stopped' : 'Type real MATLAB. Understand every line.'),
          h('h1', { tabindex: '-1' }, current.title),
          h('div', { class: 'hero-code', 'aria-hidden': 'true' }, tokens(code).map((t) => h('span', { class: t.kind }, t.text))),
          h('div', { class: 'row' },
            h('a', { class: 'btn primary', href: `#/lesson/${current.id}/${step.id}`, 'data-next': true }, complete ? 'Type it again' : started ? `Continue: ${step.name}` : 'Start lesson 1', keySign('Enter')),
            progressBar(`${done} of ${STEPS.length} steps done`, done, STEPS.length))),
        h('section', { class: 'card stack tight' },
          h('h2', {}, 'Your practice'),
          h('p', { class: 'small muted' }, `Typing days this week: ${days.filter((d) => d.on).length}`),
          h('ul', { class: 'days' }, days.map((d) => h('li', { class: d.on && 'on', 'aria-label': `${d.full}: ${d.on ? 'practised' : 'no typing'}` }, d.name))),
          h('dl', { class: 'facts' },
            h('div', {}, h('dt', {}, 'Last typing run'), h('dd', {}, recent ? `${percent(recent.accuracy)}, ${Math.round(recent.wpm ?? 0)} WPM` : 'None yet')),
            h('div', {}, h('dt', {}, 'Best speed (95%+)'), h('dd', {}, best ? `${Math.round(best.wpm)} WPM` : 'None yet')),
            h('div', {}, h('dt', {}, 'Understanding'), h('dd', {}, answers.length ? `${answers.filter(Boolean).length} of ${answers.length} first try` : 'No answers yet'))))),
      h('section', { class: 'stack tight' },
        h('h2', {}, 'MATLAB course'),
        h('div', { class: 'cards' }, course.lessons.map((l, i) => {
          const inside = [h('p', { class: 'small muted' }, `Lesson ${i + 1}${l.ready ? '' : ', planned'}`), h('h3', {}, l.title), h('p', { class: 'small muted' }, l.topics)];
          return l.ready ? h('a', { class: 'lesson-card', href: `#/lesson/${l.id}` }, inside) : h('div', { class: 'lesson-card planned' }, inside);
        })))),
  };
}
