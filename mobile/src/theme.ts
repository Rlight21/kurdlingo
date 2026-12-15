// Colours and shared styles copied from the SwiftUI app so both look alike.
import { Platform, type ViewStyle } from 'react-native';

export const colors = {
  background: '#FFF8EE',
  primary: '#F5A623',
  primaryDark: '#D4891C',
  text: '#3C3C3C',
  textSoft: 'rgba(60,60,60,0.7)',
  textFaint: 'rgba(60,60,60,0.6)',
  green: '#58CC02',
  red: '#FF3B30',
  orange: '#FF9500',
  blue: '#007AFF',
  white: '#FFFFFF',
  hairline: 'rgba(142,142,147,0.2)',
  track: 'rgba(142,142,147,0.15)',
};

export const gradient = [colors.primary, colors.primaryDark] as const;

/** Soft coloured drop shadow, like SwiftUI's .shadow(color:radius:x:y:). */
export function shadow(color: string, radius: number, y: number, opacity: number): ViewStyle {
  return Platform.select<ViewStyle>({
    android: { elevation: Math.round(radius / 2) },
    default: {
      shadowColor: color,
      shadowOpacity: opacity,
      shadowRadius: radius,
      shadowOffset: { width: 0, height: y },
    },
  })!;
}
