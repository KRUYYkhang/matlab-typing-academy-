import { makeBackup, readBackup } from '../progress/backup.js';
import { dayKey, everything, replaceEverything, resetProgress, saveSettings, settings } from '../progress/store.js';
import { playKey } from './sound.js';
import { applySettings } from './theme.js';
import { h } from './dom.js';

const plural = (n, word) => `${n} ${word}${n === 1 ? '' : 's'}`;

export function settingsView(reload) {
  const now = settings();
  const change = (values) => { saveSettings(values); applySettings(); };
  const row = (id, label, help, control) => h('div', { class: 'setting' }, h('div', {}, h('label', { for: id }, h('strong', {}, label)), help && h('p', {}, help)), control);
  const select = (id, options, value, choose) => {
    const el = h('select', { id, onchange: () => choose(el.value) }, options.map(([v, text]) => h('option', { value: v, selected: String(v) === String(value) }, text)));
    return el;
  };
  const yesNo = (id, name) => select(id, [['true', 'Show'], ['false', 'Hide']], now[name], (v) => change({ [name]: v === 'true' }));

  const volume = h('input', { type: 'range', id: 'volume', min: 5, max: 100, step: 5, value: now.volume, onchange: () => { change({ volume: Number(volume.value) }); playKey('a'); } });

  // Backup
  const status = h('p', { role: 'status' });
  const framed = self !== top; // a preview inside another page may not start downloads
  const download = h('button', { class: 'btn', type: 'button', id: 'export', disabled: framed, onclick: () => {
    const url = URL.createObjectURL(new Blob([makeBackup(everything())], { type: 'application/json' }));
    h('a', { href: url, download: `matlab-typing-backup-${dayKey(new Date())}.json` }).click();
    setTimeout(() => URL.revokeObjectURL(url), 10_000);
    status.textContent = 'The backup is in your downloads folder.';
  } }, 'Download backup');
  const file = h('input', { type: 'file', id: 'import', class: 'file', accept: '.json,application/json', onchange: async () => {
    const chosen = file.files[0];
    file.value = '';
    if (!chosen) return;
    if (chosen.size > 5_000_000) { status.textContent = 'This file is too big for a backup.'; return; }
    const { error, saved, data } = readBackup(await chosen.text());
    if (error) { status.textContent = error; return; }
    const here = everything();
    const when = new Date(saved);
    status.replaceChildren(
      `This backup${Number.isNaN(when.getTime()) ? '' : ` from ${when.toLocaleDateString('en', { day: 'numeric', month: 'long', year: 'numeric' })}`} has ${plural(data.progress.runs.length, 'result')} and ${plural(data.texts.length, 'own text')}. `
      + `It replaces the ${plural(here.progress.runs.length, 'result')} and ${plural(here.texts.length, 'own text')} in this browser.`,
      h('span', { class: 'row' },
        h('button', { class: 'btn primary', type: 'button', id: 'replace', onclick: () => { replaceEverything(data); applySettings(); reload(); } }, 'Replace my data'),
        h('button', { class: 'btn', type: 'button', onclick: () => { status.textContent = 'Nothing was changed.'; } }, 'Cancel')));
    status.querySelector('button').focus();
  } });

  let armed = false;
  const erase = h('button', { class: 'btn', type: 'button', id: 'erase', onclick: () => {
    if (!armed) { armed = true; erase.textContent = 'Press again to erase'; return; }
    resetProgress();
    armed = false;
    erase.textContent = 'Progress erased';
  } }, 'Erase progress');

  return {
    title: 'Settings', nav: 'settings',
    el: h('div', { class: 'stack page' },
      h('h1', { tabindex: '-1' }, 'Settings'),
      h('section', {},
        row('theme-pick', 'Colours', 'Also with the button at the top, or Esc and then T while typing.', select('theme-pick', [['system', 'Same as my computer'], ['dark', 'Dark'], ['light', 'Light']], now.theme, (v) => change({ theme: v }))),
        row('sound-pick', 'Typing sound', 'Also with the button at the top, or Esc and then S while typing. A mistake has its own low sound.',
          select('sound-pick', [['off', 'Off'], ['deep', 'Mechanical, deep'], ['clicky', 'Mechanical, clicky'], ['soft', 'Soft']], now.sound ? now.soundKind : 'off', (v) => { change(v === 'off' ? { sound: false } : { sound: true, soundKind: v }); playKey('a'); })),
        row('volume', 'Volume', null, volume),
        row('size-pick', 'Code size', null, select('size-pick', [[18, 'Small'], [22, 'Normal'], [26, 'Large']], now.codeSize, (v) => change({ codeSize: Number(v) }))),
        row('guide-pick', 'Keyboard and finger guide', 'US QWERTY, under the code. Esc and then K while typing.', yesNo('guide-pick', 'guide')),
        row('hands-pick', 'Hands on the keyboard guide', 'Shows which finger reaches for the next key.', yesNo('hands-pick', 'hands')),
        row('physical-pick', 'Typing on phones and tablets', 'Turn it on if a real keyboard is attached.', select('physical-pick', [['null', 'Off'], ['true', 'On']], now.physicalKeyboard, (v) => change({ physicalKeyboard: v === 'true' ? true : null })))),
      h('section', {},
        h('h2', {}, 'Your data'),
        row('export', 'Save a copy', framed ? 'Downloads do not work inside this preview. Open the site itself to save a copy.' : 'One file with your results, your own texts and these settings.', download),
        row('import', 'Bring a copy back', 'You see what is in the file before anything changes.', file),
        status,
        row('erase', 'Erase progress', 'Removes all results from this browser. Your own texts stay.', erase))),
  };
}
