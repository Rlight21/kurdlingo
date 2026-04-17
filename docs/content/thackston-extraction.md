# Thackston Grammar Extraction — For Linguistic Spec & Curriculum

> **Source:** W.M. Thackston, *Kurmanji Kurdish: A Reference Grammar with Selected Readings*
> **Purpose:** Pre-populate `linguistic-spec.md` and `curriculum-v0.md` verb stems
> **Status:** Extracted by Claude — **NEEDS NATIVE SPEAKER VALIDATION**

---

## 1. Present Stems for Curriculum Verbs (Unit 4)

From Thackston §13–§17. Infinitive → present stem mapping. The present stem is what gets the `di-` prefix in present tense and `bi-` in subjunctive.

| # | Infinitive | English | Present Stem | Irregular? | Source/Notes |
|---|---|---|---|---|---|
| 69 | bûn | to be | b- | YES | §11, §17: copulas are separate system |
| 70 | hebûn | to have/exist | heb- | YES | §12: no verb "to have" — uses existential |
| 71 | man | to stay/remain | mîn- | YES | known irregular |
| 72 | kirin | to do/make | k- | YES | §17: bike/bikin |
| 73 | hatin | to come | tê-/wer- | YES | §14: têm/teyî/tê; subjunctive: werim or bêm |
| 74 | çûn | to go | ç-/her- | YES | §14: diçim; subjunctive: biçim or herim |
| 75 | gotin | to say | bêj- | YES | known irregular present stem |
| 76 | axaftin | to speak | axiv- | — | §14: daxivim or diaxivim |
| 77 | dîtin | to see | bîn- | — | §14: dibînim |
| 78 | bihîstin | to hear | bihîs-/bihêz- | — | regular derivation |
| 79 | xwarin | to eat | xw- | YES | known irregular (short stem) |
| 80 | vexwarin | to drink | vexw- | YES | compound of xwarin |
| 81 | rabûn | to get up | ra-b- | — | compound: ra + bûn |
| 82 | rûniştin | to sit | rû-nê- | — | §15: rûdinêm |
| 83 | meşîn | to walk | meş- | — | §13: meşiyán (stress on final) |
| 84 | bezîn | to run | bez-/biz- | — | regular |
| 85 | ketin | to fall | kev- | — | regular derivation |
| 86 | dan | to give | d- | YES | §17: hildan uses hil-d- pattern |
| 87 | stendin | to take | stîn- | — | regular derivation |
| 88 | vekirin | to open | ve-k- | — | §15: compound of ve + kirin |
| 89 | girtin | to close/hold | gir- | — | §17: bígire |
| 90 | zanîn | to know (facts) | zan- | SEMI | §14: negative is ni- not na- (nizanim) |
| 91 | nasîn | to know (people) | nas- | — | regular |
| 92 | xwestin | to want | xwaz- | — | §16.2: dixwazim |
| 93 | hez kirin | to like/love | hez k- | — | open compound with kirin |
| 94 | hînbûn | to learn | hîn-b- | — | compound with bûn |
| 95 | xwendin | to read | xwîn- | — | dixwînim |
| 96 | nivîsîn | to write | nivîs- | — | regular |
| 97 | anîn | to bring | tîn- | YES | §14: tînim/tînî/tîne (like hatin, di- → t-) |
| 98 | firrîn | to fly | firr- | — | regular |

### Key Patterns (Thackston §13)
- Infinitives end in **-in, -în, -an, or -ûn** (stressed on final syllable)
- Past stem = infinitive minus the `-(i)n` ending
- Present stem is often different from past stem and must be memorized
- Two verbs where `di-` assimilates: **hatin** (di- → t-: têm) and **anîn** (di- → t-: tînim)
- Two verbs with `ni-` negation instead of `na-`: **zanîn** and **karîn**

---

## 2. Grammar Summary (for linguistic-spec.md §3)

### 2.1 Word Order (Thackston §14)
- **SOV** (Subject-Object-Verb) is standard
- Pronominal subjects are NOT optional — must be expressed
- Complements of motion verbs tend to follow the verb in oblique case

### 2.2 Noun System (Thackston §1–§6)

**Gender:** All nouns are masculine or feminine. Must be memorized. Rules of thumb:
- Male/female beings → corresponding gender
- Town/city/country names → feminine
- Abstract nouns ending in `-î` → feminine
- All infinitives used as nouns → feminine

**Case system (4 cases):**

| Case | Masc. Sg. | Fem. Sg. | Plural |
|---|---|---|---|
| Nominative | — | — | — |
| Construct | -ê | -a | -ên |
| Oblique | — | -ê | -an |
| Demonstrative Obl. | -î | -ê | -an |

**Indefinite:** suffix `-ek` (a man = mirovek, a woman = jinek)

**No articles** in Kurdish — definiteness from context.

### 2.3 Ezafe / Construct (Thackston §4–§5)

The **construct case** (izafe) links:
1. **Noun + Noun** (possessive): `gundên kurdan` = "villages of Kurds"
2. **Noun + Adjective**: `mirovê mezin` = "the big man"

Endings: masc sg. `-ê`, fem sg. `-a`, plural `-ên`

**Secondary construct extenders** (yê/ya/yên) used for:
- Multiple adjectives: `rojnameyeke kurdî ya rojane` = "a daily Kurdish newspaper"
- Adjective on first noun of noun-noun construct

### 2.4 Verb System (Thackston §11–§18)

**Two stems per verb:**
- **Present stem** → present tense (di-), subjunctive (bi-), imperative, future
- **Past stem** → simple past, past progressive, all past tenses

**Present tense formation:** `di-` + present stem + personal endings
- Consonant stems: -im, -î, -e, -in, -in, -in
- Vowel stems: -m, -yî, —, -n, -n, -n

**Ergativity (Thackston §18.2) — CRITICAL for exercise design:**
In the past tense of transitive verbs:
- Agent → **oblique case** (not nominative!)
- Patient → **nominative case** (not oblique!)
- Verb agrees with **patient**, not agent

| Tense | Agent case | Patient case | Verb agrees with |
|---|---|---|---|
| Present (transitive) | Nominative | Oblique | Agent |
| Past (transitive) | **Oblique** | **Nominative** | **Patient** |
| Past (intransitive) | Nominative | — | Subject |

Example:
- Present: `Ez te dibînim.` (I see you) — ez=nom, te=obl, verb agrees with ez
- Past: `Min tu dîtî.` (I saw you) — min=obl, tu=nom, verb agrees with tu

This is the #1 difficulty for learners and must be introduced carefully in exercises.

### 2.5 Copulas (Thackston §11)

Present copulas are **enclitics** (unstressed):

| Person | After consonant | After vowel |
|---|---|---|
| ez | -im | -me |
| tu | -î | -yî |
| ew | -e | -ye |
| em | -in | -ne |
| hun | -in | -ne |
| ew (pl.) | -in | -ne |

Example: `ez kurd im` = "I am Kurdish", `ew bi wî re ye` = "s/he is with him"

Negation: `ne` before complement (not before copula): `ez ne kurd im` = "I'm not Kurdish"

### 2.6 Possession (Thackston §12)

No verb "to have" — use existential `hebûn`:
- `Pirsiyareke min heye.` = "I have a question" (lit: "A question of mine exists")
- `Pênc zarokên wî hene.` = "He has five children"

---

## 3. Common Learner Errors (inferred from grammar)

1. **Ergativity confusion** — using nominative agent in past transitive ("Ez dît" instead of "Min dît")
2. **Construct case omission** — forgetting -ê/-a/-ên when linking nouns/adjectives
3. **Present stem guessing** — assuming present stem = past stem (e.g., *dikêtim instead of dikevim for ketin)
4. **Oblique pronoun confusion** — using ez/tu where min/te is needed (with prepositions, past transitive)
5. **Gender agreement in construct** — using -ê for feminine nouns or -a for masculine
6. **Copula placement** — not knowing postconsonantal vs postvocalic forms
7. **Irregular negation** — using na- with zanîn/karîn instead of ni-

---

## 4. Phonology Notes (Thackston §§ Phonology)

**Full alphabet (32 letters):**
A B C Ç D E Ê F G H I Î J K L M N O P Q R S Ş T U Û V W X Y Z

**Special characters for the app:**
| Char | Unicode | IPA | Notes |
|---|---|---|---|
| ç | U+00E7 | /tʃ/ | like English "ch" |
| ê | U+00EA | /eː/ | long e, like French "é" |
| î | U+00EE | /iː/ | long i, like English "ee" |
| û | U+00FB | /uː/ | long u, like English "oo" |
| ş | U+015F | /ʃ/ | like English "sh" |
| x | — | /x/ | like Scottish "loch" |
| q | — | /q/ | uvular stop (further back than k) |
| w | — | /w/ | like English "w" |

**Stress:** Generally on the last syllable of the root. Exceptions: vocative shifts stress to first syllable.

---

*All of the above requires native speaker validation before entering the app content pipeline.*
