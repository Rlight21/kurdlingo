import 'react-native-url-polyfill/auto';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { createClient } from '@supabase/supabase-js';
import { Platform } from 'react-native';
import { SUPABASE_ANON_KEY, SUPABASE_URL } from './config';

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
  auth: {
    storage: AsyncStorage,
    autoRefreshToken: true,
    persistSession: true,
    detectSessionInUrl: Platform.OS === 'web',
  },
});

export type VocabularyItem = {
  id: string;
  word: string;
  pos: string;
  glosses: { en?: string[] | string };
  ipa: string | null;
  tags: string[] | null;
  unit_number?: number | null;
};

export type LessonUnit = {
  id: string;
  level: string;
  unit_number: number;
  title_kurmanji: string;
  title_english: string;
  vocabulary_item_ids: string[] | null;
};

export type FsrsCardRow = {
  id?: string;
  user_id: string;
  vocabulary_item_id: string;
  stability: number;
  difficulty: number;
  due_date: string;
  last_review: string | null;
  review_count: number;
  state: 'new' | 'learning' | 'review' | 'relearning';
};
