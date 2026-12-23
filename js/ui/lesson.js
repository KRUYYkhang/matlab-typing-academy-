import { cleanCode, withoutExplanations } from '../lesson-rules.js';
import { visit, finishStep, recordAnswer, recordRun, progress } from '../progress/store.js';
import { STEPS } from './steps.js';
import { h, keySign } from './dom.js';

export async function getText(path) {
  const res = await fetch(path);
  if (!res.ok) throw new Error(`${path}: ${res.status}`);
  return res.text();
}

export async function lessonView(id, stepId, reload) {
  const dir = `courses/matlab/${id}`;
  const [json, demo, practice, svg] = await Promise.all(
    ['lesson.json', 'demo.m', 'practice.m', 'figure.svg'].map((f) => getText(`${dir}/${f}`)));
  const lesson = JSON.parse(json);
  const index = Math.max(0, STEPS.findIndex((s) => s.id === stepId));
  const step = STEPS[index];
  const following = STEPS[index + 1];
  visit(id, step.id);

  const stepper = h('ol', { class: 'steps' });
  const drawStepper = () => {
    const done = progress().lessons[id]?.steps ?? {};
    stepper.replaceChildren(...STEPS.map((s, i) => h('li', {}, h('a', {
      href: `#/lesson/${id}/${s.id}`, class: done[s.id] && 'done', 'aria-current': s === step && 'step',
      'aria-label': `Step ${i + 1}, ${s.name}${done[s.id] ? ', done' : ''}`,
    }, h('span', {}, done[s.id] ? '✓' : i + 1), h('span', { class: 'name' }, s.name)))));
  };
  drawStepper();

  const ctx = {
    lesson,
    code: cleanCode(demo), // with explanations: read, typed and copied
    bare: withoutExplanations(cleanCode(demo)), // without them: questions
    solution: cleanCode(practice),
    figure: document.importNode(new DOMParser().parseFromString(svg, 'image/svg+xml').documentElement, true),
    finish: (s) => { finishStep(id, s); drawStepper(); },
    answer: (q, right) => recordAnswer(id, q, right),
    saveRun: (stats, keys) => recordRun(id, stats, keys),
    nextLink: (before) => h('a', { class: 'btn primary', href: `#/lesson/${id}/${following?.id ?? step.id}`, onclick: before, 'data-next': true }, `Next: ${following?.name}`, keySign('Enter')),
    reload,
  };
  const { body, side, start, cleanup } = step.render(ctx);

  return {
    title: `${step.name}: ${lesson.title}`,
    nav: 'lesson',
    start,
    cleanup,
    el: h('div', { class: 'stack' },
      h('div', { class: 'stack tight fades' },
        h('h1', { tabindex: '-1' }, lesson.title),
        step.id === 'learn' && h('p', {}, lesson.objective),
        h('nav', { 'aria-label': 'Lesson steps' }, stepper),
        h('p', { class: 'small muted phone-only' }, `Step ${index + 1} of ${STEPS.length}: ${step.name}`)),
      side
        ? h('div', { class: 'split' }, h('div', { class: 'stack' }, body), h('aside', { class: 'stack' }, side))
        : h('div', { class: 'stack' }, body)),
  };
}
