import { LinearGradient } from 'expo-linear-gradient';
import { useEffect, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { buildQuestions, LESSON_SIZE, shuffle } from '../lesson';
import { loadCards, Rating, recordAnswer, type Grade } from '../srs';
import type { FsrsCardRow, LessonUnit, VocabularyItem } from '../supabase';
import { colors, gradient, shadow } from '../theme';
import { LessonComplete } from './LessonComplete';

// Kurmanji labels from the SwiftUI MCExerciseView.
const RATINGS: { grade: Grade; label: string; color: string }[] = [
  { grade: Rating.Again, label: 'Dîsa', color: colors.red },
  { grade: Rating.Hard, label: 'Zor', color: colors.orange },
  { grade: Rating.Good, label: 'Baş', color: colors.green },
  { grade: Rating.Easy, label: 'Hêsan', color: colors.blue },
];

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
  const [saving, setSaving] = useState(false);
  const [saveError, setSaveError] = useState<string | null>(null);
  const shownAt = useRef(Date.now());
  const answerMs = useRef(0);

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
      <View style={[styles.screen, styles.center]}>
        <ActivityIndicator color={colors.primary} />
      </View>
    );
  }

  if (index >= questions.length) {
    return (
      <LessonComplete
        correct={correctCount}
        total={questions.length}
        saveError={saveError}
        onDone={props.onExit}
      />
    );
  }

  const q = questions[index];
  const answered = picked !== null;

  function pick(choice: string) {
    if (answered) return;
    answerMs.current = Date.now() - shownAt.current;
    setPicked(choice);
    if (choice === q.answer) setCorrectCount((c) => c + 1);
  }

  async function rate(grade: Grade) {
    if (saving) return;
    setSaving(true);
    const { row, error } = await recordAnswer(
      props.userId,
      q.item.id,
      cards!.get(q.item.id),
      picked === q.answer,
      grade,
      answerMs.current,
    );
    setCards((m) => new Map(m).set(q.item.id, row));
    if (error) setSaveError(error);
    setSaving(false);
    setPicked(null);
    setIndex((i) => i + 1);
  }

  return (
    <View style={styles.screen}>
      <View style={styles.topBar}>
        <Pressable onPress={props.onExit} accessibilityLabel="Quit lesson" hitSlop={10}>
          <Text style={styles.close}>✕</Text>
        </Pressable>
        <View style={styles.track}>
          <LinearGradient
            colors={gradient}
            start={{ x: 0, y: 0 }}
            end={{ x: 1, y: 0 }}
            style={[styles.fill, { width: `${(index / questions.length) * 100}%` }]}
          />
        </View>
      </View>

      <ScrollView contentContainerStyle={styles.body}>
        <View style={[styles.prompt, shadow(colors.primary, 10, 4, 0.12)]}>
          <Text style={styles.promptLabel}>Wateya vê peyvê çi ye?</Text>
          <Text style={styles.word}>{q.item.word}</Text>
          {q.item.ipa && <Text style={styles.ipa}>{q.item.ipa}</Text>}
          <Text style={styles.pos}>{q.item.pos}</Text>
        </View>

        <View style={styles.grid}>
          {q.choices.map((c) => {
            const isAnswer = c === q.answer;
            const isPicked = c === picked;
            const fill = answered && isAnswer ? colors.green : isPicked ? colors.red : colors.white;
            const border =
              answered && isAnswer ? colors.green : answered && isPicked ? colors.red : colors.hairline;
            const text = (answered && isAnswer) || isPicked ? colors.white : colors.text;
            return (
              <Pressable
                key={c}
                onPress={() => pick(c)}
                disabled={answered}
                style={({ pressed }) => [
                  styles.pill,
                  shadow('#000', 4, 2, 0.07),
                  { backgroundColor: fill, borderColor: border },
                  { transform: [{ scale: isPicked || pressed ? 0.97 : 1 }] },
                ]}
              >
                <Text style={[styles.pillText, { color: text }]}>{c}</Text>
              </Pressable>
            );
          })}
        </View>

        {answered && (
          <View style={styles.rating}>
            <View style={styles.divider} />
            <Text style={styles.ratingTitle}>Çawa zanîbû?</Text>
            <View style={styles.ratingRow}>
              {RATINGS.map((r) => (
                <Pressable
                  key={r.label}
                  onPress={() => rate(r.grade)}
                  disabled={saving}
                  style={({ pressed }) => [
                    styles.rateButton,
                    shadow(r.color, 4, 2, 0.4),
                    { backgroundColor: r.color, opacity: saving ? 0.6 : pressed ? 0.85 : 1 },
                  ]}
                >
                  <Text style={styles.rateText}>{r.label}</Text>
                </Pressable>
              ))}
            </View>
          </View>
        )}
      </ScrollView>
    </View>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.background },
  center: { justifyContent: 'center', alignItems: 'center' },
  topBar: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 14,
    paddingHorizontal: 20,
    paddingTop: 60,
    paddingBottom: 4,
    width: '100%',
    maxWidth: 560,
    alignSelf: 'center',
  },
  close: { fontSize: 20, color: 'rgba(60,60,60,0.45)' },
  track: { flex: 1, height: 8, borderRadius: 4, backgroundColor: colors.track, overflow: 'hidden' },
  fill: { height: 8, borderRadius: 4 },
  body: {
    padding: 20,
    gap: 28,
    width: '100%',
    maxWidth: 560,
    alignSelf: 'center',
  },
  prompt: {
    backgroundColor: colors.background,
    borderRadius: 20,
    padding: 24,
    alignItems: 'center',
    gap: 12,
  },
  promptLabel: { fontSize: 15, color: colors.textFaint },
  word: { fontSize: 42, fontWeight: '900', color: colors.primary, textAlign: 'center' },
  ipa: { fontSize: 12, color: 'gray' },
  pos: {
    fontSize: 11,
    fontWeight: '600',
    color: colors.primaryDark,
    backgroundColor: 'rgba(245,166,35,0.15)',
    paddingHorizontal: 10,
    paddingVertical: 4,
    borderRadius: 999,
    overflow: 'hidden',
  },
  grid: { flexDirection: 'row', flexWrap: 'wrap', gap: 12 },
  pill: {
    flexBasis: '47%',
    flexGrow: 1,
    minHeight: 80,
    padding: 12,
    borderRadius: 14,
    borderWidth: 2,
    alignItems: 'center',
    justifyContent: 'center',
  },
  pillText: { fontSize: 15, fontWeight: '600', textAlign: 'center' },
  rating: { gap: 12, marginTop: 4 },
  divider: { height: StyleSheet.hairlineWidth, backgroundColor: 'rgba(60,60,67,0.29)' },
  ratingTitle: { fontSize: 15, fontWeight: '600', color: colors.text, textAlign: 'center' },
  ratingRow: { flexDirection: 'row', gap: 10 },
  rateButton: {
    flex: 1,
    minHeight: 48,
    borderRadius: 12,
    alignItems: 'center',
    justifyContent: 'center',
  },
  rateText: { color: colors.white, fontSize: 15, fontWeight: '700' },
});
