// Plays the typing sounds. Off until the user turns them on.
import { RATE, samples } from '../key-sounds.js';
import { saveSettings, settings } from '../progress/store.js';
import { applySettings } from './theme.js';

const SPEED = { '\n': 0.8, ' ': 0.72, back: 1.12 }; // big keys sound lower
const cache = {};
let audio;
let loud;
let turn = 0;

// Opening the sound card can take 100 ms, so it stays open while the page is visible. The constant signal is far too
// quiet to hear. Without it, the browser may close the sound card after a silent pause and the next key sounds late.
function open() {
  if (!audio) {
    audio = new AudioContext({ latencyHint: 'interactive' });
    loud = new GainNode(audio);
    loud.connect(audio.destination);
    const quiet = new ConstantSourceNode(audio, { offset: 1e-5 });
    quiet.connect(audio.destination);
    quiet.start();
  }
  if (audio.state !== 'running') audio.resume().catch(() => {}); // browsers allow this only after a key or a click
}

function buffers(kind) {
  return (cache[kind] ??= (kind === 'miss' ? [1] : [1, 2, 3, 4]).map((seed) => {
    const data = samples(kind, seed);
    const buffer = new AudioBuffer({ length: data.length, sampleRate: RATE });
    buffer.copyToChannel(data, 0);
    return buffer;
  }));
}

// key: the character, or 'back'. miss: play the sound for a mistake.
export function playKey(key, miss = false) {
  const { sound, soundKind, volume } = settings();
  if (!sound) { audio?.suspend(); return; }
  open();
  const list = buffers(miss ? 'miss' : soundKind);
  loud.gain.value = volume / 100;
  const source = new AudioBufferSourceNode(audio, { buffer: list[turn++ % list.length], playbackRate: miss ? 1 : SPEED[key] ?? 1 });
  source.connect(loud);
  source.start();
}

export function toggleSound() {
  saveSettings({ sound: !settings().sound });
  applySettings();
  playKey('a');
  const pick = document.getElementById('sound-pick'); // the same choice on the Settings page
  if (pick) pick.value = settings().sound ? settings().soundKind : 'off';
}

document.getElementById('sound').addEventListener('click', toggleSound);
// Ready before the first key.
const prepare = () => { if (settings().sound) { buffers(settings().soundKind); buffers('miss'); open(); } };
setTimeout(prepare);
addEventListener('pointerdown', prepare);
document.addEventListener('visibilitychange', () => { if (document.hidden) audio?.suspend(); else prepare(); });
