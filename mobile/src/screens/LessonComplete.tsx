import { Ionicons } from '@expo/vector-icons';
import { useEffect, useRef } from 'react';
import { Animated, StyleSheet, Text, View } from 'react-native';
import { colors, shadow } from '../theme';
import { OrangeGradient, PrimaryButton } from '../ui';

// Labels from the SwiftUI LessonCompleteView. XP = 10 per correct answer, as there.
export function LessonComplete(props: {
  correct: number;
  total: number;
  saveError: string | null;
  onDone: () => void;
}) {
  const pop = useRef(new Animated.Value(0.5)).current;
  useEffect(() => {
    Animated.spring(pop, { toValue: 1, friction: 5, useNativeDriver: true }).start();
  }, [pop]);

  const accuracy = props.total ? Math.round((props.correct / props.total) * 100) : 0;

  return (
    <View style={styles.screen}>
      {DECOR.map((d, i) => (
        <Ionicons
          key={i}
          name="star"
          size={d.size}
          color={`rgba(245,166,35,${d.alpha})`}
          style={{ position: 'absolute', left: `${d.x}%`, top: `${d.y}%` }}
        />
      ))}

      <View style={styles.content}>
        <Animated.View style={{ transform: [{ scale: pop }], opacity: pop }}>
          <OrangeGradient style={[styles.trophy, shadow(colors.primary, 20, 10, 0.4)]}>
            <Ionicons name="star" size={56} color={colors.white} />
          </OrangeGradient>
        </Animated.View>

        <View style={{ alignItems: 'center', gap: 8 }}>
          <Text style={styles.title}>AFERÎN!</Text>
          <Text style={styles.subtitle}>Ders qediya!</Text>
        </View>

        <View style={styles.scores}>
          <Score icon="checkmark-circle" color={colors.green} label="Rast" value={`${props.correct}/${props.total}`} />
          <Score icon="stats-chart" color={colors.primary} label="Rastbûn" value={`${accuracy}%`} />
        </View>

        <View style={styles.xp}>
          <Ionicons name="flash" size={20} color={colors.primary} />
          <Text style={styles.xpText}>+{props.correct * 10} XP</Text>
        </View>

        {props.saveError && (
          <Text style={styles.error}>Progress not saved: {props.saveError}</Text>
        )}
      </View>

      <PrimaryButton title="Vegerîn" onPress={props.onDone} style={styles.button} />
    </View>
  );
}

function Score(props: { icon: keyof typeof Ionicons.glyphMap; color: string; label: string; value: string }) {
  return (
    <View style={[styles.scoreCard, shadow('#000', 6, 2, 0.06)]}>
      <Ionicons name={props.icon} size={26} color={props.color} />
      <Text style={styles.scoreValue}>{props.value}</Text>
      <Text style={styles.scoreLabel}>{props.label}</Text>
    </View>
  );
}

// Fixed positions so the background doesn't jump around on re-render.
const DECOR = [
  { x: 8, y: 10, size: 18, alpha: 0.25 },
  { x: 82, y: 8, size: 24, alpha: 0.2 },
  { x: 70, y: 22, size: 12, alpha: 0.3 },
  { x: 14, y: 34, size: 14, alpha: 0.15 },
  { x: 88, y: 46, size: 16, alpha: 0.25 },
  { x: 5, y: 60, size: 22, alpha: 0.2 },
  { x: 78, y: 70, size: 12, alpha: 0.3 },
  { x: 20, y: 82, size: 16, alpha: 0.15 },
];

const styles = StyleSheet.create({
  screen: { flex: 1, backgroundColor: colors.background, padding: 24, paddingBottom: 40 },
  content: {
    flex: 1,
    alignItems: 'center',
    justifyContent: 'center',
    gap: 32,
    width: '100%',
    maxWidth: 480,
    alignSelf: 'center',
  },
  trophy: {
    width: 120,
    height: 120,
    borderRadius: 60,
    alignItems: 'center',
    justifyContent: 'center',
  },
  title: { fontSize: 42, fontWeight: '900', color: colors.primary },
  subtitle: { fontSize: 20, color: colors.textSoft },
  scores: { flexDirection: 'row', gap: 16, alignSelf: 'stretch' },
  scoreCard: {
    flex: 1,
    alignItems: 'center',
    gap: 8,
    paddingVertical: 18,
    borderRadius: 18,
    backgroundColor: colors.white,
  },
  scoreValue: { fontSize: 28, fontWeight: '900', color: colors.text },
  scoreLabel: { fontSize: 12, color: colors.textFaint },
  xp: {
    flexDirection: 'row',
    alignItems: 'center',
    gap: 10,
    paddingHorizontal: 28,
    paddingVertical: 14,
    borderRadius: 999,
    backgroundColor: 'rgba(245,166,35,0.15)',
    borderWidth: 2,
    borderColor: 'rgba(245,166,35,0.4)',
  },
  xpText: { fontSize: 22, fontWeight: '900', color: colors.text },
  error: { color: colors.red, textAlign: 'center' },
  button: { width: '100%', maxWidth: 480, alignSelf: 'center' },
});
