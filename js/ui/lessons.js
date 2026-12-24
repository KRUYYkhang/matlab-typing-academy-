// Lessons: the units in order, then drills for single keys.
import { codeForMatlab, joinCode, pickLines, pickWords } from '../library.js';
import { progress, recordRun } from '../progress/store.js';
import { loadKeys, loadUnits } from './content.js';
import { typingPage } from './typing-page.js';
import { h, percent } from './dom.js';

async function load() {
  const [units, keys] = await Promise.all([loadUnits(), loadKeys()]);
  const lessons = units.flatMap((u) => u.lessons.map((l, i) => ({ ...l, id: `u${u.n}-${i + 1}`, unitName: u.name })));
  const drills = keys.lessons.map((l) => ({ ...l, id: `key-${l.id}`, title: l.name }));
  return { units, lessons, drills, words: keys.words };
}

export async function lessonView(id, reload) {
  const { units, lessons, drills, words } = await load();
  const all = [...lessons, ...drills];
  const at = all.findIndex((l) => l.id === id);
  if (at === -1) return listView(units, lessons, drills);
  const lesson = all[at];
  const items = lesson.items ?? pickLines(units.flatMap((u) => u.practice).filter((x) => x.format === 'line' && !x.release), 5, lesson.keys);
  const words_ = lesson.items ? '' : pickWords(words, 7, lesson.keys);
  const following = all[at + 1];
  return typingPage({
    title: lesson.title, nav: 'lessons', reload,
    left: [h('a', { href: '#/lessons' }, lesson.items ? `${lesson.unit}. ${lesson.unitName}` : 'Key drills'), h('strong', {}, lesson.title)],
    code: words_ + joinCode(items), copyText: words_ + codeForMatlab(items),
    next: following ? `#/lessons/${following.id}` : '#/lessons', nextLabel: following ? `Next: ${following.title}` : 'Back to lessons',
    previous: at > 0 && `#/lessons/${all[at - 1].id}`,
    kind: lesson.items ? 'lesson' : 'drill',
    record: (stats, engine) => recordRun({ source: id, kind: lesson.items ? 'lesson' : 'drill', items: lesson.items, lesson: id }, stats, engine),
  });
}

function listView(units, lessons, drills) {
  const { done } = progress();
  const first = [...lessons, ...drills].find((l) => !done[l.id]) ?? lessons[0];
  const link = (l) => h('li', {}, h('a', { href: `#/lessons/${l.id}`, 'data-next': l === first }, l.title),
    done[l.id] ? h('span', { class: 'muted' }, `✓ best ${percent(done[l.id])}`) : l === first ? h('span', { class: 'start' }, 'Press Enter to start here') : '');
  return {
    title: 'Lessons', nav: 'lessons',
    el: h('div', { class: 'stack page' }, h('h1', { tabindex: '-1' }, 'Lessons'),
      h('p', {}, 'Each lesson starts with single lines that explain themselves, then uses them in real code. You type the comments too. Every lesson is open from the start.'),
      h('div', { class: 'units' }, units.map((u) => h('section', {},
        h('h2', {}, h('span', { class: 'unit-n' }, u.n), u.name),
        h('ol', {}, lessons.filter((l) => l.unit === u.n).map(link))))),
      h('h2', {}, 'Key drills'),
      h('p', {}, 'Short texts for one group of keys, from the home row to MATLAB symbols.'),
      h('ol', { class: 'drills' }, drills.map(link))),
  };
}
