import { createEmptyCard, fsrs, Rating, State, type Card, type Grade } from 'ts-fsrs';

export { Rating, type Grade };
import { supabase, type FsrsCardRow } from './supabase';

const scheduler = fsrs({ enable_fuzz: true });

const STATE_TO_DB: Record<State, FsrsCardRow['state']> = {
  [State.New]: 'new',
  [State.Learning]: 'learning',
  [State.Review]: 'review',
  [State.Relearning]: 'relearning',
};
const DB_TO_STATE: Record<FsrsCardRow['state'], State> = {
  new: State.New,
  learning: State.Learning,
  review: State.Review,
  relearning: State.Relearning,
};

/** Rebuild a ts-fsrs card from a stored row (fields the table lacks start at 0). */
export function cardFromRow(row: FsrsCardRow | undefined, now: Date): Card {
  if (!row || row.state === 'new') return createEmptyCard(now);
  return {
    ...createEmptyCard(now),
    due: new Date(row.due_date),
    stability: row.stability,
    difficulty: row.difficulty,
    reps: row.review_count,
    state: DB_TO_STATE[row.state],
    last_review: row.last_review ? new Date(row.last_review) : undefined,
  };
}

export function rowFromCard(card: Card, userId: string, vocabularyItemId: string): FsrsCardRow {
  return {
    user_id: userId,
    vocabulary_item_id: vocabularyItemId,
    stability: card.stability,
    difficulty: card.difficulty,
    due_date: card.due.toISOString(),
    last_review: card.last_review ? card.last_review.toISOString() : null,
    review_count: card.reps,
    state: STATE_TO_DB[card.state],
  };
}

/** The learner rates themselves after answering (Dîsa/Zor/Baş/Hêsan), like the Swift app. */
export function schedule(card: Card, grade: Grade, now: Date): Card {
  return scheduler.next(card, now, grade).card;
}

export async function loadCards(userId: string, itemIds: string[]) {
  const { data, error } = await supabase
    .from('fsrs_cards')
    .select('*')
    .eq('user_id', userId)
    .in('vocabulary_item_id', itemIds);
  if (error) throw error;
  return new Map((data as FsrsCardRow[]).map((r) => [r.vocabulary_item_id, r]));
}

/** Schedule one answer and save it. Saving errors are returned, not thrown. */
export async function recordAnswer(
  userId: string,
  itemId: string,
  existing: FsrsCardRow | undefined,
  correct: boolean,
  grade: Grade,
  responseMs: number,
): Promise<{ row: FsrsCardRow; error?: string }> {
  const now = new Date();
  const next = schedule(cardFromRow(existing, now), grade, now);
  const row = rowFromCard(next, userId, itemId);
  const [card, result] = await Promise.all([
    supabase.from('fsrs_cards').upsert(row, { onConflict: 'user_id,vocabulary_item_id' }),
    supabase.from('exercise_results').insert({
      user_id: userId,
      vocabulary_item_id: itemId,
      exercise_type: 'multiple_choice',
      was_correct: correct,
      response_time_ms: Math.round(responseMs),
      rating: grade,
    }),
  ]);
  const error = card.error?.message ?? result.error?.message;
  return { row, error };
}
