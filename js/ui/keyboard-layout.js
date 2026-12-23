// US QWERTY. Each key: [label, shifted label, width, finger].
// Fingers: l/r = left/right hand, then p(inky), r(ing), m(iddle), i(ndex), t(humb).
const FINGER_NAMES = { p: 'little finger', r: 'ring finger', m: 'middle finger', i: 'index finger', t: 'thumb' };

const letters = (text, fingers) => [...text].map((c, i) => [c, c.toUpperCase(), 1, fingers.split(' ')[i]]);

export const ROWS = [
  [['`', '~', 1, 'lp'], ['1', '!', 1, 'lp'], ['2', '@', 1, 'lr'], ['3', '#', 1, 'lm'], ['4', '$', 1, 'li'], ['5', '%', 1, 'li'],
    ['6', '^', 1, 'ri'], ['7', '&', 1, 'ri'], ['8', '*', 1, 'rm'], ['9', '(', 1, 'rr'], ['0', ')', 1, 'rp'], ['-', '_', 1, 'rp'], ['=', '+', 1, 'rp'], ['Backspace', '', 2, 'rp']],
  [['Tab', '', 1.5, 'lp'], ...letters('qwertyuiop', 'lp lr lm li li ri ri rm rr rp'), ['[', '{', 1, 'rp'], [']', '}', 1, 'rp'], ['\\', '|', 1.5, 'rp']],
  [['Caps', '', 1.75, 'lp'], ...letters('asdfghjkl', 'lp lr lm li li ri ri rm rr'), [';', ':', 1, 'rp'], ["'", '"', 1, 'rp'], ['Enter', '', 2.25, 'rp']],
  [['Shift', '', 2.25, 'lp'], ...letters('zxcvbnm', 'lp lr lm li li ri ri'), [',', '<', 1, 'rm'], ['.', '>', 1, 'rr'], ['/', '?', 1, 'rp'], ['Shift', '', 2.75, 'rp']],
  [['Ctrl', '', 1.5, 'lp'], ['Win', '', 1.25, 'lt'], ['Alt', '', 1.25, 'lt'], ['Space', '', 6.5, 'rt'], ['AltGr', '', 1.5, 'rt'], ['\\ ', '', 1.25, 'rp'], ['Ctrl', '', 1.75, 'rp']],
];

// Every key with its place, measured in key widths from the top left.
export const KEYS = ROWS.flatMap((row, y) => {
  let x = 0;
  return row.map(([label, shifted, w, finger]) => {
    const key = { id: label === 'Shift' ? finger[0] + 'Shift' : `${label}@${y}`, label, shifted, w, finger, x, y };
    x += w;
    return key;
  });
});

const NAMED = { ' ': 'Space', '\n': 'Enter' };
export const BACKSPACE = 'Backspace';

const fingerName = (f) => `${f[0] === 'l' ? 'left' : 'right'} ${FINGER_NAMES[f[1]]}`;

// Which key, which finger, and which Shift if one is needed. Null if the layout has no such character.
export function strokeFor(ch) {
  const label = NAMED[ch] ?? ch;
  let key = KEYS.find((k) => k.label === label);
  let shift = null;
  if (!key) {
    key = KEYS.find((k) => k.shifted === ch);
    if (!key) return null;
    shift = KEYS.find((k) => k.id === (key.finger[0] === 'l' ? 'rShift' : 'lShift')); // the other hand holds Shift
  }
  const name = key.label.length === 1 ? key.label.toUpperCase() : key.label;
  return { key, shift, combo: shift ? ['Shift', name] : [name], finger: fingerName(key.finger) };
}
