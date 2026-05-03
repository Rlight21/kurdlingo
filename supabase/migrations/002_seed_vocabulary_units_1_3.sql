-- =============================================================
-- Kurdlingo — Supabase Seed Migration
-- Version: 002_seed_vocabulary_units_1_3
-- Applied: 2026-04-18
-- Seeds vocabulary_items for Units 1–3 (A1.1)
-- Idempotent: ON CONFLICT (word) DO UPDATE
-- =============================================================

-- Add unique constraint on word so ON CONFLICT works (safe if already exists)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'vocabulary_items_word_key'
      AND conrelid = 'public.vocabulary_items'::regclass
  ) THEN
    ALTER TABLE public.vocabulary_items ADD CONSTRAINT vocabulary_items_word_key UNIQUE (word);
  END IF;
END;
$$;

-- =============================================================
-- UNIT 1 — Greetings & Basics (items 1–33)
-- =============================================================

INSERT INTO public.vocabulary_items (id, word, pos, glosses, ipa, tags, difficulty_rating)
VALUES

-- Greetings (1–10)
(gen_random_uuid(), 'Silav',              'phrase',   '{"en": ["Hello", "Greetings"]}'::jsonb,                              '/sɪˈlɑːv/',       ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Merheba',            'phrase',   '{"en": ["Hello"]}'::jsonb,                                            '/məɾhaba/',        ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Rojbaş',             'phrase',   '{"en": ["Good morning", "Good day"]}'::jsonb,                         '/roːʒˈbɑːʃ/',     ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Sibeha te bi xêr!',  'phrase',   '{"en": ["Good morning", "May your morning be blessed"]}'::jsonb,     NULL,               ARRAY['A1','greetings'],              0.4),
(gen_random_uuid(), 'Êvarbaş',            'phrase',   '{"en": ["Good evening"]}'::jsonb,                                     NULL,               ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Şevbaş',             'phrase',   '{"en": ["Good night"]}'::jsonb,                                       NULL,               ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Bi xatirê te',       'phrase',   '{"en": ["Goodbye"]}'::jsonb,                                          NULL,               ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Spas',               'phrase',   '{"en": ["Thank you"]}'::jsonb,                                        NULL,               ARRAY['A1','greetings'],              0.3),
(gen_random_uuid(), 'Kerem ke',           'phrase',   '{"en": ["Welcome!", "Help yourself!", "Go ahead!"]}'::jsonb,          NULL,               ARRAY['A1','greetings'],              0.4),
(gen_random_uuid(), 'Bixêr hatî',         'phrase',   '{"en": ["Welcome"]}'::jsonb,                                          NULL,               ARRAY['A1','greetings'],              0.3),

-- Core Functions (11–20)
(gen_random_uuid(), 'Erê',   'adv',      '{"en": ["Yes"]}'::jsonb,             '/ɛˈɾeː/',   ARRAY['A1','core-functions'],   0.2),
(gen_random_uuid(), 'Na',    'adv',      '{"en": ["No"]}'::jsonb,              '/nɑː/',      ARRAY['A1','core-functions'],   0.2),
(gen_random_uuid(), 'Ma',    'particle', '{"en": ["Question particle"]}'::jsonb,'/mɑː/',     ARRAY['A1','core-functions'],   0.4),
(gen_random_uuid(), 'Û',     'conj',     '{"en": ["And"]}'::jsonb,             '/ˈuː/',      ARRAY['A1','core-functions'],   0.2),
(gen_random_uuid(), 'Lê',    'conj',     '{"en": ["But"]}'::jsonb,             '/lɛː/',      ARRAY['A1','core-functions'],   0.3),
(gen_random_uuid(), 'Jî',    'adv',      '{"en": ["Also", "Too"]}'::jsonb,     NULL,         ARRAY['A1','core-functions'],   0.3),
(gen_random_uuid(), 'Heta',  'prep',     '{"en": ["Until"]}'::jsonb,           NULL,         ARRAY['A1','core-functions'],   0.3),
(gen_random_uuid(), 'Bes',   'adv',      '{"en": ["Enough", "Only"]}'::jsonb,  NULL,         ARRAY['A1','core-functions'],   0.3),
(gen_random_uuid(), 'Dîsa',  'adv',      '{"en": ["Again"]}'::jsonb,           NULL,         ARRAY['A1','core-functions'],   0.3),
(gen_random_uuid(), 'Loma',  'adv',      '{"en": ["Therefore"]}'::jsonb,       '/ˈlomɑ/',    ARRAY['A1','core-functions'],   0.4),

-- Interrogatives (21–28)
(gen_random_uuid(), 'Kî',    'pron',     '{"en": ["Who"]}'::jsonb,     '/kiː/',    ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Çi',    'pron',     '{"en": ["What"]}'::jsonb,    '/t͡ʃi/',   ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Çawa',  'adv',      '{"en": ["How"]}'::jsonb,     NULL,       ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Kû',    'adv',      '{"en": ["Where"]}'::jsonb,   '/kuː/',    ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Çima',  'adv',      '{"en": ["Why"]}'::jsonb,     NULL,       ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Gelo',  'particle', '{"en": ["I wonder", "Whether", "If"]}'::jsonb, '/ˈɡelo/', ARRAY['A1','interrogatives'], 0.4),
(gen_random_uuid(), 'Kengî', 'adv',      '{"en": ["When"]}'::jsonb,    NULL,       ARRAY['A1','interrogatives'],   0.3),
(gen_random_uuid(), 'Kîjan', 'pron',     '{"en": ["Which"]}'::jsonb,   NULL,       ARRAY['A1','interrogatives'],   0.3),

-- Temporal Conjunctions (29–33)
(gen_random_uuid(), 'Dema',  'conj',     '{"en": ["When"]}'::jsonb,                      '/dɛˈmɑː/',   ARRAY['A1','temporal-conjunctions'],  0.4),
(gen_random_uuid(), 'Gava',  'conj',     '{"en": ["When", "As"]}'::jsonb,                '/ˈɡɑːvɑː/',  ARRAY['A1','temporal-conjunctions'],  0.4),
(gen_random_uuid(), 'Wexta', 'conj',     '{"en": ["When", "At the time"]}'::jsonb,       NULL,         ARRAY['A1','temporal-conjunctions'],  0.4),
(gen_random_uuid(), 'Çaxê',  'conj',     '{"en": ["When", "In the era of"]}'::jsonb,     NULL,         ARRAY['A1','temporal-conjunctions'],  0.5),
(gen_random_uuid(), 'Ka',    'conj',     '{"en": ["Whether", "If"]}'::jsonb,             '/ˈkʰɑː/',    ARRAY['A1','temporal-conjunctions'],  0.4)

ON CONFLICT (word) DO UPDATE SET
  pos              = EXCLUDED.pos,
  glosses          = EXCLUDED.glosses,
  ipa              = EXCLUDED.ipa,
  tags             = EXCLUDED.tags,
  difficulty_rating = EXCLUDED.difficulty_rating;

-- =============================================================
-- UNIT 2 — Personal Pronouns & Family (items 34–61)
-- =============================================================

INSERT INTO public.vocabulary_items (id, word, pos, glosses, ipa, tags, difficulty_rating)
VALUES

-- Nominative Pronouns (34–38)
(gen_random_uuid(), 'Ez',   'pron', '{"en": ["I"]}'::jsonb,                  '/es̻/',  ARRAY['A1','pronouns','nominative'],  0.2),
(gen_random_uuid(), 'Tu',   'pron', '{"en": ["You (singular)"]}'::jsonb,     '/tú/',   ARRAY['A1','pronouns','nominative'],  0.2),
(gen_random_uuid(), 'Ew',   'pron', '{"en": ["He", "She", "It", "They"]}'::jsonb, NULL, ARRAY['A1','pronouns','nominative'], 0.3),
(gen_random_uuid(), 'Em',   'pron', '{"en": ["We"]}'::jsonb,                 '/ˈɛm/', ARRAY['A1','pronouns','nominative'],  0.2),
(gen_random_uuid(), 'Hûn',  'pron', '{"en": ["You (plural)"]}'::jsonb,       '/huːn/', ARRAY['A1','pronouns','nominative'],  0.3),

-- Oblique Pronouns (39–45)
(gen_random_uuid(), 'Min',  'pron', '{"en": ["Me", "My"]}'::jsonb,           '/mɪn/', ARRAY['A1','pronouns','oblique'],     0.3),
(gen_random_uuid(), 'Te',   'pron', '{"en": ["You", "Your (singular)"]}'::jsonb, '/tiː/', ARRAY['A1','pronouns','oblique'], 0.3),
(gen_random_uuid(), 'Wî',   'pron', '{"en": ["Him", "His"]}'::jsonb,         '/ˈwiː/', ARRAY['A1','pronouns','oblique'],    0.4),
(gen_random_uuid(), 'Wê',   'pron', '{"en": ["Her", "Hers"]}'::jsonb,        '/ˈweː/', ARRAY['A1','pronouns','oblique'],    0.4),
(gen_random_uuid(), 'Me',   'pron', '{"en": ["Us", "Our"]}'::jsonb,          NULL,     ARRAY['A1','pronouns','oblique'],    0.3),
(gen_random_uuid(), 'We',   'pron', '{"en": ["You", "Your (plural)"]}'::jsonb, NULL,   ARRAY['A1','pronouns','oblique'],    0.3),
(gen_random_uuid(), 'Wan',  'pron', '{"en": ["Them", "Their"]}'::jsonb,      NULL,     ARRAY['A1','pronouns','oblique'],    0.3),

-- Demonstratives (46–47)
-- Note: 'Ew' (nominative pronoun #36) also means 'That' as a demonstrative.
-- Item 46 'Ev' = This, item 47 'Ew' is the same word as item 36.
-- We seed 'Ev' here; 'Ew' was already seeded above as pronoun.
(gen_random_uuid(), 'Ev',   'dem',  '{"en": ["This"]}'::jsonb,               NULL,     ARRAY['A1','pronouns','demonstratives'], 0.3),

-- Family (48–61)
(gen_random_uuid(), 'Bav',     'noun', '{"en": ["Father"]}'::jsonb,          '/bɑːv/',   ARRAY['A1','family'],         0.2),
(gen_random_uuid(), 'Dê',      'noun', '{"en": ["Mother"]}'::jsonb,          '/deː/',    ARRAY['A1','family'],         0.2),
(gen_random_uuid(), 'Bira',    'noun', '{"en": ["Brother"]}'::jsonb,         '/ˈbiɹa/',  ARRAY['A1','family'],         0.2),
(gen_random_uuid(), 'Xwişk',   'noun', '{"en": ["Sister"]}'::jsonb,          '/xʷɪʃk/',  ARRAY['A1','family'],         0.3),
(gen_random_uuid(), 'Kek',     'noun', '{"en": ["Older brother"]}'::jsonb,   '/kɛk/',    ARRAY['A1','family'],         0.3),
(gen_random_uuid(), 'Zarok',   'noun', '{"en": ["Child"]}'::jsonb,           '/zɑːˈroːk/', ARRAY['A1','family'],       0.3),
(gen_random_uuid(), 'Keç',     'noun', '{"en": ["Daughter", "Girl"]}'::jsonb, '/kɛt͡ʃ/', ARRAY['A1','family'],         0.2),
(gen_random_uuid(), 'Kur',     'noun', '{"en": ["Son", "Boy"]}'::jsonb,      '/kúɾ/',    ARRAY['A1','family'],         0.2),
(gen_random_uuid(), 'Nevî',    'noun', '{"en": ["Grandchild"]}'::jsonb,      '/nɛˈviː/', ARRAY['A1','family'],         0.4),
(gen_random_uuid(), 'Pismam',  'noun', '{"en": ["Cousin (male)"]}'::jsonb,   '/pɪsˈmɑːm/', ARRAY['A1','family'],       0.4),
(gen_random_uuid(), 'Dotmam',  'noun', '{"en": ["Cousin (female)"]}'::jsonb, NULL,       ARRAY['A1','family'],         0.4),
(gen_random_uuid(), 'Mêr',     'noun', '{"en": ["Man", "Husband"]}'::jsonb,  '/meːɾ/',   ARRAY['A1','family'],         0.3),
(gen_random_uuid(), 'Jin',     'noun', '{"en": ["Woman", "Wife"]}'::jsonb,   '/ˈjin/',   ARRAY['A1','family'],         0.3),
(gen_random_uuid(), 'Heval',   'noun', '{"en": ["Friend"]}'::jsonb,          '/hɛˈvɑːl/', ARRAY['A1','family','social'], 0.3)

ON CONFLICT (word) DO UPDATE SET
  pos              = EXCLUDED.pos,
  glosses          = EXCLUDED.glosses,
  ipa              = EXCLUDED.ipa,
  tags             = EXCLUDED.tags,
  difficulty_rating = EXCLUDED.difficulty_rating;

-- =============================================================
-- UNIT 3 — Body Parts (items 62–83)
-- =============================================================

INSERT INTO public.vocabulary_items (id, word, pos, glosses, ipa, tags, difficulty_rating)
VALUES

(gen_random_uuid(), 'Ser',   'noun', '{"en": ["Head"]}'::jsonb,      '/ˈseɾ/',         ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Rû',    'noun', '{"en": ["Face"]}'::jsonb,      '/ruː/',           ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Çav',   'noun', '{"en": ["Eye"]}'::jsonb,       '/t͡ʃav/',         ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Guh',   'noun', '{"en": ["Ear"]}'::jsonb,       NULL,              ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Poz',   'noun', '{"en": ["Nose"]}'::jsonb,      '/ˈpɒz/',         ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Dev',   'noun', '{"en": ["Mouth"]}'::jsonb,     '/dɛv/',           ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Lêv',   'noun', '{"en": ["Lip"]}'::jsonb,       '/leːv/',          ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Diran', 'noun', '{"en": ["Tooth"]}'::jsonb,     '/diˈran/',        ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Por',   'noun', '{"en": ["Hair"]}'::jsonb,      '/por/',           ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Enî',   'noun', '{"en": ["Forehead"]}'::jsonb,  '/ɛˈniː/',        ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Dest',  'noun', '{"en": ["Hand"]}'::jsonb,      '/dɛst/',          ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Ling',  'noun', '{"en": ["Leg"]}'::jsonb,       '/ˈlɪnɡ/',        ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Çok',   'noun', '{"en": ["Knee"]}'::jsonb,      '/t͡ʃok/',         ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Mil',   'noun', '{"en": ["Arm"]}'::jsonb,       '/mɪl/',           ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Sîng',  'noun', '{"en": ["Chest"]}'::jsonb,     '/siːŋɡ/',        ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Pişt',  'noun', '{"en": ["Back"]}'::jsonb,      '/pɪʃt/',         ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Zik',   'noun', '{"en": ["Belly", "Stomach"]}'::jsonb, NULL,       ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Dil',   'noun', '{"en": ["Heart"]}'::jsonb,     '/ˈdil/',         ARRAY['A1','body-parts'],  0.2),
(gen_random_uuid(), 'Xwîn',  'noun', '{"en": ["Blood"]}'::jsonb,     '/xʷiːn/',        ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Mejî',  'noun', '{"en": ["Brain"]}'::jsonb,     '/mɛˈʒiː/',       ARRAY['A1','body-parts'],  0.4),
(gen_random_uuid(), 'Til',   'noun', '{"en": ["Finger"]}'::jsonb,    '/ˈtɪl/',         ARRAY['A1','body-parts'],  0.3),
(gen_random_uuid(), 'Pêçî',  'noun', '{"en": ["Toe"]}'::jsonb,       '/ˈpˤeːt͡ʃˤiː/', ARRAY['A1','body-parts'],  0.4)

ON CONFLICT (word) DO UPDATE SET
  pos              = EXCLUDED.pos,
  glosses          = EXCLUDED.glosses,
  ipa              = EXCLUDED.ipa,
  tags             = EXCLUDED.tags,
  difficulty_rating = EXCLUDED.difficulty_rating;

-- =============================================================
-- LESSON UNITS: insert/upsert the three unit metadata rows
-- =============================================================

INSERT INTO public.lesson_units (id, level, unit_number, title_kurmanji, title_english, required_xp)
VALUES
  (gen_random_uuid(), 'A1.1', 1, 'Silav û Nasîn',   'Greetings & Basics',  0),
  (gen_random_uuid(), 'A1.1', 2, 'Cînavk û Malbat', 'Pronouns & Family',   100),
  (gen_random_uuid(), 'A1.1', 3, 'Endamên Laş',     'Body Parts',          200)
ON CONFLICT (level, unit_number) DO UPDATE SET
  title_kurmanji = EXCLUDED.title_kurmanji,
  title_english  = EXCLUDED.title_english,
  required_xp    = EXCLUDED.required_xp;
