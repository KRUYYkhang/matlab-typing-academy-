import { settings, saveSettings, resetProgress } from '../progress/store.js';
import { h } from './dom.js';

export function settingsView(applySettings) {
  const now = settings();
  const change = (values) => { saveSettings(values); applySettings(); };
  const row = (id, label, help, control) => h('div', { class: 'setting' }, h('div', {}, h('label', { for: id }, h('strong', {}, label)), help && h('p', {}, help)), control);
  const select = (id, options, value, pick) => {
    const el = h('select', { class: 'field', id, onchange: () => pick(el.value) }, options.map(([v, text]) => h('option', { value: v, selected: String(v) === String(value) }, text)));
    return el;
  };
  const yesNo = [['true', 'Show'], ['false', 'Hide']];

  let armed = false;
  const status = h('p', { role: 'status', class: 'small' });
  const erase = h('button', { class: 'btn', type: 'button', id: 'erase', onclick: () => {
    if (!armed) { armed = true; erase.textContent = 'Press again to erase'; status.textContent = 'This cannot be undone.'; return; }
    resetProgress();
    armed = false;
    erase.textContent = 'Erase progress';
    status.textContent = 'Progress erased.';
  } }, 'Erase progress');

  return {
    title: 'Settings',
    nav: 'settings',
    el: h('div', { class: 'stack' },
      h('h1', { tabindex: '-1' }, 'Settings'),
      h('section', { class: 'card' },
        row('theme-pick', 'Theme', null, select('theme-pick', [['system', 'Same as my computer'], ['dark', 'Dark'], ['light', 'Light']], now.theme, (v) => change({ theme: v }))),
        row('size-pick', 'Code size', 'Phones use a smaller size so lines fit.', select('size-pick', [[17, 'Small'], [20, 'Normal'], [24, 'Large']], now.codeSize, (v) => change({ codeSize: Number(v) }))),
        row('keyboard-pick', 'Keyboard guide', 'US QWERTY, shown under the typing area.', select('keyboard-pick', yesNo, now.keyboard, (v) => change({ keyboard: v === 'true' }))),
        row('hands-pick', 'Hands on the keyboard', 'Shows which finger reaches for the next key.', select('hands-pick', yesNo, now.hands, (v) => change({ hands: v === 'true' }))),
        row('physical-pick', 'Physical keyboard', 'Automatic hides typing on phones and tablets.', select('physical-pick', [['null', 'Automatic'], ['true', 'Attached']], now.physicalKeyboard, (v) => change({ physicalKeyboard: v === 'true' ? true : null }))),
        row('erase', 'Saved progress', 'Finished steps, answers and typing runs in this browser. Your own texts are kept.', h('div', { class: 'row' }, status, erase)))),
  };
}
