// A complete typing exercise: typing area, keyboard, statistics and result. Used by practice, lessons and your own texts.
import { settings, saveSettings } from '../progress/store.js';
import { createTypingArea, percent, clock } from './typing-area.js';
import { h, copyButton, keySign, listing } from './dom.js';

export const TARGET = 0.95;

export const copyNote = () => h('section', { class: 'card stack tight fades' }, h('h2', {}, 'Try it in MATLAB'),
  h('p', { class: 'small' }, 'Drag over the code to select a part, or press ', h('kbd', {}, 'Ctrl'), ' + ', h('kbd', {}, 'C'), ' while typing to copy all of it. The copy is always the correct code, even if you made a mistake.'));

// A page that is only a typing exercise. head goes under the title.
export function exercisePage({ title, nav, head, ...exercise }) {
  const { body, side, start, cleanup } = typingExercise(exercise);
  return {
    title, nav, start, cleanup,
    el: h('div', { class: 'stack snug' }, h('h1', { tabindex: '-1', class: 'fades' }, title), head ?? '',
      side ? h('div', { class: 'split' }, h('div', { class: 'stack snug' }, body), h('aside', { class: 'stack' }, side)) : h('div', { class: 'stack' }, body)),
  };
}

// next() makes the link that leaves the exercise. note is an optional extra card beside the text.
export function typingExercise({ onDone, next, note, reload, ...options }) {
  const touchOnly = matchMedia('(pointer: coarse)').matches && !matchMedia('(any-pointer: fine)').matches;
  if (touchOnly && !settings().physicalKeyboard) {
    return { body: [h('section', { class: 'card stack tight' }, h('h2', {}, 'Typing needs a real keyboard'),
      h('p', {}, 'Typing is made for a laptop or an attached keyboard. Here you can read the text and copy it.'),
      h('div', { class: 'row' }, next(),
        h('button', { class: 'btn', type: 'button', onclick: () => { saveSettings({ physicalKeyboard: true }); reload(); } }, 'I have a keyboard attached'))), h('section', { class: 'sheet' }, h('div', { class: 'sheet-head' }, h('strong', {}, options.fileName), copyButton(options.code, options.copyLabel)), listing(options.code.split('\n')))] };
  }

  const result = h('section', { class: 'card stack tight result', hidden: true, tabindex: '-1', 'aria-label': 'Result' });
  const area = createTypingArea({
    ...options,
    onDone: (stats, keys) => {
      onDone(stats, keys);
      const missed = Object.entries(keys).filter(([, k]) => k.miss).sort((a, b) => b[1].miss - a[1].miss).slice(0, 6);
      const name = (ch) => ({ ' ': 'Space', '\n': 'Enter' })[ch] ?? ch;
      const reached = stats.accuracy >= TARGET;
      const again = () => { result.hidden = true; area.reset(); area.focus(); area.sheet.scrollIntoView({ block: 'nearest' }); };
      const nextLink = next();
      // Many people press Enter after the last character. Wait a moment so that does not skip the result.
      nextLink.removeAttribute('data-next');
      setTimeout(() => nextLink.setAttribute('data-next', ''), 800);
      result.onkeydown = (e) => { if (e.key.toLowerCase() === 'r' && !e.ctrlKey && !e.metaKey) { e.preventDefault(); again(); } };
      result.replaceChildren(
        h('h2', {}, reached ? 'Clean run' : 'Finished'),
        h('p', {}, h('strong', {}, `${percent(stats.accuracy)} accuracy`), `, ${Math.round(stats.wpm ?? 0)} WPM, ${clock(stats.ms)}. `,
          reached ? 'You reached the 95% target. Speed comes on its own from here.' : 'The target is 95%. Go slower and look at each symbol before you press it. You can also go on.'),
        h('p', { class: 'row', hidden: !missed.length }, 'Keys to watch: ', ...missed.map(([ch, k]) => h('span', {}, h('kbd', {}, name(ch)), ` ${k.miss}×`))),
        h('div', { class: 'row' }, nextLink, h('button', { class: 'btn', type: 'button', onclick: again }, 'Type it again', keySign('R'))));
      result.hidden = false;
      result.focus({ preventScroll: true });
      result.scrollIntoView({ block: 'nearest' });
    },
  });

  return {
    body: [area.sheet, result, area.panel],
    side: [h('section', { class: 'card side-stats' }, area.stats), note,
      h('p', { class: 'small muted fades' }, 'Accuracy counts your first try at each character. The clock stops when you pause for 10 seconds. Press Esc to leave the typing area.')],
    start: () => {
      area.draw();
      area.focus();
      // On a laptop screen, scroll so that the text and the keyboard are visible together.
      if (area.panel.offsetParent && area.panel.getBoundingClientRect().bottom > innerHeight) {
        scrollBy(0, (document.querySelector('.tabs') ?? area.sheet).getBoundingClientRect().top - 12);
      }
    },
    cleanup: area.destroy,
  };
}
