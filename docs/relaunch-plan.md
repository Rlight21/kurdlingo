# Kurdlingo relaunch plan (Dec 2026)

## Where things stand
- Sprint 1 SwiftUI PoC (~2,400 lines with tests) runs on a Mac and works with the seeded words. The last commit was 4 May 2026.
- Supabase is live with Units 1–3 (82 words in the seed JSON). The curriculum (221 words, 31 verbs) and verb paradigm data are in the repo.
- No secrets in git history: only the public anon key, which is meant to be public.
- As of this plan, CI checks the content on every pull request and tries an iOS build and test run on GitHub's macOS runners. Those runners are free for this public repo.

## The market has moved
Competitor notes from the Dec 2026 catch-up (not re-verified here): Bimus (200,000+ learners), ZimanGo, LearnKurdi (55 lessons; iOS, Android and web), Dialect (native audio plus spaced repetition), Dialect Atlas. Duolingo still has no Kurdish. "First decent Kurmanji app" is no longer enough. Kurdlingo needs a reason to exist that the others don't have.

## Differentiators, in order of leverage
1. **Conjugation drills generated from `data/processed/verb_paradigms.json`.** This data is already in the repo, and verb morphology (stems, split ergativity) is where learners struggle. It's the cheapest strong differentiator.
2. **Heritage-learner placement.** Learners who understand speech but can't read or write skip ahead through a short placement test. This fits the primary persona in `docs/research/competitive-analysis.md`.
3. **Interface in Turkish, German and Swedish** as well as English, to match where the diaspora lives. The work is mostly string tables.
4. **AI conversation partner limited to validated vocabulary.** This is high value but high risk: it needs guardrails and native review of its output. Prototype it only after 1–3 are done.
5. **Pronunciation feedback.** This needs good audio first. Park it until native recordings exist.

## Decision needed: platform
| | Stay iOS-only SwiftUI | Rebuild in Expo / React Native |
|---|---|---|
| Reach | iPhone only | iOS, Android and web from one codebase |
| Dev machine | Needs a Mac for real development. CI can compile, but you can't run it locally | Works on this Linux machine; test on a phone with Expo Go |
| Existing code | Keep ~2,000 lines of working code | Rewrite them: about 1–2 weeks for the same feature set. Supabase schema, content JSON and specs carry over unchanged |
| Competitors | LearnKurdi already covers all three platforms | Matches them |

**Recommendation: Expo.** There's no Mac, much of the Kurmanji-speaking audience uses Android, and a web version makes sharing easy. The cost is real: the Swift app already works, so switching means rebuilding working features. Expo still wins if Android and web reach matter more than the 1–2 weeks of rework; if iPhone-first is enough for the beta, staying on SwiftUI is a reasonable choice.

## Stack changes (apply on either platform)
- Keep Supabase and JSON content in the repo.
- Replace the hand-written FSRS v4 with a maintained FSRS-5/6 library (`ts-fsrs` on Expo, or a Swift port).
- Audio: record the ~200 core words natively first. Compare two or three TTS or voice-cloning tools on a 20-word sample before choosing one. Don't commit to KurdishTTS.com up front.
- Tooling: Claude Code only. `CLAUDE.md` has been rewritten to match.

## Next steps
1. ~~Rewrite `CLAUDE.md` and the README status; add CI~~ (this PR).
2. Delete the 9 old remote branches. All are fully merged into `main`.
3. Protect `main`: require a pull request and the **Content check** status check.
4. Get the iOS CI job green, then make the platform decision.
5. If Expo: scaffold the app, then port auth, the skill tree, multiple-choice lessons and sync against the existing Supabase schema.
6. Build the conjugation drill (differentiator 1) as the first new feature.
7. Record core-word audio; run the TTS comparison.
8. Closed beta with 10–20 diaspora learners, including some heritage learners, to test placement.
