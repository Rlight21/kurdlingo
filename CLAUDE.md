# Kurdlingo — CLAUDE.md

## What this is
A language-learning app for Kurdish, starting with Kurmanji (Hawar Latin script). The developer is a **native Kurmanji speaker** and the final authority on all language content.

## Current state (Dec 2026)
- **Relaunching** after a pause (last code commit 4 May 2026). Plan: [`docs/relaunch-plan.md`](docs/relaunch-plan.md).
- Sprint 1 SwiftUI PoC exists (~2,400 lines incl. tests): auth, skill tree, multiple-choice lessons, hand-written FSRS v4, offline-first sync. **It has never been built on a device or simulator** — the developer works on Linux with no Mac. CI now builds it on a GitHub macOS runner.
- Supabase project `yrjduafywazmxyutlfwo` (eu-central-1) is live with Units 1–3 seeded. Seed JSON lives in `Kurdlingo/Resources/seed_unit_*.json`; migrations in `supabase/migrations/`.
- An **Expo prototype** lives in `mobile/` (sign-in, units, multiple-choice lesson, ts-fsrs) against the same Supabase project. See `mobile/README.md`.
- **Open decision:** stay iOS-only SwiftUI, or rebuild cross-platform (Expo / React Native: iOS, Android, web, no Mac needed). Don't start large new app features until this is decided; content, data and tooling work is fine either way.

## How we work
- Claude Code only. No sub-agent staff or other models.
- Work on a branch, open a pull request; the developer reviews and merges into `main`. Never push to `main` directly.
- Conventional commits (`feat:`, `fix:`, `docs:`, `chore:`, `ci:`).
- Run `python3 scripts/validate_content.py` after touching any content JSON. CI runs it too.
- Language content (words, glosses, IPA, example sentences, audio) is never shipped without the developer's review. Flag anything you generated or inferred.

## Stack
| Layer | Now | Notes |
|---|---|---|
| App | SwiftUI, iOS 17, XcodeGen (`Kurdlingo/project.yml`) | Under review, see open decision |
| Backend | Supabase (Postgres, Auth, RLS) | Keeping |
| Content | JSON in repo → Supabase seed migrations | Keeping |
| SRS | Hand-written FSRS v4 (`Kurdlingo/Services/SRS`) | Plan: swap for a maintained FSRS-5/6 library |
| Audio | None yet | Plan: record core words natively; evaluate TTS/voice tools rather than committing to KurdishTTS.com |
| CI | GitHub Actions: content check (Ubuntu) + iOS build/test (macOS) | `.github/workflows/ci.yml` |

`Kurdlingo/Config/Secrets.swift` is gitignored; copy it from `Secrets.swift.example`. Only the public anon key belongs there — never a service-role key.

## Repo map
- `Kurdlingo/` SwiftUI app source · `KurdlingoTests/` XCTest
- `mobile/` Expo prototype (`npm run typecheck`, `npm test`)
- `data/processed/` vocabulary and verb paradigm datasets (from kaikki.org / Wiktionary); `data/raw/` is gitignored
- `scripts/` Python data pipeline + `validate_content.py`
- `docs/architecture/` ADR, schema, SRS spec, PoC spec (written for the SwiftUI PoC)
- `docs/content/` linguistic spec and curriculum (developer-authored)
- `docs/design/` exercise types, UI spec, gamification, mockups
- `docs/research/competitive-analysis.md` (March 2026; see relaunch plan for the current landscape)
- `docs/SDLC-gaps.md` is a historical status tracker from April 2026; the relaunch plan supersedes it

## Kurmanji notes
- Latin script, LTR. Special letters: ê (U+00EA), î (U+00EE), û (U+00FB), ç (U+00E7), ş (U+015F). Store text NFC-normalised.
- Typing exercises need a character picker for those letters.
- Grammar to respect in exercises: ezafe, present/past verb stems, split ergativity in past transitive, SOV order.
- Sorani (Arabic script, RTL) and Zazaki may come later: don't hard-code Latin-only or LTR-only assumptions.
