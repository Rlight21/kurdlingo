# Kurdlingo — SDLC Gaps & Project Status

> Last updated: 2026-04-17
> Sprint: Sprint 1 (PoC) — IN PROGRESS

---

## Phase Completion Summary

| Phase | Status | Notes |
|---|---|---|
| Research | ✅ COMPLETE | NotebookLM populated, competitive analysis done |
| Linguistic spec | ✅ COMPLETE | Sections 1–6 filled; native speaker validated |
| Curriculum v0 | ✅ COMPLETE | 221 words, 31 verbs, all stems/genders filled |
| Architecture (ADR) | ✅ COMPLETE | All decisions locked |
| SRS spec (FSRS v4) | ✅ COMPLETE | Swift skeleton written |
| Database schema | ✅ COMPLETE | 6 tables, RLS, indexes |
| PoC spec | ✅ COMPLETE | 18 tasks, approved by product owner |
| **Supabase setup** | ✅ COMPLETE | Project live: `yrjduafywazmxyutlfwo` (eu-central-1) |
| **DB migration** | ✅ COMPLETE | `001_initial_schema` applied |
| **Unit 1 seed data** | ✅ COMPLETE | 5 words + lesson_unit row in Supabase |
| **Swift source files** | ⏳ IN PROGRESS | 16/32 files written by backend agent |
| UI design (mockups) | ✅ COMPLETE | Nano Banana mockups done (nb-01 through nb-12) |
| Exercise types spec | ✅ COMPLETE | `docs/design/exercise-types.md` |
| Gamification spec | ✅ COMPLETE | `docs/design/gamification-spec.md` |
| XCTests | ⬜ PENDING | FSRSTests + CharPickerBarTests |
| CI/CD (GitHub Actions) | ⬜ PENDING | Sprint 2 |
| Apple Developer account | ⬜ PENDING | Needed before TestFlight |
| Mac access | ⬜ PENDING | User to confirm when available |
| Audio (KurdishTTS) | ⬜ PENDING | Sprint 2; API trusted, generation deferred |

---

## Sprint 1 Task Status (18 tasks from poc-spec.md)

| # | Task | Status |
|---|---|---|
| 1 | Supabase local CLI + schema migration | ✅ Done (via MCP, cloud) |
| 2 | Xcode project scaffold + SPM supabase-swift | ⏳ Agent writing project.yml |
| 3 | FSRS.swift skeleton | ✅ Written |
| 4 | FSRS unit tests | ⬜ Pending |
| 5 | SwiftData @Model definitions | ✅ Written |
| 6 | AuthRepository + AuthView | ✅ Written |
| 7 | SupabaseManager + VocabularyRemote + FSRSCardsRemote | ✅ Written |
| 8 | SyncService (pull + push dirty) | ✅ Written |
| 9 | Seed script + seed data | ✅ Done (seeded directly via MCP) |
| 10 | SkillTreeView + SkillTreeViewModel | ✅ Written |
| 11 | LessonViewModel (card queue + FSRS calls) | ⏳ In progress |
| 12 | MCExerciseView + MCDistractors | ⏳ In progress |
| 13 | LessonView (progress bar + card queue) | ⏳ In progress |
| 14 | LessonCompleteView | ⏳ In progress |
| 15 | CharPickerBar + PrimaryButton | ✅ Written |
| 16 | NavigationStack + AppRouter | ✅ Written |
| 17 | Integration smoke test | ⬜ Pending (needs Mac) |
| 18 | XCUITest for CharPickerBar | ⬜ Pending |

---

## Open Gaps

### Blocking (must resolve before first build)
- **Mac access** — user confirms they have a Mac "somewhere" but not currently accessible. All Swift files will be ready when access is restored.
- **Apple Developer account** — needed for device signing and TestFlight. Not blocking simulator builds.

### Non-blocking (Sprint 2+)
- **Audio** — KurdishTTS.com API integration deferred to Sprint 2. Native speaker (user) validated TTS quality.
- **Streak tracking** — logic deferred to Sprint 2.
- **Apple Sign-In / Google OAuth** — deferred to Sprint 2 (required before App Store submission).
- **Hearts / lives system** — Sprint 2+.
- **Leaderboards** — Sprint 2+.
- **Sorani / Zazaki dialects** — explicitly out of scope v0.

### Content gaps (known, not blocking)
- 13 vocabulary items missing IPA (TTS handles pronunciation; IPA is display-only)
- Dialect variant table in linguistic-spec.md §5 — native speaker to fill
- Remaining curriculum units (Units 2–10) — Sprint 2 content sprint

---

## Supabase Project Reference

| Field | Value |
|---|---|
| Project ID | `yrjduafywazmxyutlfwo` |
| Region | eu-central-1 (Frankfurt) |
| URL | `https://yrjduafywazmxyutlfwo.supabase.co` |
| Studio | https://supabase.com/dashboard/project/yrjduafywazmxyutlfwo |
| Tier | Free |
| Migration applied | `001_initial_schema` (2026-04-17) |

---

## NotebookLM Reference

| Notebook | ID |
|---|---|
| Kurdlingo: Linguistics & Curriculum | `a79f3906-a6b3-4140-8a6c-978bb82f7455` |
| Sources | 31 (PDFs + kaikki data + verb paradigms) |
