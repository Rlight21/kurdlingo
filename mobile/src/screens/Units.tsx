import { useEffect, useState } from 'react';
import {
  ActivityIndicator,
  FlatList,
  Pressable,
  StyleSheet,
  Text,
  View,
} from 'react-native';
import { wordsForUnit } from '../lesson';
import { supabase, type LessonUnit, type VocabularyItem } from '../supabase';
import { colors } from '../theme';

export function Units(props: {
  email: string;
  onStart: (unit: LessonUnit, words: VocabularyItem[], pool: VocabularyItem[]) => void;
}) {
  const [units, setUnits] = useState<LessonUnit[] | null>(null);
  const [vocab, setVocab] = useState<VocabularyItem[]>([]);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    (async () => {
      const [u, v] = await Promise.all([
        supabase.from('lesson_units').select('*').order('unit_number'),
        supabase.from('vocabulary_items').select('*'),
      ]);
      if (u.error || v.error) return setError((u.error ?? v.error)!.message);
      setUnits(u.data as LessonUnit[]);
      setVocab(v.data as VocabularyItem[]);
    })();
  }, []);

  return (
    <View style={styles.screen}>
      <View style={styles.header}>
        <Text style={styles.title}>Your units</Text>
        <Pressable onPress={() => supabase.auth.signOut()}>
          <Text style={styles.signOut}>Sign out</Text>
        </Pressable>
      </View>
      <Text style={styles.subtitle}>{props.email}</Text>

      {error && <Text style={styles.error}>Couldn't load units: {error}</Text>}
      {!units && !error && <ActivityIndicator color={colors.primary} style={{ marginTop: 40 }} />}

      {units && (
        <FlatList
          data={units}
          keyExtractor={(u) => u.id}
          contentContainerStyle={{ gap: 14, paddingBottom: 40 }}
          ListEmptyComponent={<Text style={styles.subtitle}>No units in the database yet.</Text>}
          renderItem={({ item: unit }) => {
            const words = wordsForUnit(unit, vocab);
            const usable = words.length > 0;
            return (
              <Pressable
                disabled={!usable}
                onPress={() => props.onStart(unit, words, vocab)}
                style={({ pressed }) => [
                  styles.card,
                  { opacity: !usable ? 0.5 : pressed ? 0.85 : 1 },
                ]}
              >
                <View style={styles.badge}>
                  <Text style={styles.badgeText}>{unit.unit_number}</Text>
                </View>
                <View style={{ flex: 1 }}>
                  <Text style={styles.cardTitle}>{unit.title_kurmanji}</Text>
                  <Text style={styles.cardSub}>
                    {unit.title_english} · {usable ? `${words.length} words` : 'no words linked'}
                  </Text>
                </View>
                <Text style={styles.chevron}>›</Text>
              </Pressable>
            );
          }}
        />
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  screen: {
    flex: 1,
    backgroundColor: colors.background,
    paddingHorizontal: 20,
    paddingTop: 60,
    width: '100%',
    maxWidth: 560,
    alignSelf: 'center',
  },
  header: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  title: { fontSize: 30, fontWeight: '800', color: colors.text },
  signOut: { color: colors.primaryDark, fontWeight: '600' },
  subtitle: { color: colors.muted, marginTop: 4, marginBottom: 20 },
  error: { color: colors.wrong, marginTop: 20 },
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 14,
    backgroundColor: colors.card,
    borderRadius: 18,
    padding: 16,
    borderWidth: 1.5,
    borderColor: colors.border,
  },
  badge: {
    width: 48,
    height: 48,
    borderRadius: 24,
    backgroundColor: colors.primary,
    alignItems: 'center',
    justifyContent: 'center',
  },
  badgeText: { color: '#fff', fontSize: 20, fontWeight: '800' },
  cardTitle: { fontSize: 18, fontWeight: '700', color: colors.text },
  cardSub: { color: colors.muted, marginTop: 2 },
  chevron: { fontSize: 28, color: colors.muted },
});
