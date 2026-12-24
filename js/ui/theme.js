// Applies the saved settings to the page and switches between dark and light.
import { settings, saveSettings } from '../progress/store.js';

const root = document.documentElement;
const button = document.getElementById('theme');

export function applySettings() {
  const { theme, codeSize, focus, sound } = settings();
  if (theme === 'dark' || theme === 'light') root.dataset.theme = theme;
  else delete root.dataset.theme;
  root.style.setProperty('--code-size', `${codeSize}px`);
  root.classList.toggle('focus-mode', focus);
  button.textContent = isDark() ? 'Light mode' : 'Dark mode';
  document.getElementById('sound').textContent = sound ? 'Turn sound off' : 'Turn sound on';
}
const isDark = () => getComputedStyle(root).colorScheme === 'dark';

export function toggleTheme() {
  saveSettings({ theme: isDark() ? 'light' : 'dark' });
  applySettings();
  const pick = document.getElementById('theme-pick'); // the same choice on the Settings page
  if (pick) pick.value = settings().theme;
}

button.addEventListener('click', toggleTheme);
matchMedia('(prefers-color-scheme: dark)').addEventListener('change', applySettings);
