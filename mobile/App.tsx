import type { Session } from '@supabase/supabase-js';
import { StatusBar } from 'expo-status-bar';
import { useEffect, useState } from 'react';
import { ActivityIndicator, View } from 'react-native';
import { Lesson } from './src/screens/Lesson';
import { SignIn } from './src/screens/SignIn';
import { Units } from './src/screens/Units';
import { supabase, type LessonUnit, type VocabularyItem } from './src/supabase';
import { colors } from './src/theme';

type ActiveLesson = { unit: LessonUnit; words: VocabularyItem[]; pool: VocabularyItem[] };

export default function App() {
  const [session, setSession] = useState<Session | null | undefined>(undefined);
  const [lesson, setLesson] = useState<ActiveLesson | null>(null);

  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => setSession(data.session));
    const { data } = supabase.auth.onAuthStateChange((_event, s) => {
      setSession(s);
      if (!s) setLesson(null);
    });
    return () => data.subscription.unsubscribe();
  }, []);

  let screen;
  if (session === undefined) {
    screen = (
      <View style={{ flex: 1, justifyContent: 'center', backgroundColor: colors.background }}>
        <ActivityIndicator color={colors.primary} />
      </View>
    );
  } else if (!session) {
    screen = <SignIn />;
  } else if (lesson) {
    screen = (
      <Lesson
        key={lesson.unit.id}
        userId={session.user.id}
        {...lesson}
        onExit={() => setLesson(null)}
      />
    );
  } else {
    screen = (
      <Units
        email={session.user.email ?? ''}
        onStart={(unit, words, pool) => setLesson({ unit, words, pool })}
      />
    );
  }

  return (
    <View style={{ flex: 1, backgroundColor: colors.background }}>
      {screen}
      <StatusBar style="dark" />
    </View>
  );
}
