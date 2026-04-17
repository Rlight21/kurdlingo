-- =============================================================
-- Kurdlingo — Supabase PostgreSQL Migration
-- Version: 001_initial_schema
-- Applied: 2026-04-17
-- =============================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =============================================================
-- FUNCTION: updated_at trigger
-- =============================================================
CREATE OR REPLACE FUNCTION handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- =============================================================
-- TABLE: profiles
-- =============================================================
CREATE TABLE IF NOT EXISTS public.profiles (
  id               uuid        PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  username         text        UNIQUE NOT NULL,
  display_name     text,
  created_at       timestamptz NOT NULL DEFAULT now(),
  streak_count     int         NOT NULL DEFAULT 0,
  last_active_date date,
  total_xp         int         NOT NULL DEFAULT 0,
  gems             int         NOT NULL DEFAULT 0
);

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER SET search_path = public
AS $$
BEGIN
  INSERT INTO public.profiles (id, username, display_name)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'username', split_part(NEW.email, '@', 1)),
    COALESCE(NEW.raw_user_meta_data->>'display_name', '')
  );
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "profiles_select_own"
  ON public.profiles FOR SELECT TO authenticated
  USING (id = auth.uid());

CREATE POLICY "profiles_update_own"
  ON public.profiles FOR UPDATE TO authenticated
  USING (id = auth.uid()) WITH CHECK (id = auth.uid());

-- =============================================================
-- TABLE: vocabulary_items
-- =============================================================
CREATE TABLE IF NOT EXISTS public.vocabulary_items (
  id               uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  word             text        NOT NULL,
  pos              text        NOT NULL,
  glosses          jsonb       NOT NULL DEFAULT '{}',
  ipa              text,
  examples         jsonb       DEFAULT '[]',
  forms            jsonb       DEFAULT '{}',
  tags             text[]      DEFAULT '{}',
  difficulty_rating float8     NOT NULL DEFAULT 0.3,
  created_at       timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.vocabulary_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "vocabulary_items_select_authenticated"
  ON public.vocabulary_items FOR SELECT TO authenticated USING (true);

CREATE INDEX idx_vocabulary_items_tags ON public.vocabulary_items USING GIN (tags);
CREATE INDEX idx_vocabulary_items_pos  ON public.vocabulary_items (pos);

-- =============================================================
-- TABLE: lesson_units
-- =============================================================
CREATE TABLE IF NOT EXISTS public.lesson_units (
  id                    uuid  PRIMARY KEY DEFAULT gen_random_uuid(),
  level                 text  NOT NULL,
  unit_number           int   NOT NULL,
  title_kurmanji        text  NOT NULL,
  title_english         text  NOT NULL,
  required_xp           int   NOT NULL DEFAULT 0,
  prerequisite_unit_id  uuid  REFERENCES public.lesson_units(id) ON DELETE SET NULL,
  vocabulary_item_ids   uuid[] NOT NULL DEFAULT '{}',
  created_at            timestamptz NOT NULL DEFAULT now(),
  UNIQUE (level, unit_number)
);

ALTER TABLE public.lesson_units ENABLE ROW LEVEL SECURITY;

CREATE POLICY "lesson_units_select_authenticated"
  ON public.lesson_units FOR SELECT TO authenticated USING (true);

CREATE INDEX idx_lesson_units_level ON public.lesson_units (level);

-- =============================================================
-- TABLE: fsrs_cards
-- =============================================================
CREATE TABLE IF NOT EXISTS public.fsrs_cards (
  id                  uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             uuid        NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  vocabulary_item_id  uuid        NOT NULL REFERENCES public.vocabulary_items(id) ON DELETE CASCADE,
  stability           float8      NOT NULL DEFAULT 0.0,
  difficulty          float8      NOT NULL DEFAULT 0.3,
  due_date            timestamptz NOT NULL DEFAULT now(),
  last_review         timestamptz,
  review_count        int         NOT NULL DEFAULT 0,
  state               text        NOT NULL DEFAULT 'new'
                        CHECK (state IN ('new','learning','review','relearning')),
  created_at          timestamptz NOT NULL DEFAULT now(),
  updated_at          timestamptz NOT NULL DEFAULT now(),
  UNIQUE (user_id, vocabulary_item_id)
);

CREATE TRIGGER fsrs_cards_updated_at
  BEFORE UPDATE ON public.fsrs_cards
  FOR EACH ROW EXECUTE FUNCTION handle_updated_at();

ALTER TABLE public.fsrs_cards ENABLE ROW LEVEL SECURITY;

CREATE POLICY "fsrs_cards_select_own" ON public.fsrs_cards FOR SELECT TO authenticated USING (user_id = auth.uid());
CREATE POLICY "fsrs_cards_insert_own" ON public.fsrs_cards FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());
CREATE POLICY "fsrs_cards_update_own" ON public.fsrs_cards FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE INDEX idx_fsrs_cards_user_due   ON public.fsrs_cards (user_id, due_date);
CREATE INDEX idx_fsrs_cards_user_state ON public.fsrs_cards (user_id, state);

-- =============================================================
-- TABLE: exercise_results
-- =============================================================
CREATE TABLE IF NOT EXISTS public.exercise_results (
  id                  uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             uuid        NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  vocabulary_item_id  uuid        NOT NULL REFERENCES public.vocabulary_items(id) ON DELETE CASCADE,
  exercise_type       text        NOT NULL,
  was_correct         boolean     NOT NULL,
  response_time_ms    int,
  rating              int         CHECK (rating BETWEEN 1 AND 4),
  created_at          timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.exercise_results ENABLE ROW LEVEL SECURITY;

CREATE POLICY "exercise_results_select_own" ON public.exercise_results FOR SELECT TO authenticated USING (user_id = auth.uid());
CREATE POLICY "exercise_results_insert_own" ON public.exercise_results FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());

CREATE INDEX idx_exercise_results_user_created ON public.exercise_results (user_id, created_at DESC);

-- =============================================================
-- TABLE: user_progress
-- =============================================================
CREATE TABLE IF NOT EXISTS public.user_progress (
  id                  uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id             uuid        NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  lesson_unit_id      uuid        NOT NULL REFERENCES public.lesson_units(id) ON DELETE CASCADE,
  status              text        NOT NULL DEFAULT 'locked'
                        CHECK (status IN ('locked','unlocked','in_progress','completed')),
  lessons_completed   int         NOT NULL DEFAULT 0,
  xp_earned           int         NOT NULL DEFAULT 0,
  stars               int         NOT NULL DEFAULT 0 CHECK (stars BETWEEN 0 AND 3),
  completed_at        timestamptz,
  updated_at          timestamptz NOT NULL DEFAULT now(),
  UNIQUE (user_id, lesson_unit_id)
);

CREATE TRIGGER user_progress_updated_at
  BEFORE UPDATE ON public.user_progress
  FOR EACH ROW EXECUTE FUNCTION handle_updated_at();

ALTER TABLE public.user_progress ENABLE ROW LEVEL SECURITY;

CREATE POLICY "user_progress_select_own" ON public.user_progress FOR SELECT TO authenticated USING (user_id = auth.uid());
CREATE POLICY "user_progress_insert_own" ON public.user_progress FOR INSERT TO authenticated WITH CHECK (user_id = auth.uid());
CREATE POLICY "user_progress_update_own" ON public.user_progress FOR UPDATE TO authenticated USING (user_id = auth.uid()) WITH CHECK (user_id = auth.uid());

CREATE INDEX idx_user_progress_user_unit ON public.user_progress (user_id, lesson_unit_id);

-- =============================================================
-- GRANT service_role full access for seeding scripts
-- =============================================================
GRANT ALL ON public.vocabulary_items  TO service_role;
GRANT ALL ON public.lesson_units      TO service_role;
GRANT ALL ON public.profiles          TO service_role;
GRANT ALL ON public.fsrs_cards        TO service_role;
GRANT ALL ON public.exercise_results  TO service_role;
GRANT ALL ON public.user_progress     TO service_role;
