// Start here: chooses which page to show and applies the settings.
import { settings, saveSettings } from './progress/store.js';
import { homeView } from './ui/home.js';
import { customView } from './ui/custom.js';
import { lessonView } from './ui/lesson.js';
import { settingsView } from './ui/settings.js';
import { h } from './ui/dom.js';

const main = document.getElementById('main');
const root = document.documentElement;
let cleanup = null;
let latest = 0;

function applySettings() {
  const { theme, codeSize } = settings();
  if (theme === 'dark' || theme === 'light') root.dataset.theme = theme;
  else delete root.dataset.theme;
  root.style.setProperty('--code-size', `${codeSize}px`);
}

// Addresses look like #/ , #/settings, #/custom/<text id> and #/lesson/<lesson id>/<step>
function viewFor(hash) {
  const [page, id, step] = hash.replace(/^#\/?/, '').split('/');
  if (page === 'settings') return settingsView(applySettings);
  if (page === 'custom') return customView(id, show);
  if (page === 'lesson' && /^[\w-]+$/.test(id ?? '')) return lessonView(id, step, show);
  return homeView();
}

async function show() {
  const turn = ++latest;
  let view;
  try {
    view = await viewFor(location.hash);
  } catch (error) {
    console.error(error);
    view = { title: 'Page not loaded', el: h('div', { class: 'card stack tight' }, h('h1', { tabindex: '-1' }, 'This page did not load'),
      h('p', {}, 'The lesson may not exist, or the connection was lost.'), h('div', {}, h('a', { class: 'btn primary', href: '#/' }, 'Go to Home'))) };
  }
  if (turn !== latest) { view.cleanup?.(); return; } // a newer page was asked for meanwhile
  cleanup?.();
  cleanup = view.cleanup ?? null;
  main.replaceChildren(view.el);
  document.title = `${view.title} | MATLAB Typing Academy`;
  for (const a of document.querySelectorAll('[data-nav]')) {
    if (a.dataset.nav === view.nav) a.setAttribute('aria-current', 'page');
    else a.removeAttribute('aria-current');
  }
  scrollTo(0, 0);
  if (turn > 1) main.querySelector('h1')?.focus({ preventScroll: true });
  view.start?.();
}

document.getElementById('theme').addEventListener('click', () => {
  const dark = getComputedStyle(root).colorScheme === 'dark';
  saveSettings({ theme: dark ? 'light' : 'dark' });
  applySettings();
  const pick = document.getElementById('theme-pick');
  if (pick) pick.value = settings().theme;
});
// Enter means "next" anywhere outside a field or button. Each page marks its next link with data-next.
addEventListener('keydown', (e) => {
  if (e.key !== 'Enter' || e.repeat || e.isComposing || e.ctrlKey || e.altKey || e.metaKey) return;
  if (e.target.closest?.('a, button, input, select, textarea')) return;
  const next = [...main.querySelectorAll('[data-next]')].find((el) => el.offsetParent);
  if (next) { e.preventDefault(); next.click(); }
});
document.getElementById('skip').addEventListener('click', (e) => { e.preventDefault(); main.focus(); });
addEventListener('hashchange', show);
applySettings();
show();
