# Kurdlingo Project Review & Critique

**Date:** 2026-04-18
**Reviewer:** Antigravity (Agentic AI)
**Scope:** Software Architecture, Curriculum, and Pedagogics

---

## 1. Executive Summary
Kurdlingo is an exceptionally well-thought-out language learning project. By targeting the Kurmanji Kurdish dialect for the diaspora, it fills a massive gap left by major platforms like Duolingo. The structural decisions made so far reflect a deep understanding of both modern mobile engineering (offline-first architecture, FSRS scheduling) and Kurmanji linguistic complexities (split ergativity, ezafe constructions, dialect differentiation).

However, while the foundation is robust, there are specific architectural bottlenecks (audio reliance) and pedagogical steep curves (ergativity and gender introduction) that need careful scaffolding as the project scales from MVP to production.

---

## 2. Software Architecture Review

### Pros & Strong Decisions
*   **iOS Native Pivot (ADR-011):** Moving from Flutter to SwiftUI/SwiftData was a highly strategic choice. Given the target demographic (Western diaspora, heavily iOS-oriented) and the need for tight hardware integration (audio, fluid animations, small binary sizes), going native eliminates cross-platform bridge overhead and delivers a premium "Apple-like" feel.
*   **Offline-First & FSRS v4 Integration:** Using an offline-first SQLite (now SwiftData) architecture with optimistic updates is a best practice. Spaced Repetition Systems (SRS) fail if users can't study on flights or subways. Integrating **FSRS v4** over the legacy SM-2 algorithm is a tremendous upgrade that will ensure better long-term retention.
*   **Supabase over Firebase:** For interconnected, relational review logs and user data, PostgreSQL (via Supabase) easily beats NoSQL solutions like Firestore. Built-in Row Level Security (RLS) handles correct data constraints cleanly.

### Critiques & Risks
*   **The KurdishTTS.com API Vulnerability:** Relying on a third-party, undocumented API for dynamic TTS audio is the project's **largest single point of failure**. 
    *   *Mitigation:* The plan to proxy and cache via Supabase Edge Functions is good, but the app must be architected to degrade gracefully (text-only mode) without throwing exceptions if the TTS provider goes down or changes pricing.
*   **Last-Write-Wins (LWW) Sync Conflict Resolution:** While LWW based on `updated_at` timestamps is simple and computationally lightweight, it is vulnerable to edge cases. For instance, if a user reviews cards offline on an iPad, and later reviews the *same* cards offline on an iPhone, the sync merge will overwrite one set of reviews entirely. 
    *   *Recommendation:* Since review logs are append-only, ensure *all* raw review logs are synced to the server, even if the aggregated `fsrs_states` table uses LWW. This preserves data for future parameter optimization.

---

## 3. Database Design & Sync Strategy Review

### Pros & Strong Decisions
*   **Clear Separation of Concerns:** Using 3 read-only, statically seeded content tables (`vocabulary_items`, `lesson_units`) and 4 RLS-protected user-data tables (`profiles`, `fsrs_cards`, `exercise_results`, `user_progress`) creates clean security boundaries.
*   **Append-Only Audit Log:** Making `exercise_results` an immutable, append-only table guarantees a true historical log of a user's learning path. This data is critical for calibrating and optimizing FSRS algorithm parameters in the future.
*   **Robust Data Integrity:** Utilizing Supabase Row Level Security (RLS) properly (e.g., restricting `INSERT`/`UPDATE` to `auth.uid()`) and using database triggers to auto-create `profiles` completely prevents client-side spoofing.
*   **Effective Indexing:** Implementing a GIN index on `vocabulary_items.tags` helps rapid vocabulary filtering, while the BTREE index on `(user_id, due_date)` in `fsrs_cards` flawlessly covers the primary application requirement: fetching the daily review queue.

### Critiques & Risks
*   **No Soft-Delete or Progress Reset:** The `DELETE` policy on user-data tables like `fsrs_cards` and `user_progress` is currently prohibited. While preserving data is good, users frequently want to "restart a course" or reset progress dynamically without having to delete their entire `auth.users` account. 
    *   *Recommendation:* Consider adding a safe RPC or edge function to cascade-clear a user's progress, or implement a soft-delete mechanism.
*   **Array Columns vs Bridging Tables:** `lesson_units` stores target words as a flat array `vocabulary_item_ids uuid[]`. This avoids a `JOIN` and speeds up MVP reads, but as the corpus grows and complex queries emerge (e.g., "Which units teach word X to calculate review overlaps?"), standard bridging tables are much more flexible and scalable than PostgreSQL array searches.
*   **Sync Logic Race Conditions:** The decision to update `total_xp` and `streak_count` in the `profiles` table alongside individual `exercise_results` implies denormalized gamification state. If the offline synchronizer fires these off as separate API calls rather than a unified transaction, they could drift apart on network failure.
    *   *Recommendation:* Ensure the synchronization engine pushes data up using a single PostgreSQL RPC/Function call that writes the `exercise_results` and atomically updates the `profiles.total_xp` to prevent drift.

---

## 4. Curriculum Analysis

### Pros & Strong Decisions
*   **Intelligent Grammar Sequencing:** The curriculum order demonstrates a profound understanding of Kurmanji's difficulty curve for English speakers. Delaying **Past-tense Transitive Ergativity** until Stage 6 is mathematically logical—learners must internalize standard Subject-Verb agreement in the present tense before having the structure inverted on them (where the subject goes oblique and the verb agrees with the object).
*   **Diaspora-First Content:** Incorporating cultural anchors like *Gotinên Pêşiyan* (proverbs) is a brilliant way to engage heritage learners. It shifts the app from being a sterile "tourist phrasebook" to a cultural preservation tool.

### Critiques & Risks
*   **Vocabulary Volume (A1 sizing):** The current skeletal curriculum sits at ~200 words. A standard CEFR A1 curriculum requires roughly 500-1000 active vocabulary words. While 200 is acceptable for a Sprint 1 PoC, the lexical depth needs massive expansion to retain users beyond the first two weeks.
*   **Early Gender Introduction (Unit 1/2):** Kurmanji noun gender (Masculine/Feminine) is introduced at step 2. Unlike Romance languages where gender often has reliable suffix rules (e.g., Spanish *-o* vs *-a*), Kurmanji gender is highly lexical and must be memorized per word (*av* is feminine, *nan* is masculine). 
    *   *Recommendation:* Do not teach gender as abstract rules. Teach it explicitly in conjunction with the *ezafe* (*nana gerim*, *ava sar*), so the learner memorizes the word in context.

---

## 5. Pedagogics & Exercise Design

### Pros & Strong Decisions
*   **Kurmanji-Specific Drill Types:** The pedagogical design shines in its specialized exercises. Specifically:
    1.  **Ezafe Construction Drills:** Treating the ezafe (*-a / -ê / -ên*) as a core mechanical drill is essential.
    2.  **Verb Root Identification:** Addressing the present/past stem dichotomy directly.
    3.  **Dialect Awareness:** Actively teaching the difference between Kurmanji and Sorani words prevents the common diaspora confusion.
*   **Keyboard & Input UX:** The character picker bar (for `ê, î, û, ç, ş`) is a proven UX pattern borrowed from Duolingo. It prevents the friction of forcing users to download third-party keyboards.

### Critiques & Risks
*   **Spelling Normalization Stringency:** Diaspora learners will frequently type `c` instead of `ç`, or `i` instead of `î`. If the app's validator uses strict equality (`==`), users will fail constantly and churn.
    *   *Recommendation:* The ADR addresses using `KurdishHunspell` and KLPT for normalization via an Edge Function. This is vital. The frontend must implement a Levenshtein distance tolerance (distance of 1-2) specifically for diacritics, grading "i" instead of "î" as a "Typo" (yellow highlight, still marked correct), rather than a failure (red).
*   **Avoiding Immediate Free Typing:** The choice to delay "Free Typing Translation" until the A2 level is excellent. A1 learners confronted with a blank text box, SOV word order, and special characters will experience high cognitive overload. Translating via the "Word Bank" maintains the cognitive demand of syntax assembly without the frustration of orthography. 

---

---

## 6. Vibe-Coding Risks & Mitigation Strategy

Currently, the project is structured to have an AI "Staff Manager" (Claude) delegate implementation directly to sub-agents (DeepSeek, Qwen, etc.). While this "vibe-coding" approach is fantastic for rapid prototyping and generating boilerplate, it becomes a liability when shipping production apps to actual users.

### The Dangers of AI "Having Charge of Everything"
*   **Security & RLS Vulnerabilities:** AI tools are notorious for prioritizing "functioning code" over "secure code." If Claude generates the Supabase queries and RLS policies on the fly without heavy developer scrutiny, a loophole could allow users to edit or access others' profiles.
*   **Architectural Spaghettification:** Sub-agents often lack global context. An AI assigned to build an exercise screen might write perfectly good SwiftUI, but tightly couple the API calls inside the view rather than in a dedicated ViewModel or repository layer. Over time, this leads to an unmaintainable, brittle codebase where fixing a typo breaks the sync logic.
*   **State Management Nightmares:** Native state management (`@Observable`, `@Environment`) has incredibly subtle memory leak and redraw performance implications. A hallucinated or misunderstood state injection by an AI can lead to an app that freezes, drains battery, or drops network requests silently.
*   **The "Black Box" Maintenance Trap:** If Claude writes an entire SQLite data sync layer and it behaves weirdly under poor network conditions, debugging it will be nearly impossible because you (the developer) didn't build the mental model to understand *why* the bug is happening. 

### Recommendations for Fixing This & Taking Over
To transition from an AI-driven prototype to a maintainable product, you must pivot from "AI as the Developer" to "AI as the Junior Assistant." 

1. **Establish the "Human-in-the-Loop" Review Checkpoints:** 
   * Stop allowing Claude to commit straight to `main`. Force all agent-written code to be outputted as Pull Requests. 
   * Refuse to merge any PR unless you understand exactly what every line of Swift or SQL does. If you don't understand it, make the AI explain it line-by-line.
2. **Take Ownership of the Domain Layer First:**
   * The most critical parts of this app are the database schema, the FSRS algorithm implementation, and the offline sync manager. **You** should take over ownership of these immediately. Instruct Claude to write unit tests for these layers, but you should guide the actual architecture. 
   * Let the AI continue "vibe-coding" the repetitive UI screens (buttons, animations, styling) where a mistake is just cosmetic.
3. **Use AI for Validation, not Creation:**
   * Flip the dynamic. Instead of saying, "Claude, build the login screen," say, "Claude, here is the basic structure of the login screen I wrote. Refactor it to apply standard Apple UI guidelines and add error handling for Supabase edge cases."
4. **Sunset the Sub-Agent Model Before V1 Launch:**
   * The complex Multi-Agent system (Haiku -> DeepSeek -> Qwen) defined in `CLAUDE.md` is too chaotic for stabilizing a production app. Once MVP Sprint 1 is complete, retire the sub-agents. Consolidate down to pair programming with a single context-aware model (like myself or Claude) directly in your IDE to handle bug fixes and feature iteration.

---

## Conclusion
Kurdlingo is a masterclass in highly-targeted ed-tech design. The architectural constraints and linguistic realities have been balanced well. To ensure a successful Sprint 1/PoC, the team should execute the core FSRS/SwiftData sync flawlessly, ensure the UI is extremely tolerant of typing diacritics, slowly migrate away from autonomous "vibe-coding" toward human-guided development, and heavily rely on native speaker recordings over TTS to establish trust with the native diaspora community.
