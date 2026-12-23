// "Practice" opens straight into random MATLAB code. "Lessons" are fixed scripts on one topic, and key drills.
import { linePairs, pickLines, pickSection, pickWords, sections, weakKeys } from '../practice.js';
import { finishLesson, progress, recordRun, saveSettings, settings } from '../progress/store.js';
import { TARGET, copyNote, exercisePage } from './exercise.js';
import { h, keySign, notRunTag } from './dom.js';

const LEVELS = [['easy', 'Easy: lines'], ['medium', 'Medium: blocks'], ['advanced', 'Advanced: projects'], ['weak', 'My weak keys']];
let previous; // title of the last block or project, so it does not come twice in a row

async function getText(file) {
  const res = await fetch(`courses/matlab/${file}`);
  if (!res.ok) throw new Error(`${file}: ${res.status}`);
  return res.text();
}

const nextButton = (href, label) => h('a', { class: 'btn primary', href, 'data-next': true }, label, keySign('Enter'));
const shared = (reload) => ({ tag: notRunTag(), note: copyNote(), reload });

// Topics first, then keys. Each has an id, a name and either the code or the keys to drill.
async function loadLessons() {
  const { words, lessons } = JSON.parse(await getText('keys.json'));
  const topics = sections(await getText('topic_lessons.m')).map((s, i) => ({ id: `topic-${i + 1}`, name: s.title, code: s.code }));
  return { words, topics, drills: lessons.map((l) => ({ ...l, id: `key-${l.id}` })) };
}

export async function practiceView(level, count, reload) {
  const saved = settings().practice;
  const mode = LEVELS.some(([id]) => id === level) ? level : saved;
  if (mode !== saved) saveSettings({ practice: mode });

  const again = `#/practice/${mode}/${(Number(count) || 0) + 1}`; // a new number makes a new text
  const tabs = h('nav', { 'aria-label': 'Level', class: 'tabs' },
    LEVELS.map(([id, name]) => h('a', { href: `#/practice/${id}`, 'aria-current': id === mode && 'page' }, name)),
    h('a', { href: again, class: 'new-text' }, 'New text'));

  let title;
  let code;
  if (mode === 'medium' || mode === 'advanced') {
    const chosen = pickSection(sections(await getText(mode === 'medium' ? 'practice_blocks.m' : 'practice_projects.m')), previous);
    previous = title = chosen.title;
    code = chosen.code;
  } else {
    const pairs = linePairs(await getText('practice_lines.m'));
    const keys = mode === 'weak' ? weakKeys(progress().keys) : '';
    if (mode === 'weak' && !keys) {
      return { title: 'My weak keys', nav: 'practice', el: h('div', { class: 'stack' }, h('h1', { tabindex: '-1' }, 'My weak keys'), tabs,
        h('section', { class: 'card stack tight' }, h('h2', {}, 'Not enough typing yet'),
          h('p', {}, 'Type a few texts first. When you miss the same key several times, this page gives you more code with it.'),
          h('div', {}, nextButton('#/practice/easy', 'Start with easy lines')))) };
    }
    title = keys ? `Weak keys: ${[...keys].join(' ')}` : 'Random lines';
    code = keys ? pickWords((await loadLessons()).words, 7, keys) + pickLines(pairs, 3, keys) : pickLines(pairs, 4);
  }
  return exercisePage({
    ...shared(reload), title, nav: 'practice', head: tabs, code, fileName: title,
    onDone: (stats, keys) => recordRun(mode, stats, keys),
    next: () => nextButton(again, 'Next text'),
  });
}

export async function lessonView(id, reload) {
  const { words, topics, drills } = await loadLessons();
  const all = [...topics, ...drills];
  const at = all.findIndex((l) => l.id === id);
  if (at === -1) return listView(topics, drills);
  const lesson = all[at];
  const following = all[at + 1];
  return exercisePage({
    ...shared(reload), title: lesson.name, nav: 'lesson', fileName: lesson.name,
    code: lesson.code ?? pickWords(words, 7, lesson.keys) + pickLines(linePairs(await getText('practice_lines.m')), 3, lesson.keys),
    onDone: (stats, keys) => {
      recordRun(id, stats, keys);
      if (stats.accuracy >= TARGET) finishLesson(id);
    },
    next: () => (following ? nextButton(`#/lesson/${following.id}`, `Next: ${following.name}`) : nextButton('#/lessons', 'Back to lessons')),
  });
}

function listView(topics, drills) {
  const { done } = progress();
  const first = [...topics, ...drills].find((l) => !done[l.id]) ?? topics[0];
  const cards = (list, text) => h('div', { class: 'cards' }, list.map((l, i) => h('a', { class: 'lesson-card', href: `#/lesson/${l.id}`, 'data-next': l === first },
    h('p', { class: 'small muted' }, `${i + 1}${done[l.id] ? ' ✓ done' : ''}`), h('h3', {}, l.name), text(l))));
  return {
    title: 'Lessons', nav: 'lesson',
    el: h('div', { class: 'stack' }, h('h1', { tabindex: '-1' }, 'Lessons'),
      h('p', { class: 'muted' }, 'Each lesson is one script. The % lines explain the code, and you type them too. Reach 95% accuracy to finish a lesson.'),
      h('h2', {}, 'MATLAB topics'),
      cards(topics, (l) => h('p', { class: 'small muted' }, `${l.code.split('\n').length} lines`)),
      h('h2', {}, 'Keyboard'),
      cards(drills, (l) => h('p', { class: 'keys-line' }, [...l.keys].join(' ')))),
  };
}
