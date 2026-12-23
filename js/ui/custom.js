// "My texts": paste or import a text, save it, and type it.
import { MAX_CHARS, cleanText, decodeFile, unusualChars } from '../custom-text.js';
import { texts, saveText, deleteText, recordRun } from '../progress/store.js';
import { typingExercise } from './exercise.js';
import { h, keySign } from './dom.js';

export function customView(id, reload) {
  const item = texts().find((t) => t.id === id);
  return item ? typeView(item, reload) : listView();
}

function typeView(item, reload) {
  const { body, side, start, cleanup } = typingExercise({
    code: item.text, fileName: item.name, copyLabel: 'Copy text', wrap: true,
    plain: !item.name.endsWith('.m'), // colours are for MATLAB files only
    onDone: (stats, keys) => recordRun('custom', stats, keys),
    next: () => h('a', { class: 'btn primary', href: '#/custom', 'data-next': true }, 'Back to my texts', keySign('Enter')),
    reload,
  });
  return {
    title: item.name, nav: 'custom', start, cleanup,
    el: h('div', { class: 'stack' },
      h('h1', { tabindex: '-1', class: 'fades' }, item.name),
      side ? h('div', { class: 'split' }, h('div', { class: 'stack' }, body), h('aside', { class: 'stack' }, side)) : h('div', { class: 'stack' }, body)),
  };
}

function listView() {
  let editing = null;
  const name = h('input', { class: 'field plain', id: 'text-name', type: 'text', maxlength: '80', autocomplete: 'off' });
  const box = h('textarea', { class: 'field text-box', id: 'text-box', rows: '10', spellcheck: 'false', 'aria-describedby': 'text-info' });
  const info = h('p', { class: 'small muted', id: 'text-info' });
  const status = h('p', { role: 'status', class: 'feedback' });
  const title = h('h2', {});
  const cancel = h('button', { class: 'btn', type: 'button', onclick: () => edit(null) }, 'Cancel');
  const list = h('div', { class: 'stack tight' });
  const problem = (text) => status.replaceChildren(h('strong', { class: 'bad' }, text));

  function count() {
    const text = cleanText(box.value);
    const odd = unusualChars(text);
    info.textContent = `${text.length} of ${MAX_CHARS} characters.`
      + (odd.length ? ` Not on a US keyboard: ${odd.slice(0, 12).join(' ')}${odd.length > 12 ? ' and more' : ''}. You need a layout that can type them.` : '');
  }

  function edit(item) {
    editing = item?.id ?? null;
    name.value = item?.name ?? '';
    box.value = item?.text ?? '';
    title.textContent = item ? 'Edit text' : 'Add a text';
    cancel.hidden = !item;
    status.replaceChildren();
    count();
  }

  function save() {
    const text = cleanText(box.value);
    if (!text) { problem('Paste, write or import a text first.'); box.focus(); return; }
    if (text.length > MAX_CHARS) { problem(`This text is too long by ${text.length - MAX_CHARS} characters. Shorten it, or save it in parts.`); box.focus(); return; }
    const id = saveText({ id: editing, name: name.value.trim() || text.split('\n')[0].slice(0, 40), text });
    location.hash = `#/custom/${id}`;
  }

  async function importFile() {
    const file = picker.files[0];
    picker.value = ''; // so the same file can be chosen again
    if (!file) return;
    if (file.size > 1_000_000) { problem('This file is too big. Choose a plain text file under 1 MB.'); return; }
    const text = decodeFile(new Uint8Array(await file.arrayBuffer()));
    if (text === null) { problem('This is not a plain text file. For Word or PDF, copy the text and paste it here.'); return; }
    box.value = cleanText(text);
    if (!name.value.trim()) name.value = file.name.replace(/\.txt$/i, '');
    status.replaceChildren('Imported. Check the text, then save it.');
    count();
    box.focus();
  }
  const picker = h('input', { type: 'file', id: 'text-file', class: 'file', onchange: importFile });

  function drawList() {
    const items = texts();
    list.replaceChildren(...(items.length ? items.map((item) => {
      const remove = h('button', { class: 'btn slim', type: 'button', onclick: () => {
        if (!remove.dataset.armed) { remove.dataset.armed = 'yes'; remove.textContent = 'Press again to delete'; return; }
        deleteText(item.id);
        if (editing === item.id) edit(null);
        drawList();
      } }, 'Delete');
      return h('section', { class: 'card stack tight', 'aria-label': item.name },
        h('h3', { class: 'break' }, item.name), h('p', { class: 'small muted' }, `${item.text.length} characters`),
        h('div', { class: 'row' }, h('a', { class: 'btn slim', href: `#/custom/${item.id}` }, 'Type'),
          h('button', { class: 'btn slim', type: 'button', onclick: () => { edit(item); box.focus(); } }, 'Edit'), remove));
    }) : [h('p', { class: 'muted' }, 'Nothing saved yet. Your texts stay in this browser and are not uploaded.')]));
  }

  box.addEventListener('input', count);
  edit(null);
  drawList();
  return {
    title: 'My texts', nav: 'custom', start: () => name.focus({ preventScroll: true }),
    el: h('div', { class: 'stack' },
      h('h1', { tabindex: '-1' }, 'My texts'),
      h('p', { class: 'muted' }, 'Practise with your own code, notes or any topic.'),
      h('div', { class: 'split' },
        h('form', { class: 'card stack tight', onsubmit: (e) => { e.preventDefault(); save(); }, onkeydown: (e) => {
          if (e.key === 'Enter' && e.ctrlKey) { e.preventDefault(); save(); }
        } },
          title,
          h('label', { for: 'text-name' }, 'Name or topic'), name,
          h('label', { for: 'text-box' }, 'Text to type'), box, info,
          h('div', { class: 'row' }, h('label', { for: 'text-file' }, 'Or import a text file (.txt, .m, .py, .md)'), picker),
          status,
          h('div', { class: 'row' }, h('button', { class: 'btn primary', type: 'submit' }, 'Save and type', keySign('Ctrl+Enter')), cancel)),
        h('section', { class: 'stack tight' }, h('h2', {}, 'Saved texts'), list))),
  };
}
