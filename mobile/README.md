# Kurdlingo — Expo prototype

A cross-platform (iOS, Android, web) version of the Sprint 1 app, built to try Expo before deciding the platform. It uses the same Supabase project as the SwiftUI app: same accounts, units and words, and it writes to the same `fsrs_cards` and `exercise_results` tables.

What it does: sign in or create an account → list of units → 5-question multiple-choice lesson (Kurmanji word → English meaning) → completion screen with score and XP. After each answer the learner rates themselves (Dîsa / Zor / Baş / Hêsan = Again / Hard / Good / Easy), and that rating is scheduled with [ts-fsrs](https://github.com/open-spaced-repetition/ts-fsrs) (FSRS-6). The look and all Kurmanji UI text are copied from the SwiftUI app.

## Run it

```bash
cd mobile
npm install
npx expo start
```

- **On your phone:** install **Expo Go** (App Store / Play Store), then scan the QR code shown in the terminal. Phone and computer must be on the same Wi-Fi; if they aren't, use `npx expo start --tunnel`.
- **In a browser:** press `w`, or run `npm run web`.

## Check it

```bash
npm run typecheck
npm test
```

## Layout

- `App.tsx` — session handling and which screen to show
- `src/screens/` — `SignIn`, `Units`, `Lesson`, `LessonComplete`
- `src/ui.tsx`, `src/theme.ts` — shared button, gradient, sun badge, colours
- `src/lesson.ts` — picks a unit's words and builds questions (tested in `lesson.test.ts`)
- `src/srs.ts` — FSRS scheduling and saving to Supabase
- `src/config.ts` — public Supabase URL and anon key (override with `EXPO_PUBLIC_SUPABASE_URL` / `EXPO_PUBLIC_SUPABASE_ANON_KEY`)
