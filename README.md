# Kurdlingo

> A Duolingo-inspired iOS app for learning Kurdish (Kurmanji dialect).
> Built by a native Kurmanji speaker. Designed for the Kurdish diaspora.

---

## Why Kurdlingo?

Kurdish is spoken by 30–40 million people worldwide. The Kurmanji dialect alone has ~15 million speakers — yet no major language platform (Duolingo, Babbel, Pimsleur) offers a Kurmanji course.

Kurdlingo fills this gap with:
- A **science-backed SRS engine** (FSRS v4) for vocabulary retention
- A **structured A1 curriculum** covering Kurmanji verb morphology and ezafe construction
- **Diaspora-first design** — engineered for heritage learners, not tourist phrasebooks
- **Native speaker authority** — all linguistic content validated by a fluent Kurmanji speaker

---

## Status — relaunching (Dec 2026)

Development paused after Sprint 1 (May 2026) and is restarting. See the [relaunch plan](docs/relaunch-plan.md).

| Area | Status |
|---|---|
| Research, linguistic spec, curriculum v0 | ✅ Done (221 words, 31 verbs, native-speaker reviewed) |
| Supabase schema + Units 1–3 seeded | ✅ Live |
| Sprint 1 SwiftUI PoC (auth, skill tree, multiple-choice lessons, FSRS, sync) | ✅ Runs on a Mac (simulator) with the seeded words |
| CI (content check + iOS build on GitHub's macOS runners) | 🆕 Added Dec 2026 |
| Platform: iOS-only SwiftUI vs cross-platform (Expo) | ❓ Open decision |
| Audio, full A1 curriculum, streaks | ⬜ Not started |

---

## Tech Stack

| Layer | Technology |
|---|---|
| Mobile | **SwiftUI** (iOS 17+, Swift 5.9) |
| Backend | **Supabase** (PostgreSQL + Auth + RLS) |
| State | **SwiftData + @Observable** |
| SRS algorithm | **FSRS v4** |
| Audio | **KurdishTTS.com API** (Sprint 2) |
| CI/CD | **GitHub Actions + Fastlane** (Sprint 2) |

---

## Getting Started

### Prerequisites
- macOS with Xcode 15+
- [XcodeGen](https://github.com/yonaskolb/XcodeGen): `brew install xcodegen`

### Clone and run (5 steps)

```bash
# 1. Clone
git clone https://github.com/Rlight21/kurdlingo.git
cd kurdlingo

# 2. Set up secrets (anon key is safe — connects to shared dev Supabase)
cp Kurdlingo/Config/Secrets.swift.example Kurdlingo/Config/Secrets.swift

# 3. Generate the Xcode project
cd Kurdlingo
xcodegen generate

# 4. Open in Xcode
open Kurdlingo.xcodeproj

# 5. Select iPhone 15 Pro simulator → Cmd+R
```

### Run tests

```
Cmd+U
```

### Using your own Supabase instance (optional)

```bash
# Apply the schema to your own Supabase project
supabase db push --db-url "postgresql://postgres:PASSWORD@db.YOUR_PROJECT.supabase.co:5432/postgres" \
  < supabase/migrations/001_initial_schema.sql

# Then update Kurdlingo/Config/Secrets.swift with your project's URL and anon key
```

---

## Kurmanji Language Notes

- **Script:** Latin-based (Hawar standard, 31 letters), left-to-right
- **Special characters:** ê (U+00EA), î (U+00EE), û (U+00FB), ç (U+00E7), ş (U+015F)
- **Input:** Character picker bar above keyboard — tap to insert special chars
- **Grammar:** SOV word order · ezafe construction · split ergativity (past transitive)
- **Dialect policy:** Hawar standard primary; both Kurmanji dialect variants accepted in app
- **Future:** Sorani (Arabic script, RTL) and Zazaki extensible in architecture

Full linguistic spec: [`docs/content/linguistic-spec.md`](docs/content/linguistic-spec.md)

---

## Repository Structure

```
kurdlingo/
├── Kurdlingo/               iOS app source (SwiftUI)
│   ├── Config/              Secrets.swift (gitignored), .example committed
│   ├── Data/Models/         SwiftData @Model definitions
│   ├── Data/Remote/         Supabase thin wrappers
│   ├── Features/Auth/       Login & registration
│   ├── Features/SkillTree/  Mountain trail skill tree
│   ├── Features/Lesson/     Lesson engine + Multiple Choice exercise
│   ├── Services/SRS/        FSRS v4 scheduler
│   ├── Services/Sync/       Offline-first dirty-flag sync to Supabase
│   ├── Shared/              Components, DTOs, navigation, extensions
│   └── project.yml          XcodeGen config
├── KurdlingoTests/          XCTest + XCUITest
├── data/processed/          Enriched vocabulary datasets (kaikki.org)
├── docs/
│   ├── architecture/        ADR, schema, SRS spec, PoC spec
│   ├── content/             Linguistic spec, curriculum v0
│   ├── design/              Mockups, exercise types, UI spec, gamification
│   ├── references/          Academic PDFs
│   └── SDLC-gaps.md         Live project status tracker
└── scripts/                 Data pipeline (verb extraction, kaikki parsing)
```

---

## Roadmap

- [x] Research phase — architecture, curriculum, linguistic spec
- [x] Supabase schema live (eu-central-1)
- [x] Sprint 1 — auth, FSRS, 1 lesson, skill tree, char picker *(code complete)*
- [x] Sprint 1 — build & smoke test on a Mac
- [ ] Relaunch — decide platform, get CI green, update content tooling
- [ ] Sprint 2 — audio (KurdishTTS), full A1 curriculum, streak system, Apple Sign-In
- [ ] Sprint 3 — closed beta with Kurdish diaspora community
- [ ] v1.0 — App Store launch

---

## Contributing

Contributions welcome — especially from:
- **Native Kurdish speakers** — linguistic validation, content review
- **Kurdish community members** — user research, beta testing
- **Swift/iOS developers** — once Sprint 1 build is verified

All linguistic content must be validated by a native Kurmanji speaker before entering the app.

---

## License

TBD
