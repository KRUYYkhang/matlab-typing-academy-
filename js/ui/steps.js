// The seven parts of a lesson. Each function returns { body, side?, cleanup?, start? }.
// `ctx` gives: lesson, code, bare, finish(step), answer(question, right), saveRun(stats, keys), nextLink()
import { matchesBlank, matchesFix, matchesNumber } from '../lesson-rules.js';
import { typingExercise } from './exercise.js';
import { h, listing, copyButton, keySign, verifiedTag } from './dom.js';

export const STEPS = [
  { id: 'learn', name: 'Learn', render: learn },
  { id: 'predict', name: 'Predict', render: predict },
  { id: 'output', name: 'Output', render: output },
  { id: 'type', name: 'Type', render: type },
  { id: 'complete', name: 'Complete', render: complete },
  { id: 'debug', name: 'Debug', render: debug },
  { id: 'practise', name: 'Practise', render: practise },
];

const card = (title, ...children) => h('section', { class: 'card stack tight' }, title && h('h2', {}, title), ...children);
const codeSheet = (ctx, code = ctx.code, name = 'stress_bar.m') => h('section', { class: 'sheet' },
  h('div', { class: 'sheet-head' }, h('strong', {}, h('code', {}, name)), verifiedTag(ctx.lesson.verified), copyButton(code)),
  listing(code.split('\n')));
const say = (box, good, title, ...rest) =>
  box.replaceChildren(h('p', {}, h('strong', { class: good ? 'good' : 'bad' }, title), ' ', ...rest));
// Shows the "next" row and moves there, so one more Enter continues.
const offerNext = (row) => {
  row.hidden = false;
  row.querySelector('a').focus({ preventScroll: true });
  row.scrollIntoView({ block: 'nearest' });
};
const answerField = (props) => h('input', { type: 'text', autocomplete: 'off', autocapitalize: 'off', autocorrect: 'off', spellcheck: 'false', ...props });

function learn(ctx) {
  const { lesson } = ctx;
  const figure = h('div', { class: 'figure', role: 'img', 'aria-label': lesson.figure }, ctx.figure ?? '');
  return {
    body: [
      card('The idea', ...lesson.concept.map((p) => h('p', {}, p)), figure),
      h('p', { class: 'muted' }, 'The % lines explain the code. You will type them too, so read them first.'),
      codeSheet(ctx),
      h('div', { class: 'row' }, ctx.nextLink(() => ctx.finish('learn'))),
    ],
    side: [
      card('Symbols in this lesson', h('dl', { class: 'defs' }, lesson.syntax.flatMap((x) => [h('dt', {}, x.code), h('dd', {}, x.text)]))),
      card('MathWorks reference', ...lesson.docs.map((d) => h('a', { href: d.url, target: '_blank', rel: 'noopener' }, d.label))),
    ],
  };
}

function predict(ctx) {
  let left = ctx.lesson.predict.length;
  const next = h('div', { class: 'row', hidden: true }, ctx.nextLink());
  const waiting = []; // for each open question, its buttons
  const questions = ctx.lesson.predict.map((q) => {
    const feedback = h('div', { class: 'feedback', role: 'status' });
    const buttons = q.options.map((text, i) => h('button', { class: 'option', type: 'button', onclick: () => {
      waiting.splice(waiting.indexOf(buttons), 1);
      const right = i === q.answer;
      buttons.forEach((b, j) => {
        b.disabled = true;
        if (j === q.answer) b.classList.add('right');
        else if (j === i) b.classList.add('wrong');
      });
      say(feedback, right, right ? 'Right.' : 'Not this time.', q.why);
      ctx.answer(q.id, right);
      if (--left === 0) { ctx.finish('predict'); offerNext(next); }
      else waiting[0].at(-1).scrollIntoView({ block: 'nearest' });
    } }, keySign(i + 1), h('span', {}, text)));
    waiting.push(buttons);
    return h('fieldset', { class: 'card stack tight' }, h('legend', {}, q.question), h('div', { class: 'options' }, buttons), feedback);
  });
  // 1, 2 and 3 answer the first open question.
  const onKey = (e) => {
    if (e.repeat || e.ctrlKey || e.altKey || e.metaKey) return;
    waiting[0]?.[Number(e.key) - 1]?.click();
  };
  addEventListener('keydown', onKey);
  return {
    body: [h('p', { class: 'muted' }, 'Read the code and decide before you see the result.'), codeSheet(ctx, ctx.bare), ...questions, next],
    cleanup: () => removeEventListener('keydown', onKey),
  };
}

function output(ctx) {
  const { lesson } = ctx;
  const origin = lesson.verified ? 'Checked in MATLAB.' : 'Calculated for this lesson. Not yet run in MATLAB.';
  return {
    body: [
      h('section', { class: 'sheet' },
        h('div', { class: 'sheet-head' }, h('strong', {}, 'Expected in the Command Window'), verifiedTag(lesson.verified)),
        h('div', { class: 'output', tabindex: '0' }, lesson.output)),
      card('What it means', ...lesson.meaning.map((p) => h('p', {}, p))),
      card('Check it yourself', h('ol', {},
        h('li', {}, 'Copy the code and open MATLAB or MATLAB Online.'),
        h('li', {}, 'Make a new script, paste the code and run it.'),
        h('li', {}, 'Compare the Command Window and the workspace with this page.')),
      h('div', {}, copyButton(ctx.code))),
      h('div', { class: 'row' }, ctx.nextLink(() => ctx.finish('output'))),
    ],
    side: [card('Expected workspace',
      h('table', { class: 'vars' },
        h('thead', {}, h('tr', {}, h('th', { scope: 'col' }, 'Name'), h('th', { scope: 'col' }, 'Value'))),
        h('tbody', {}, lesson.workspace.map(([n, v]) => h('tr', {}, h('th', { scope: 'row' }, n), h('td', {}, v))))),
      h('p', { class: 'small muted' }, `${origin} Values are shown as in MATLAB's short format.`))],
  };
}

function type(ctx) {
  return typingExercise({
    code: ctx.code, fileName: 'stress_bar.m', tag: verifiedTag(ctx.lesson.verified),
    onDone: (stats, keys) => { ctx.saveRun(stats, keys); ctx.finish('type'); },
    next: () => ctx.nextLink(),
    note: h('section', { class: 'card stack tight fades' }, h('h2', {}, 'Try it in MATLAB'),
      h('p', { class: 'small' }, 'Drag over the code to select a part, or press ', h('kbd', {}, 'Ctrl'), ' + ', h('kbd', {}, 'C'), ' while typing to copy the whole script. The copy is always the correct code, even if you made a mistake.')),
    reload: ctx.reload,
  });
}

function complete(ctx) {
  const blanks = Object.fromEntries(ctx.lesson.complete.map((b) => [b.line, b]));
  const feedback = h('div', { class: 'feedback stack tight', role: 'status' });
  const next = h('div', { class: 'row', hidden: true }, ctx.nextLink());
  const fields = {};
  const lines = ctx.bare.split('\n').map((line, i) => {
    const b = blanks[i + 1];
    if (!b) return line;
    fields[b.id] = answerField({ class: 'field blank', 'aria-label': `Missing code on line ${b.line}` });
    const rest = line.slice(line.indexOf(b.after, b.before.length) + b.after.length);
    return [b.before, fields[b.id], b.after, h('span', { class: 'tok-comment' }, rest)];
  });
  const check = (e) => {
    e.preventDefault();
    const hints = [];
    for (const b of ctx.lesson.complete) {
      const field = fields[b.id];
      const right = matchesBlank(field.value, b.accept);
      field.classList.toggle('right', right);
      field.classList.toggle('wrong', !right);
      field.setAttribute('aria-invalid', String(!right));
      if (field.value.trim()) ctx.answer(b.id, right);
      if (!right) hints.push(h('p', {}, h('strong', { class: 'bad' }, `Line ${b.line}: `), b.hint));
    }
    if (hints.length) {
      feedback.replaceChildren(...hints);
      e.target.querySelector('.wrong').focus();
    } else {
      say(feedback, true, 'All correct.', 'The script is complete.');
      ctx.finish('complete');
      offerNext(next);
    }
  };
  const reveal = () => {
    for (const b of ctx.lesson.complete) { ctx.answer(b.id, false); fields[b.id].value = b.accept[0]; }
    feedback.replaceChildren(h('p', {}, 'The answers are filled in. Read them, then press Check.'));
    checkButton.focus();
  };
  // Enter goes to the next empty blank, and checks when none is left.
  const order = ctx.lesson.complete.map((b) => fields[b.id]);
  for (const field of order) {
    field.addEventListener('keydown', (e) => {
      const empty = order.find((f) => !f.value.trim() && f !== field);
      if (e.key === 'Enter' && field.value.trim() && empty) { e.preventDefault(); empty.focus(); }
    });
  }
  const checkButton = h('button', { class: 'btn primary', type: 'submit' }, 'Check', keySign('Enter'));
  return { start: () => order[0].focus({ preventScroll: true }), body: [
    h('p', { class: 'muted' }, 'Fill in the missing parts from memory. Spaces do not matter.'),
    h('form', { class: 'stack', onsubmit: check },
      h('section', { class: 'sheet' }, h('div', { class: 'sheet-head' }, h('strong', {}, h('code', {}, 'stress_bar.m'))), listing(lines)),
      h('div', { class: 'row' }, checkButton, h('button', { class: 'btn', type: 'button', onclick: reveal }, 'Show the answers'))),
    feedback, next] };
}

function debug(ctx) {
  let left = ctx.lesson.debug.length;
  const next = h('div', { class: 'row', hidden: true }, ctx.nextLink());
  const picks = [];
  const cards = ctx.lesson.debug.map((bug, n) => {
    const lines = ctx.bare.split('\n');
    const comment = lines[bug.line - 1].match(/%.*$/)?.[0];
    lines[bug.line - 1] = comment ? `${bug.broken} ${comment}` : bug.broken;
    const pick = answerField({ class: 'field', inputmode: 'numeric', maxlength: '2', size: '3' });
    const text = answerField({ class: 'field grow' });
    picks.push(pick);
    pick.addEventListener('input', () => { text.value = lines[pick.value - 1] ?? ''; }); // copies the line, ready to edit
    pick.addEventListener('keydown', (e) => {
      if (e.key !== 'Enter' || !lines[pick.value - 1]) return;
      e.preventDefault();
      text.focus();
    });
    const feedback = h('div', { class: 'feedback', role: 'status' });
    let solved = false;
    const solve = () => {
      if (solved) return;
      solved = true;
      pick.dataset.solved = 'yes';
      if (--left === 0) { ctx.finish('debug'); offerNext(next); }
      else picks.find((p) => p !== pick && !p.dataset.solved).focus();
    };
    const check = (e) => {
      e.preventDefault();
      if (!lines[pick.value - 1]) { say(feedback, false, `Enter a line number from 1 to ${lines.length}.`); pick.focus(); return; }
      const right = matchesFix(Number(pick.value), text.value, bug.fixes);
      ctx.answer(bug.id, right);
      if (right) { say(feedback, true, 'Fixed.', bug.why); solve(); }
      else say(feedback, false, 'Not a fix I know.', 'This page compares text and cannot run MATLAB. Read the symptom again, or test your version in MATLAB.');
    };
    const reveal = () => {
      ctx.answer(bug.id, false);
      const fix = bug.fixes[0];
      feedback.replaceChildren(h('p', {}, `Line ${fix.line}: `, h('code', {}, `${fix.accept[0]};`), ' ', bug.why));
      solve();
    };
    return h('section', { class: 'card stack tight' },
      h('h2', {}, `Bug ${n + 1}`), h('p', {}, bug.symptom),
      h('div', { class: 'sheet' }, listing(lines)),
      h('form', { class: 'stack tight', onsubmit: check },
        h('div', { class: 'row' }, h('label', { class: 'row' }, 'Line number', pick), h('label', { class: 'row grow' }, 'Correct line', text)),
        h('div', { class: 'row' }, h('button', { class: 'btn primary', type: 'submit' }, 'Check', keySign('Enter')), h('button', { class: 'btn', type: 'button', onclick: reveal }, 'Show the fix'))),
      feedback);
  });
  return { body: [h('p', { class: 'muted' }, 'Each script below has one mistake. Enter the line number, press Enter, correct the line, and press Enter again.'), ...cards, next],
    start: () => picks[0].focus({ preventScroll: true }) };
}

function practise(ctx) {
  const p = ctx.lesson.practice;
  const field = answerField({ class: 'field', inputmode: 'decimal', size: '10' });
  const feedback = h('div', { class: 'feedback', role: 'status' });
  const solution = h('section', { class: 'sheet', hidden: true },
    h('div', { class: 'sheet-head' }, h('strong', {}, 'One way to write it'), verifiedTag(null), copyButton(ctx.solution)),
    listing(ctx.solution.split('\n')));
  const done = h('div', { class: 'row', hidden: true }, h('a', { class: 'btn primary', href: '#/', 'data-next': true }, 'Finish the lesson', keySign('Enter')));
  const end = () => { solution.hidden = false; ctx.finish('practise'); offerNext(done); };
  const check = (e) => {
    e.preventDefault();
    if (!field.value.trim()) return;
    const right = matchesNumber(field.value, p.answer, p.tolerance);
    ctx.answer(p.id, right);
    if (right) { say(feedback, true, 'That matches.', 'Your script agrees with the calculated value. Compare it with the version below.'); end(); }
    else say(feedback, false, 'That does not match.', 'Check that the load is in newtons and the diameter is in metres.');
  };
  return { start: () => field.focus({ preventScroll: true }), body: [
    card('Your turn in MATLAB', h('p', {}, p.task), h('p', { class: 'muted' }, 'Write and run it in MATLAB, then enter the number it prints.'),
      h('form', { class: 'row', onsubmit: check }, h('label', { class: 'row' }, 'Stress', field, p.unit), h('button', { class: 'btn primary', type: 'submit' }, 'Check', keySign('Enter')),
        h('button', { class: 'btn', type: 'button', onclick: () => { ctx.answer(p.id, false); feedback.replaceChildren(h('p', {}, `The calculated value is ${p.answer} ${p.unit}.`)); end(); } }, 'Show the solution')),
      feedback),
    solution, done] };
}
