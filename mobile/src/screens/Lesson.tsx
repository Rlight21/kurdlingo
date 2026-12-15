import { useEffect, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, Pressable, StyleSheet, Text, View } from 'react-native';
import { buildQuestions, LESSON_SIZE, shuffle } from '../lesson';
import { loadCards, recordAnswer } from '../srs';
import type { FsrsCardRow, LessonUnit, VocabularyItem } from '../supabase';
import { colors } from '../theme';
import { PrimaryButton } from '../ui';

export function Lesson(props: {
  userId: string;
  unit: LessonUnit;
  words: VocabularyItem[];
  pool: VocabularyItem[];
  onExit: () => void;
}) {
  const questions = useMemo(
    () => buildQuestions(shuffle(props.words).slice(0, LESSON_SIZE), props.pool),
    [props.words, props.pool],
  );
  const [cards, setCards] = useState<Map<string, FsrsCardRow> | null>(null);
  const [index, setIndex] = useState(0);
  const [picked, setPicked] = useState<string | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [saveError, setSaveError] = useState<string | null>(null);
  const shownAt = useRef(Date.now());

  useEffect(() => {
    loadCards(props.userId, questions.map((q) => q.item.id))
      .then(setCards)
      .catch((e) => {
        setSaveError(e.message);
        setCards(new Map());
      });
  }, [props.userId, questions]);

  useEffect(() => {
    shownAt.current = Date.now();
  }, [index]);

  if (!cards) {
    return (
      <View style={[styles.screen, { justifyContent: 'center' }]}>
        <ActivityIndicator color={colors.primary} />
      </View>
    );
  }

  const done = index >= questions.length;
  if (done) {
    return (
      <View style={[styles.screen, { justifyContent: 'center', gap: 16 }]}>
        <Text style={styles.big}>Lesson complete</Text>
        <Text style={styles.score}>
          {correctCount} / {questions.length} correct
        </Text>
        {saveError && <Text style={styles.saveError}>Progress not saved: {saveError}</Text>}
        <PrimaryButton title="Back to units" onPress={props.onExit} />
      </View>
    );
  }

  const q = questions[index];
  const answered = picked !== null;
  const wasCorrect = picked === q.answer;

  async function choose(choice: string) {
    if (answered) return;
    setPicked(choice);
    const correct = choice === q.answer;
    if (correct) setCorrectCount((c) => c + 1);
    const { row, error } = await recordAnswer(
      props.userId,
      q.item.id,
      cards!.get(q.item.id),
      correct,
      Date.now() - shownAt.current,
    );
    setCards((m) => new Map(m).set(q.item.id, row));
    if (error) setSaveError(error);
  }

  function next() {
    setPicked(null);
    setIndex((i) => i + 1);
  }

  return (
    <View style={styles.screen}>
      <View style={styles.topBar}>
        <Pressable onPress={props.onExit} accessibilityLabel="Quit lesson">
          <Text style={styles.close}>✕</Text>
        </Pressable>
        <View style={styles.progressTrack}>
          <View
            style={[styles.progressFill, { width: `${(index / questions.length) * 100}%` }]}
          />
        </View>
      </View>

      <Text style={styles.prompt}>What does this mean?</Text>
      <Text style={styles.word}>{q.item.word}</Text>
      {q.item.ipa && <Text style={styles.ipa}>{q.item.ipa}</Text>}

      <View style={styles.choices}>
        {q.choices.map((c) => {
          const isAnswer = c === q.answer;
          const isPicked = c === picked;
          const border = !answered
            ? colors.border
            : isAnswer
              ? colors.correct
              : isPicked
                ? colors.wrong
                : colors.border;
          return (
            <Pressable
              key={c}
              onPress={() => choose(c)}
              disabled={answered}
              style={({ pressed }) => [
                styles.choice,
                { borderColor: border, opacity: pressed ? 0.8 : 1 },
              ]}
            >
              <Text style={styles.choiceText}>{c}</Text>
            </Pressable>
          );
        })}
      </View>

      {answered && (
        <View style={styles.feedback}>
          <Text style={[styles.feedbackText, { color: wasCorrect ? colors.correct : colors.wrong }]}>
            {wasCorrect ? 'Correct!' : `Answer: ${q.answer}`}
          </Text>
          <PrimaryButton
            title={index + 1 === questions.length ? 'Finish' : 'Continue'}
            color={wasCorrect ? colors.correct : colors.primary}
            onPress={next}
          />
        </View>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: colors.background,
    padding: 20,
    paddingTop: 56,
    width: '100%',
    maxWidth: 560,
    alignSelf: 'center',
  },
  topBar: { flexDirection: 'row', alignItems: 'center', gap: 14, marginBottom: 36 },
  close: { fontSize: 22, color: colors.muted },
  progressTrack: { flex: 1, height: 14, borderRadius: 7, backgroundColor: colors.border },
  progressFill: { height: 14, borderRadius: 7, backgroundColor: colors.correct },
  prompt: { fontSize: 17, color: colors.muted, fontWeight: '600' },
  word: { fontSize: 42, fontWeight: '800', color: colors.text, marginTop: 10 },
  ipa: { fontSize: 18, color: colors.muted, marginTop: 4 },
  choices: { gap: 12, marginTop: 32 },
  choice: {
    backgroundColor: colors.card,
    borderWidth: 2,
    borderRadius: 14,
    paddingVertical: 16,
    paddingHorizontal: 18,
  },
  choiceText: { fontSize: 18, color: colors.text },
  feedback: { marginTop: 'auto', gap: 12, paddingBottom: 20 },
  feedbackText: { fontSize: 20, fontWeight: '800' },
  big: { fontSize: 32, fontWeight: '800', color: colors.text, textAlign: 'center' },
  score: { fontSize: 20, color: colors.muted, textAlign: 'center' },
  saveError: { color: colors.wrong, textAlign: 'center' },
});
