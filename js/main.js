// Start here: chooses which page to show.
import { applySettings } from './ui/theme.js';
import { customView } from './ui/custom.js';
import { lessonView } from './ui/lessons.js';
import { practiceView } from './ui/practice.js';
import { progressView } from './ui/progress.js';
import { settingsView } from './ui/settings.js';
import { h } from './ui/dom.js';

const main = document.getElementById('main');
let cleanup = null;
let latest = 0;

// Addresses look like #/practice/<number>, #/lessons/<lesson id>, #/custom/<text id>, #/progress and #/settings
function viewFor(hash) {
  const [page, id] = hash.replace(/^#\/?/, '').split('/');
  if (page === 'settings') return settingsView(show);
  if (page === 'progress') return progressView();
  if (page === 'lessons' || page === 'lesson') return lessonView(id, show);
  if (page === 'custom') return customView(id, show);
  return practiceView(id, show);
}

async function show() {
  const turn = ++latest;
  let view;
  try {
    view = await viewFor(location.hash);
  } catch (error) {
    console.error(error);
    view = { title: 'Page not loaded', el: h('div', { class: 'stack page' }, h('h1', { tabindex: '-1' }, 'This page did not load'),
      h('p', {}, 'Check your internet connection.'), h('div', {}, h('button', { class: 'btn primary', type: 'button', onclick: show }, 'Try again'))) };
  }
  if (turn !== latest) { view.cleanup?.(); return; } // a newer page was asked for meanwhile
  cleanup?.();
  cleanup = view.cleanup ?? null;
  main.replaceChildren(view.el);
  document.documentElement.classList.toggle('desk-page', Boolean(view.desk));
  document.title = `${view.title} | MATLAB Typing Academy`;
  for (const a of document.querySelectorAll('[data-nav]')) {
    if (a.dataset.nav === view.nav) a.setAttribute('aria-current', 'page');
    else a.removeAttribute('aria-current');
  }
  scrollTo(0, 0);
  if (turn > 1) main.querySelector('h1')?.focus({ preventScroll: true });
  view.start?.();
}

// Enter means "next" anywhere outside a field or button. Each page marks its next link with data-next.
addEventListener('keydown', (e) => {
  if (e.key !== 'Enter' || e.repeat || e.isComposing || e.ctrlKey || e.altKey || e.metaKey) return;
  if (e.target.closest?.('a, button, input, select, textarea, dialog')) return;
  const next = [...main.querySelectorAll('[data-next]')].find((el) => el.offsetParent);
  if (next) { e.preventDefault(); next.click(); }
});
document.getElementById('skip').addEventListener('click', (e) => { e.preventDefault(); main.focus(); });
addEventListener('hashchange', show);
applySettings();
show();
