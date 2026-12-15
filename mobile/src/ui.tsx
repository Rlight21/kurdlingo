import { MaterialCommunityIcons } from '@expo/vector-icons';
import { LinearGradient } from 'expo-linear-gradient';
import { ActivityIndicator, Pressable, StyleSheet, Text, type StyleProp, type ViewStyle } from 'react-native';
import Svg, { Defs, LinearGradient as SvgGradient, Polygon, Stop } from 'react-native-svg';
import { colors, gradient, shadow } from './theme';

/** Green full-width button (Swift PrimaryButton). */
export function PrimaryButton(props: {
  title: string;
  onPress: () => void;
  loading?: boolean;
  disabled?: boolean;
  style?: ViewStyle;
}) {
  const off = props.loading || props.disabled;
  return (
    <Pressable
      accessibilityRole="button"
      onPress={props.onPress}
      disabled={off}
      style={({ pressed }) => [
        styles.primary,
        !off && shadow(colors.green, 8, 4, 0.4),
        { opacity: off ? 0.6 : pressed ? 0.9 : 1 },
        props.style,
      ]}
    >
      {props.loading ? (
        <ActivityIndicator color={colors.white} />
      ) : (
        <Text style={styles.primaryText}>{props.title}</Text>
      )}
    </Pressable>
  );
}

/** Orange diagonal gradient (top-left → bottom-right). */
export function OrangeGradient(props: { style?: StyleProp<ViewStyle>; children?: React.ReactNode }) {
  return (
    <LinearGradient colors={gradient} start={{ x: 0, y: 0 }} end={{ x: 1, y: 1 }} style={props.style}>
      {props.children}
    </LinearGradient>
  );
}

export function Bird(props: { size: number; color: string }) {
  return <MaterialCommunityIcons name="bird" size={props.size} color={props.color} />;
}

/** 21-pointed sun badge (Swift SunShape), orange gradient or grey when locked. */
export function SunBadge(props: { size: number; locked?: boolean }) {
  const { size } = props;
  const points = 21;
  const c = size / 2;
  const outer = c;
  const inner = c * 0.65;
  const pts = Array.from({ length: points * 2 }, (_, i) => {
    const a = (i / (points * 2)) * 2 * Math.PI - Math.PI / 2;
    const r = i % 2 === 0 ? outer : inner;
    return `${c + Math.cos(a) * r},${c + Math.sin(a) * r}`;
  }).join(' ');
  return (
    <Svg width={size} height={size}>
      <Defs>
        <SvgGradient id="sun" x1="0" y1="0" x2="1" y2="1">
          <Stop offset="0" stopColor={colors.primary} />
          <Stop offset="1" stopColor={colors.primaryDark} />
        </SvgGradient>
      </Defs>
      <Polygon points={pts} fill={props.locked ? 'rgba(142,142,147,0.3)' : 'url(#sun)'} />
    </Svg>
  );
}

const styles = StyleSheet.create({
  primary: {
    height: 54,
    borderRadius: 16,
    backgroundColor: colors.green,
    alignItems: 'center',
    justifyContent: 'center',
  },
  primaryText: { color: colors.white, fontSize: 17, fontWeight: '700' },
});
