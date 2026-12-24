// The on-screen keyboard. It draws keys and two see-through hands; the finger in use reaches for its key.
import { h } from './dom.js';
import { KEYS, strokeFor } from './keyboard-layout.js';

const U = 40; // one key width in drawing units
const HOME = { lp: 'a', lr: 's', lm: 'd', li: 'f', ri: 'j', rm: 'k', rr: 'l', rp: ';' };
// Where each finger leaves the hand (x, y) and how thick it is.
const KNUCKLE = {
  lp: [104, 218, 23], lr: [132, 204, 26], lm: [161, 200, 27], li: [190, 206, 27], lt: [196, 244, 29],
  ri: [328, 206, 27], rm: [357, 200, 27], rr: [386, 204, 26], rp: [414, 218, 23], rt: [322, 244, 29],
};
const PALM = {
  l: 'M93 220Q132 192 203 206Q214 234 200 262Q190 284 186 300H112Q98 262 93 220Z',
  r: 'M425 220Q386 192 315 206Q304 234 318 262Q328 284 332 300H406Q420 262 425 220Z',
};

function s(tag, props, ...children) {
  const el = document.createElementNS('http://www.w3.org/2000/svg', tag);
  for (const [k, v] of Object.entries(props)) el.setAttribute(k, v);
  el.append(...children);
  return el;
}

const centre = (key) => [(key.x + key.w / 2) * U, (key.y + 0.56) * U];

function restingTip(finger) {
  if (finger === 'lt') return [226, 4.45 * U];
  if (finger === 'rt') return [292, 4.45 * U];
  return centre(KEYS.find((k) => k.label === HOME[finger]));
}

export function createKeyboard({ hands = true } = {}) {
  const caps = {};
  const keyLayer = s('g', {});
  const labelLayer = s('g', {}); // drawn above the hands, so labels stay readable
  for (const key of KEYS) {
    const [cx] = centre(key);
    const top = key.y * U;
    const label = key.label.length === 1 ? key.label.toUpperCase() : key.label.trim();
    const twoSigns = key.shifted && key.shifted !== label;
    const signs = s('g', { class: 'signs' });
    const cap = s('g', { class: `cap f-${key.finger[1]}` },
      s('rect', { x: key.x * U + 2, y: top + 2, width: key.w * U - 4, height: U - 4, rx: 6 }),
      s('path', { class: 'zone', d: `M${key.x * U + 9} ${top + U - 5}H${(key.x + key.w) * U - 9}` }));
    if (twoSigns) {
      signs.append(
        s('text', { x: cx - 7, y: top + 27 }, document.createTextNode(label)),
        s('text', { x: cx + 9, y: top + 18, class: 'second' }, document.createTextNode(key.shifted)));
    } else {
      signs.append(s('text', { x: cx, y: top + 25, class: label.length > 1 ? 'word' : '' }, document.createTextNode(label)));
    }
    if (key.label === 'f' || key.label === 'j') signs.append(s('path', { class: 'bump', d: `M${cx - 5} ${top + 30}h10` }));
    caps[key.id] = [cap, signs];
    keyLayer.append(cap);
    labelLayer.append(signs);
  }

  const fingers = {};
  const hand = (side) => {
    const ghost = s('g', { class: 'ghost' }, s('path', { d: PALM[side] }));
    for (const f of Object.keys(KNUCKLE).filter((name) => name[0] === side)) {
      const [x, y, width] = KNUCKLE[f];
      fingers[f] = s('line', { x1: x, y1: y, 'stroke-width': width });
      ghost.append(fingers[f]);
    }
    return ghost;
  };
  const active = s('g', { class: 'active' });
  const handLayer = s('g', {}, hand('l'), hand('r'), active);

  const svg = s('svg', { viewBox: `0 0 ${15 * U} 292`, 'aria-hidden': 'true', class: 'keyboard' }, keyLayer, handLayer, labelLayer);

  function reach(finger, key) {
    const [tx, ty] = key ? centre(key) : restingTip(finger);
    fingers[finger].setAttribute('x2', tx);
    fingers[finger].setAttribute('y2', ty);
    fingers[finger].style.visibility = key ? 'hidden' : 'visible'; // the coloured copy replaces it
    if (!key) return;
    const [x1, y1, width] = KNUCKLE[finger];
    active.append(
      s('line', { x1, y1, x2: tx, y2: ty, 'stroke-width': width }),
      s('circle', { cx: tx, cy: ty, r: 15 }));
  }

  // `ch` is the next character to type, or 'Backspace'.
  function show(ch) {
    const stroke = ch === undefined ? null : strokeFor(ch);
    for (const parts of Object.values(caps)) for (const el of parts) el.classList.remove('next');
    active.replaceChildren();
    for (const f of Object.keys(KNUCKLE)) reach(f, null);
    for (const key of stroke ? [stroke.key, stroke.shift] : []) {
      if (!key) continue;
      for (const el of caps[key.id]) el.classList.add('next');
      reach(key.finger, key);
    }
  }

  const setHands = (on) => { handLayer.style.display = on ? '' : 'none'; };
  setHands(hands);
  show();
  // Heat map: { character: share of presses that were wrong, 0 to 1 }. The two signs of a key count together.
  function heat(shares) {
    const most = Math.max(...Object.values(shares), 0.01);
    for (const key of KEYS) {
      const signs = key.label === 'Space' ? [' '] : key.label === 'Enter' ? ['\n'] : [key.label, key.shifted];
      const share = Math.max(0, ...signs.map((ch) => shares[ch] ?? 0));
      caps[key.id][0].style.setProperty('--heat', `${Math.round((100 * share) / most)}%`);
    }
    svg.classList.add('heat');
    svg.setAttribute('viewBox', `0 0 ${15 * U} ${5 * U}`); // no hands, so no space below the keys
  }

  return { el: h('div', { class: 'keyboard-box' }, svg), show, setHands, heat };
}
