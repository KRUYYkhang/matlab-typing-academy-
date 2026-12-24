// Plays the typing sounds. Off until the user turns them on.
import { RATE, samples } from '../key-sounds.js';
import { saveSettings, settings } from '../progress/store.js';
import { applySettings } from './theme.js';

const SPEED = { '\n': 0.8, ' ': 0.72, back: 1.12 }; // big keys sound lower
const cache = {};
let audio;
let turn = 0;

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
  if (!sound || !volume) return;
  audio ??= new AudioContext({ latencyHint: 'interactive' }); // browsers allow this only after a key or a click
  if (audio.state !== 'running') audio.resume().catch(() => {});
  const list = buffers(miss ? 'miss' : soundKind);
  const loud = new GainNode(audio, { gain: volume / 100 });
  loud.connect(audio.destination);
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
if (settings().sound) setTimeout(() => { buffers(settings().soundKind); buffers('miss'); }); // ready before the first key
