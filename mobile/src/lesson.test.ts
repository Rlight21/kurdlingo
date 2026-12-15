/// <reference types="node" />
// Run with: npm test   (Node's built-in test runner, no extra tools)
import assert from 'node:assert/strict';
import { test } from 'node:test';
import { buildQuestions, glossesOf, wordsForUnit } from './lesson.ts';
import type { LessonUnit, VocabularyItem } from './supabase.ts';

const item = (id: string, word: string, en: string[] | string, unit?: number): VocabularyItem => ({
  id, word, pos: 'noun', glosses: { en }, ipa: null, tags: [], unit_number: unit,
});

const pool = [
  item('1', 'Silav', ['Hello', 'Greetings'], 1),
  item('2', 'Spas', ['Thanks'], 1),
  item('3', 'Erê', ['Yes'], 1),
  item('4', 'Na', ['No'], 1),
  item('5', 'Ser', ['Head'], 3),
  item('6', 'Dest', 'Hand', 3), // legacy single-string gloss
];
const unit = (n: number, ids: string[] = []): LessonUnit => ({
  id: `u${n}`, level: 'A1.1', unit_number: n, title_kurmanji: '', title_english: '', vocabulary_item_ids: ids,
});

test('glossesOf accepts arrays and legacy strings', () => {
  assert.deepEqual(glossesOf(pool[0]), ['Hello', 'Greetings']);
  assert.deepEqual(glossesOf(pool[5]), ['Hand']);
});

test('wordsForUnit uses unit_number, then the id list', () => {
  assert.deepEqual(wordsForUnit(unit(3), pool).map((v) => v.id), ['5', '6']);
  const noNumbers = pool.map((v) => ({ ...v, unit_number: null }));
  assert.deepEqual(wordsForUnit(unit(9, ['2', '4']), noNumbers).map((v) => v.id), ['2', '4']);
});

test('questions have 4 unique choices and never offer a synonym as a wrong answer', () => {
  for (let run = 0; run < 50; run++) {
    const [q] = buildQuestions([pool[0]], pool);
    assert.equal(q.answer, 'Hello');
    assert.equal(q.choices.length, 4);
    assert.equal(new Set(q.choices).size, 4);
    assert.ok(q.choices.includes('Hello'));
    assert.ok(!q.choices.includes('Greetings'));
  }
});
