// Makes the typing sounds from mathematics. There are no audio files, so there is nothing to license.
export const RATE = 48_000;

// A key press is one or two short hits. Each hit is filtered noise plus a few tones that die away.
// at: start in ms. noise: [level, brightness 0 to 1, decay ms]. tones: [Hz, level, decay ms]. level: makes all kinds equally loud.
const HITS = {
  clicky: { level: 0.4, hits: [
    { at: 0, noise: [0.7, 0.95, 1.2], tones: [[4300, 0.35, 2.5], [3100, 0.25, 3]] },
    { at: 11, noise: [0.5, 0.45, 4], tones: [[1450, 0.3, 7], [640, 0.35, 12]] },
  ] },
  deep: { level: 0.7, hits: [{ at: 0, noise: [0.6, 0.18, 6], tones: [[240, 0.6, 24], [430, 0.45, 16], [860, 0.2, 7]] }] },
  soft: { level: 0.5, hits: [{ at: 0, noise: [0.7, 0.08, 9], tones: [[240, 0.3, 14]] }] },
  miss: { level: 0.6, hits: [{ at: 0, noise: [0.12, 0.1, 5], tones: [[220, 0.8, 42], [330, 0.4, 32], [660, 0.12, 20]] }] },
};
export const KINDS = Object.keys(HITS);

// Samples between -1 and 1. The seed changes the noise a little, so that repeated keys do not sound like a machine.
export function samples(kind, seed = 1) {
  const { level, hits } = HITS[kind];
  const out = new Float32Array(RATE * 0.16);
  let random = seed * 7919;
  const noise = () => (random = (random * 16807) % 2147483647) / 1073741823.5 - 1;
  for (const { at, noise: [loud, bright, fade], tones } of hits) {
    const from = Math.round((at / 1000) * RATE);
    let smooth = 0;
    for (let i = from; i < out.length; i++) {
      const ms = ((i - from) / RATE) * 1000;
      smooth += bright * (noise() - smooth);
      let v = (loud * smooth * Math.exp(-ms / fade)) / Math.sqrt(bright / (2 - bright));
      for (const [hz, l, d] of tones) v += l * Math.sin((2 * Math.PI * hz * ms) / 1000) * Math.exp(-ms / d);
      out[i] += v * Math.min(1, ms / 0.4); // a very short rise, so the start does not crack
    }
  }
  const peak = out.reduce((m, v) => Math.max(m, Math.abs(v)), 0);
  return out.map((v, i) => (v / peak) * level * Math.min(1, (out.length - i) / 480));
}
