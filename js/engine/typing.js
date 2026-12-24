// The typing engine. It knows nothing about MATLAB, lessons or the screen:
// give it the text to type, tell it which characters arrive, and read the result.

export const IDLE_MS = 10_000; // a pause longer than this is not counted as typing time
export const MAX_AHEAD = 5; // how far the cursor may run past an uncorrected mistake

export class TypingEngine {
  constructor(target, now = () => performance.now()) {
    this.target = [...target];
    this.now = now;
    this.typed = [];
    this.firstTry = []; // per position: was the first attempt right?
    this.indent = new Set(); // positions filled in for the user
    this.errors = 0;
    this.keys = {}; // per expected character: { n, miss, ms, timed, wrote: { typed: count } }
    this.pairs = {}; // per two characters in a row, without spaces: { n, miss }
    this.active = 0;
    this.last = null;
    this.ended = false;
  }

  get pos() { return this.typed.length; }
  get expected() { return this.target[this.pos]; }
  get errorAt() { return this.typed.findIndex((ch, i) => ch !== this.target[i]); }
  get done() { return this.ended || (this.pos === this.target.length && this.errorAt === -1); }

  // Returns 'ok', 'wrong' (cursor moved), 'stay' (cursor did not move), 'blocked' or 'done'.
  type(ch) {
    if (this.done) return 'done';
    const errorAt = this.errorAt;
    const gap = this.#touch();
    if (errorAt !== -1 && (this.expected === undefined || this.pos - errorAt >= MAX_AHEAD)) return 'blocked';

    const ok = ch === this.expected;
    // One slip can shift everything after it, so only keys typed on clean text are judged.
    if (errorAt === -1) this.#judge(ch, ok, gap);

    // A wrong or missing Enter would throw the cursor onto another line, so it never moves.
    if (!ok && (ch === '\n' || this.expected === '\n')) return 'stay';
    this.typed.push(ch);
    // Editors indent new lines by themselves, so the user does not type those spaces here either.
    if (ok && ch === '\n') while (this.expected === ' ') { this.indent.add(this.pos); this.typed.push(' '); }
    if (this.done) return 'done';
    return ok ? 'ok' : 'wrong';
  }

  backspace() {
    if (this.done || !this.pos) return;
    this.#touch();
    this.typed.pop();
  }

  backspaceWord() {
    if (this.done || !this.pos) return;
    this.#touch();
    if (this.typed.at(-1) === '\n') { this.typed.pop(); return; }
    while (this.typed.at(-1) === ' ') this.typed.pop();
    while (this.pos && !/\s/.test(this.typed.at(-1))) this.typed.pop();
  }

  // Goes back to the start of the line, behind the spaces that were filled in.
  restartLine() {
    while (this.pos && this.typed.at(-1) !== '\n' && !this.indent.has(this.pos - 1)) this.typed.pop();
  }

  // The time is over: the text counts as finished where it stands.
  end() {
    this.#touch();
    this.ended = true;
  }

  // Stops the clock at once. The next key starts it again, and the time between is not counted.
  pause() {
    if (this.done || this.last === null) return;
    this.#touch();
    this.last = null;
  }

  stats() {
    const running = this.last === null || this.done ? 0 : Math.min(this.now() - this.last, IDLE_MS);
    const ms = this.active + running;
    const judged = this.firstTry.filter((v) => v !== undefined);
    const correct = this.typed.filter((ch, i) => ch === this.target[i]).length;
    // Under two seconds the number jumps around and means nothing.
    const cpm = ms >= 2000 ? (correct - this.typed.filter((_, i) => this.indent.has(i)).length) / (ms / 60_000) : null;
    return {
      ms,
      correct,
      total: this.target.length,
      errors: this.errors,
      accuracy: judged.length ? judged.filter(Boolean).length / judged.length : null,
      cpm,
      wpm: cpm === null ? null : cpm / 5,
    };
  }

  #touch() {
    const t = this.now();
    const gap = this.last === null ? null : t - this.last;
    if (gap !== null) this.active += Math.min(gap, IDLE_MS);
    this.last = t;
    return gap;
  }

  #judge(ch, ok, gap) {
    if (!ok) this.errors++;
    if (this.firstTry[this.pos] !== undefined) return;
    this.firstTry[this.pos] = ok;
    const key = (this.keys[this.expected] ??= { n: 0, miss: 0, ms: 0, timed: 0, wrote: {} });
    key.n++;
    if (gap !== null && gap < IDLE_MS) { key.ms += gap; key.timed++; }
    if (!ok) { key.miss++; key.wrote[ch] = (key.wrote[ch] ?? 0) + 1; }
    const two = (this.target[this.pos - 1] ?? '') + this.expected;
    if (!/^\S\S$/.test(two)) return;
    const pair = (this.pairs[two] ??= { n: 0, miss: 0 });
    pair.n++;
    if (!ok) pair.miss++;
  }
}
