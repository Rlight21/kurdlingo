import { Ionicons } from '@expo/vector-icons';
import { useEffect, useState } from 'react';
import { ActivityIndicator, Pressable, ScrollView, StyleSheet, Text, View } from 'react-native';
import { wordsForUnit } from '../lesson';
import { supabase, type LessonUnit, type VocabularyItem } from '../supabase';
import { colors, shadow } from '../theme';
import { Bird, OrangeGradient, SunBadge } from '../ui';

export function Units(props: {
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
    <ScrollView style={styles.screen} contentContainerStyle={{ paddingBottom: 32 }}>
      <OrangeGradient style={styles.header}>
        <Pressable
          onPress={() => supabase.auth.signOut()}
          style={styles.signOut}
          accessibilityLabel="Sign out"
        >
          <Ionicons name="log-out-outline" size={22} color="rgba(255,255,255,0.85)" />
        </Pressable>
        <View style={styles.brand}>
          <Bird size={30} color="rgba(255,255,255,0.9)" />
          <Text style={styles.brandText}>KURDLINGO</Text>
        </View>
        <Text style={styles.tagline}>Bi me re Kurmancî fêr bibe!</Text>
      </OrangeGradient>

      <View style={styles.list}>
        {error && <Text style={styles.error}>Couldn't load units: {error}</Text>}
        {!units && !error && <ActivityIndicator color={colors.primary} style={{ marginTop: 40 }} />}
        {units?.map((unit) => {
          const words = wordsForUnit(unit, vocab);
          return (
            <UnitCard
              key={unit.id}
              unit={unit}
              unlocked={words.length > 0}
              onPress={() => props.onStart(unit, words, vocab)}
            />
          );
        })}
      </View>
    </ScrollView>
  );
}

function UnitCard(props: { unit: LessonUnit; unlocked: boolean; onPress: () => void }) {
  const { unit, unlocked } = props;
  const stars = 0; // progress isn't tracked in the prototype yet
  return (
    <Pressable
      disabled={!unlocked}
      onPress={props.onPress}
      style={({ pressed }) => [
        styles.card,
        unlocked ? shadow(colors.primary, 8, 4, 0.18) : styles.cardLocked,
        { transform: [{ scale: pressed ? 0.98 : 1 }] },
      ]}
    >
      <View style={styles.badge}>
        <SunBadge size={60} locked={!unlocked} />
        <View style={styles.badgeIcon}>
          <Ionicons name={unlocked ? 'star' : 'lock-closed'} size={22} color={unlocked ? colors.white : 'gray'} />
        </View>
      </View>
      <View style={{ flex: 1, gap: 4 }}>
        <Text style={[styles.meta, !unlocked && styles.grey]}>
          Yeke {unit.unit_number}  ·  {unit.level}
        </Text>
        <Text style={[styles.title, !unlocked && styles.grey]}>{unit.title_kurmanji}</Text>
        <Text style={[styles.subtitle, !unlocked && styles.grey]}>{unit.title_english}</Text>
        {unlocked && (
          <View style={{ flexDirection: 'row', gap: 2 }}>
            {[0, 1, 2].map((i) => (
              <Ionicons
                key={i}
                name={i < stars ? 'star' : 'star-outline'}
                size={11}
                color={i < stars ? colors.primary : 'rgba(142,142,147,0.3)'}
              />
            ))}
          </View>
        )}
      </View>
      <Ionicons
        name={unlocked ? 'chevron-forward' : 'lock-closed'}
        size={20}
        color={unlocked ? colors.primary : 'rgba(142,142,147,0.4)'}
      />
    </Pressable>
  );
}

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.background },
  header: { paddingTop: 64, paddingBottom: 24, alignItems: 'center', gap: 6, marginBottom: 24 },
  signOut: { position: 'absolute', top: 56, right: 16, padding: 6 },
  brand: { flexDirection: 'row', alignItems: 'center', gap: 8 },
  brandText: { color: colors.white, fontSize: 26, fontWeight: '900', letterSpacing: 2 },
  tagline: { color: 'rgba(255,255,255,0.85)', fontSize: 15 },
  list: { paddingHorizontal: 20, gap: 16, width: '100%', maxWidth: 560, alignSelf: 'center' },
  error: { color: colors.red, textAlign: 'center' },
  card: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 16,
    padding: 16,
    borderRadius: 20,
    backgroundColor: colors.background,
    borderWidth: 1.5,
    borderColor: 'rgba(245,166,35,0.35)',
  },
  cardLocked: { backgroundColor: 'rgba(142,142,147,0.08)', borderColor: 'rgba(142,142,147,0.15)' },
  badge: { width: 60, height: 60 },
  badgeIcon: { position: 'absolute', top: 0, left: 0, right: 0, bottom: 0, alignItems: 'center', justifyContent: 'center' },
  meta: { fontSize: 12, fontWeight: '600', color: colors.primaryDark },
  title: { fontSize: 17, fontWeight: '700', color: colors.text },
  subtitle: { fontSize: 15, color: colors.textSoft },
  grey: { color: 'gray' },
});
