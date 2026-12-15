import type { LessonUnit, VocabularyItem } from './supabase';

export const LESSON_SIZE = 5;
export const CHOICES = 4;

export type Question = {
  item: VocabularyItem;
  answer: string; // the gloss shown as the correct choice
  choices: string[]; // shuffled, includes answer
};

/** English glosses, accepting the legacy single-string format. */
export function glossesOf(item: VocabularyItem): string[] {
  const en = item.glosses?.en;
  if (Array.isArray(en)) return en.filter(Boolean);
  return en ? [en] : [];
}

/** Words for a unit: by unit_number, else by the unit's id list, else none. */
export function wordsForUnit(unit: LessonUnit, all: VocabularyItem[]): VocabularyItem[] {
  const byNumber = all.filter((v) => v.unit_number === unit.unit_number);
  if (byNumber.length) return byNumber;
  const ids = new Set(unit.vocabulary_item_ids ?? []);
  return all.filter((v) => ids.has(v.id));
}

export function shuffle<T>(xs: T[], rand: () => number = Math.random): T[] {
  const a = [...xs];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(rand() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

/**
 * Multiple-choice questions: Kurmanji word → pick the English meaning.
 * Distractors come from the whole pool and never include any synonym
 * of the right answer (same rule as the Swift app's MCDistractors).
 */
export function buildQuestions(
  lessonWords: VocabularyItem[],
  pool: VocabularyItem[],
  rand: () => number = Math.random,
): Question[] {
  return lessonWords
    .filter((item) => glossesOf(item).length > 0)
    .map((item) => {
      const synonyms = glossesOf(item);
      const answer = synonyms[0];
      const banned = new Set(synonyms.map((g) => g.toLowerCase()));
      const distractors: string[] = [];
      for (const g of shuffle(pool.flatMap(glossesOf), rand)) {
        const key = g.toLowerCase();
        if (banned.has(key)) continue;
        banned.add(key);
        distractors.push(g);
        if (distractors.length === CHOICES - 1) break;
      }
      return { item, answer, choices: shuffle([answer, ...distractors], rand) };
    });
}
