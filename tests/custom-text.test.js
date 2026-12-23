import { test } from 'node:test';
import assert from 'node:assert/strict';
import { cleanText, decodeFile, unusualChars } from '../js/custom-text.js';

test('signs from Word and web pages become typeable', () => {
  assert.equal(cleanText('\uFEFF\u201CIt\u2019s\u201D \u2013 ok\u2026\u00A0x \r\n\r\n\r\n\r\n\ty\r\n'), '"It\'s" - ok... x\n\n    y');
});

test('accents survive and are reported once', () => {
  assert.equal(cleanText('e\u0301t\u00E9'), 'été');
  assert.deepEqual(unusualChars('été σ\nok'), ['é', 'σ']);
});

test('files: UTF-8, old Windows text, and files that are not text', () => {
  assert.equal(decodeFile(new TextEncoder().encode('été')), 'été');
  assert.equal(decodeFile(new Uint8Array([0xe9, 0x74, 0xe9])), 'été');
  assert.equal(decodeFile(new Uint8Array([80, 75, 3, 4, 0, 0])), null);
  assert.equal(decodeFile(new TextEncoder().encode('%PDF-1.7')), null);
});
