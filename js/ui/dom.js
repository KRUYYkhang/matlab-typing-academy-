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

export function progressBar(label, done, total) {
  const fill = h('b');
  fill.style.width = `${(100 * done) / total}%`;
  return h('div', { class: 'bar' }, h('span', { class: 'small muted' }, label), h('i', { 'aria-hidden': 'true' }, fill));
}

// Splits MATLAB code into { text, kind }. Strings are matched first, so a % inside one is not a comment.
export function tokens(line) {
  const found = [];
  let end = 0;
  for (const m of line.matchAll(/('[^']*')|(%.*)|(\b\d+(?:\.\d+)?(?:e[+-]?\d+)?\b)/gi)) {
    if (m.index > end) found.push({ text: line.slice(end, m.index), kind: '' });
    found.push({ text: m[0], kind: m[1] ? 'tok-string' : m[2] ? 'tok-comment' : 'tok-number' });
    end = m.index + m[0].length;
  }
  if (end < line.length) found.push({ text: line.slice(end), kind: '' });
  return found;
}

const paint = (line) => tokens(line).map((t) => (t.kind ? h('span', { class: t.kind }, t.text) : t.text));

// tabindex lets keyboard users scroll long lines sideways.
export const listing = (lines) =>
  h('div', { class: 'listing', tabindex: '0', role: 'group', 'aria-label': 'MATLAB code' },
    lines.map((line, i) => h('div', { class: 'ln', 'data-n': i + 1 }, Array.isArray(line) ? line : paint(line))));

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

export const verifiedTag = (verified) => verified
  ? h('span', { class: 'tag verified' }, `Verified in MATLAB ${verified.release}, ${verified.date}`)
  : h('span', { class: 'tag' }, 'Not yet run in MATLAB');
