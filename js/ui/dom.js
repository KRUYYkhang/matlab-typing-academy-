import { tokens } from '../matlab-tokens.js';

// h('p', { class: 'muted' }, 'text', child) builds an element. Text is always added as text, never as HTML.
export function h(tag, props = {}, ...children) {
  const el = document.createElement(tag);
  for (const [key, value] of Object.entries(props)) {
    if (value === undefined || value === null || value === false) continue;
    if (key.startsWith('on')) el.addEventListener(key.slice(2), value);
    else el.setAttribute(key, value === true ? '' : value);
  }
  el.append(...children.flat().filter((c) => c !== null && c !== undefined && c !== false));
  return el;
}

// Code to read on phones, where nobody types. tabindex lets keyboard users scroll it.
export const listing = (lines) =>
  h('div', { class: 'code reading', tabindex: '0', role: 'group', 'aria-label': 'MATLAB code' },
    lines.map((line, i) => h('div', { class: 'ln', 'data-n': i + 1 }, tokens(line).map((t) => (t.kind ? h('span', { class: t.kind }, t.text) : t.text)))));

export function copyButton(text, label = 'Copy code') {
  const button = h('button', { class: 'btn slim', type: 'button', onclick: async () => {
    try {
      await navigator.clipboard.writeText(text);
      button.textContent = 'Copied';
    } catch {
      button.textContent = 'Copy failed';
    }
    setTimeout(() => { button.textContent = label; }, 1800);
  } }, label);
  return button;
}

// The small key sign on buttons that also work with a key. Hidden on touch screens.
export const keySign = (key) => h('span', { class: 'key-sign', 'aria-hidden': 'true' }, key);
export const signFor = (ch) => ({ ' ': 'Space', '\n': 'Enter' })[ch] ?? ch;
export const percent = (x) => (x === null ? '–' : `${Math.floor(x * 100)}%`); // floor: 100% must mean perfect
export const clock = (ms) => `${Math.floor(ms / 60000)}:${String(Math.floor(ms / 1000) % 60).padStart(2, '0')}`;
