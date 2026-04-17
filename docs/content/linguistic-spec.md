# Kurmanji Linguistic Specification

> **Owner:** Native Kurmanji speaker (developer)
> **Status:** ALPHABET FILLED — remaining sections awaiting native speaker input
> **Informed by:** ku.wikipedia.org/wiki/Alfabeya_kurdî_ya_latînî + user-confirmed 31-letter standard

---

## 1. Alphabet & Special Characters

### Standard Kurmanji Alphabet (Hawar, 31 letters)

The alphabet the developer was taught. These are the only letters used in the app.

| # | Upper | Lower | Unicode | IPA | Mînan (Examples) |
|---|---|---|---|---|---|
| 1 | A | a | U+0041 / U+0061 | /ɑː/ | Agir, xanî |
| 2 | B | b | U+0042 / U+0062 | /b/ | Bajar, rabû |
| 3 | C | c | U+0043 / U+0063 | /d͡ʒ/ | Cil, armanc |
| 4 | Ç | ç | U+00C7 / U+00E7 | /t͡ʃ/ | Çar, keç |
| 5 | D | d | U+0044 / U+0064 | /d/ | Derî, azad |
| 6 | E | e | U+0045 / U+0065 | /ɛ/ | Endam, ode |
| 7 | Ê | ê | U+00CA / U+00EA | /eː/ | Êş, kêm |
| 8 | F | f | U+0046 / U+0066 | /f/ | Ferman, berf |
| 9 | G | g | U+0047 / U+0067 | /g/ | Genim, dereng |
| 10 | H | h | U+0048 / U+0068 | /h/ | Heyv, reh |
| 11 | I | i | U+0049 / U+0069 | /ɪ/ | Işkestin, zivistan |
| 12 | Î | î | U+00CE / U+00EE | /iː/ | Îro, nîv |
| 13 | J | j | U+004A / U+006A | /ʒ/ | Jiyan, roj |
| 14 | K | k | U+004B / U+006B | /k/ | Kom, yek |
| 15 | L | l | U+004C / U+006C | /l/ | Lal, piyal |
| 16 | M | m | U+004D / U+006D | /m/ | Mal, cam |
| 17 | N | n | U+004E / U+006E | /n/ | Nan |
| 18 | O | o | U+004F / U+006F | /oː/ | Ode, roj |
| 19 | P | p | U+0050 / U+0070 | /p/ | Pere, tîp |
| 20 | Q | q | U+0051 / U+0071 | /q/ | Qelew, beq |
| 21 | R | r | U+0052 / U+0072 | /ɾ/ | Rezber, kar |
| 22 | S | s | U+0053 / U+0073 | /s/ | Sar, spas |
| 23 | Ş | ş | U+015E / U+015F | /ʃ/ | Şivan, baş |
| 24 | T | t | U+0054 / U+0074 | /t/ | Tirî, mast |
| 25 | U | u | U+0055 / U+0075 | /ʊ/ | Guh |
| 26 | Û | û | U+00DB / U+00FB | /uː/ | Ûr, bûz |
| 27 | V | v | U+0056 / U+0076 | /v/ | Vegerîn, av |
| 28 | W | w | U+0057 / U+0077 | /w/ | Welat, xwendin |
| 29 | X | x | U+0058 / U+0078 | /x/ | Xweş, bext |
| 30 | Y | y | U+0059 / U+0079 | /j/ | Yar, jiyan |
| 31 | Z | z | U+005A / U+007A | /z/ | Ziman, mezin |

### Special Characters for Keyboard Picker
These 5 characters are unavailable on standard Latin keyboards and need the in-app character picker bar:

| Character | Unicode | IPA | Key in app |
|---|---|---|---|
| ê | U+00EA | /eː/ | tap-hold E or picker bar |
| î | U+00EE | /iː/ | tap-hold I or picker bar |
| û | U+00FB | /uː/ | tap-hold U or picker bar |
| ç | U+00E7 | /t͡ʃ/ | tap-hold C or picker bar |
| ş | U+015F | /ʃ/ | tap-hold S or picker bar |

### Out-of-Scope Letters (dialect-specific, not used in app)
| Letter | Dialect | IPA |
|---|---|---|
| Đ / đ | Hewramî | /d̪/ |
| Ḧ / ḧ | dialectal H variant | /ħ/ |
| Ň / ň | Hewramî | /ŋ/ |
| Ř / ř | dialectal R variant | /r/ |
| Ü / ü | Kelhûrî | /ʉː/ |
| Ẍ / ẍ | dialectal X variant | /ɣ/ |

---

## 2. Phoneme Inventory

> Source: Haig (2018) *Northern Kurdish (Kurmanjî)*, Ch. 2.3 — Universität Bamberg

### Vowels (8 phonemes)

Kurmanji has a **tense/lax** distinction, not a long/short one. Tense vowels are typically phonetically long in open syllables, but vowel length is **not phonemically distinctive** on its own.

| Phoneme | Orthography | Class | Example | Gloss |
|---|---|---|---|---|
| /a/ | a | Tense | *agir* /aːgɨr/ | fire |
| /eː/ | ê | Tense | *êvar* /eːvar/ | evening |
| /iː/ | î | Tense | *tarî* /tariː/ | darkness |
| /oː/ | o | Tense | *zozan* /zoːzan/ | alpine meadow |
| /uː/ | û | Tense | *bûk* /buːk/ | bride |
| /æ/ | e | Lax | *dest* /dæst/ | hand |
| /ʊ/ | u | Lax | *guh* /gʊh/ | ear |
| /ɨ/ | i | Lax (central) | *dil* /dɨl/ | heart |

> **Note on /ɨ/:** Two sources — **lexical** (stressed, in word stems: *mij* /mɨʒ/ "fog") and **epenthetic** (breaks consonant clusters, unstressed). Both written as `i` in standard orthography.

### Consonants

| | Bilabial | Lab-Dent | Dental/Alv | Post-Alv | Velar | Uvular | Pharyngeal | Glottal |
|---|---|---|---|---|---|---|---|---|
| **Plosive** | pʰ p b | | tʰ t d | | kʰ k g | q | | ʔ |
| **Affricate** | | | | ʧʰ ʧ ʤ | | | | |
| **Fricative** | | v f | | ʃ ʒ | x ɣ | ʁ | ħ ʕ | h |
| **Nasal** | m | | n | | ŋ | | | |
| **Trill** | | | r | | | | | |
| **Flap** | | | ɾ | | | | | |
| **Approximant** | | | | | w | | | |
| **Lateral** | | | l (ɫ) | | | | | |

### Key phonological features

**1. Three-way stop contrast** (aspirated / unaspirated / voiced) — likely from Armenian contact:
```
pʰor  "hair"   |  poz  "nose"   |  boz  "grey-white"
kʰar  "work"   |  kal  "old man"|  gav  "step"
tʰæv  "together"|  tævɨr "hoe"  |  dæv  "mouth"
ʧʰɨma "why"   |  ʧæm  "stream" |  ʤæm  "beside"
```

**2. Trill /r/ vs. Flap /ɾ/** — not always predictable, but word-initial `r` is always trill:
```
/pɨr/  "much"  vs  /pɨɾ/  "bridge"
/kær/  "deaf"  vs  /kʰæɾ/ "donkey"
```

**3. Pharyngeals /ħ/ and /ʕ/** — controversial, cross-dialectal variation. Mainly in Semitic loanwords, but spread to some native vocabulary (e.g. *heft* "seven" has /ħ/ in most dialects). May be realized as glottal stops with retracted tongue root. Pharyngealization can spread over an entire syllable.

**4. Stem-vowel raising** — in many dialects, open non-rounded vowels /a, æ/ in **stressed** syllables raise to /eː/ in the oblique case.

### Orthography → Phoneme Quick Reference

| Letter | Phoneme | Notes |
|---|---|---|
| a | /aː/ | tense |
| e | /æ/ | lax — NOT the same as ê! |
| ê | /eː/ | tense |
| i | /ɨ/ | lax central — NOT the same as î! |
| î | /iː/ | tense |
| o | /oː/ | tense |
| u | /ʊ/ | lax |
| û | /uː/ | tense |
| c | /d͡ʒ/ | |
| ç | /t͡ʃ/ | |
| j | /ʒ/ | |
| ş | /ʃ/ | |
| x | /x/ | velar fricative (not English "x") |
| q | /q/ | uvular stop |
| r | /r/ or /ɾ/ | trill word-initially, varies elsewhere |

### App implications
- **i vs î** and **e vs ê** are the most common learner errors — different phonemes, different spellings
- Three-way stop contrast: the app's TTS must use a Kurmanji-native voice to render aspiration correctly
- Pharyngeals: KurdishTTS.com should handle these; native speaker validates output
- /ɨ/ (written `i`) is the trickiest vowel for non-native learners — epenthetic vs lexical distinction rarely taught explicitly at A1

---

## 3. Grammar Summary (for exercise design)

*Sources: Haig (2018), Thackston (2006), Baran Rizgar, Kurmanji Kurdish For Beginners, Kurdish Grammar Wikipedia — all via NotebookLM*

### 3.1 Word Order

**Basic order: SOV** (Subject – Object – Verb)
```
Ez xwendekar im.       → I am a student.   (S + predicate + copula)
Ew sêv dixwe.          → He eats an apple. (S + O + V)
```

**Exceptions:**
- **Motion/transfer verbs:** destination goes *after* the verb → `Ez diçim malê` (I go home)
- **Pragmatic fronting:** direct objects can move before the subject for emphasis
- **Noun phrases:** head-initial — modifiers follow the noun they modify (via ezafe)

**Questions:**
- Intonation only (stress on penultimate syllable): `Ew sêv e?` → *Is that an apple?*
- Interrogative particles at sentence start: `Ma`, `Gelo`, `Qey` → yes/no questions
- Question words (`çi`, `kî`, `çawa`, `kengî`…) placed directly before the verb

**Negation:**
- Present indicative: replace `di-` with `na-` → `diçim` → `naçim`
- Subjunctive/past: use `ne-` → `bimeşe` → `nemeşe`
- Exception: `zanîn` and `karîn` use `ni-` → `nizanim`, `nikarin`
- Compound verbs: negation tucks between preverb and stem → `vedike` → `venake`
- Copula negation: `ne` goes before the complement → `Ez ne nexweş im` (I am not sick)

---

### 3.2 Noun System

**Gender:** Every noun is masculine or feminine. Must be memorized for inanimate nouns.
- **Always feminine:** nouns ending in `-î`, verbal infinitives used as nouns, place names, abstract nouns
- **Default in Turkey dialects:** feminine for loanwords; Badinani: masculine default

**Definiteness:** No definite article. Bare noun = definite or generic by context.
- Indefinite singular: add `-ek` (or `-yek` after vowel) → `hesp-ek` (a horse)
- Indefinite plural: `hin` + noun (or suffix `-in/-yin` in Mardin dialect)

**Cases — Direct vs. Oblique:**

| | Masc. Sg. | Fem. Sg. | Plural (both genders) |
|---|---|---|---|
| **Direct** | bare: `gund` | bare: `jin` | bare (same as sg.) |
| **Oblique** | `-î` (often dropped): `gundî` | `-ê`: `jinê` | `-an`: `gundan` |
| **Indef. Oblique** | `-ekî`: `gundekî` | `-ekê`: `jinekê` | — |

> Plural nouns do NOT change in direct case — plurality shown by verb agreement only.
> Stem-vowel raising: stressed /a/ → /eː/ in oblique in many dialects: `nan` → `nên`, `bajar` → `bajêr`

**When oblique case is used:**
1. Direct object of present-tense transitive verb
2. Goal/recipient after motion/transfer verb
3. Complement of any preposition
4. Possessor in an ezafe construction
5. **Subject of past-tense transitive verb** ← ergativity

---

### 3.3 Verb System

**Two stems per verb:**
- **Past stem:** drop `-in` / `-n` from infinitive → `kirin`→`kir`, `dîtin`→`dît`, `hatin`→`hat`
- **Present stem:** from imperative: drop `bi-` and `-e` → `bike`→`k`, `bimeşe`→`meş` (many irregular)

**Present tense:** `di-` + present stem + personal ending

| Person | Ending | kirin | şûştin (stem ends in vowel) |
|---|---|---|---|
| Ez | -im / -m | dikim | dişom |
| Tu | -î / -yî | dikî | dişoyî |
| Ew | -e / -∅ | dike | dişo |
| Em/Hûn/Ew | -in / -n | dikin | dişon |

**Subjunctive:** replace `di-` with `bi-` (same endings) → used after `xwestin`, `karîn`, `da ku`
- Negation: `ne-` → `nekim`, `nekî`…

**Imperative:** `bi-` + present stem + `-e` (sg.) / `-in` (pl.)
- Compound verbs: preverb replaces `bi-` → `rabûn`→`rabe!` / `rabin!`
- Negative: replace `bi-` with `ne-` → `nemeşe!`

**Future:** `dê` before subjunctive → `Ez dê biçim` (I will go)

**Past intransitive:** past stem + personal endings; subject = direct case; verb agrees with subject
```
Ez hat-im  /  Tu hat-î  /  Ew hat  /  Em hat-in
```

**Past transitive — ERGATIVITY** (most important / hardest feature):
- Subject → **oblique case**; Object → **direct case**; Verb agrees with **object**

```
Min ew dît.        I saw him/her.   (min=OBL, ew=DIR, dît=3sg)
Min ew dîtin.      I saw them.      (min=OBL, ew=DIR, dîtin=3pl)
Wî çîrok xwendin.  He read stories. (wî=OBL, çîrok=DIR, xwendin=3pl)
```

**Key irregular present stems:**

| Infinitive | Present stem | Example |
|---|---|---|
| hatin | ê- | têm/têyî/tê/tên |
| çûn | ç- | diçim |
| anîn | în- | tînim |
| dîtin | bîn- | dibînim |
| gotin | bêj- | dibêjim |
| xwestin | xwaz- | dixwazim |
| bihîstin | bîz- | dibîzim |

---

### 3.4 Ezafe Construction

> Source: Gündoğdu (2023) *Ezafe in Northern Kurdish*; FULLTEXT01; Gündoğdu (2023) *Nominal Linkers in Northern Kurdish*

The **ezafe** (from Arabic *iḍāfa*, "addition") is a suffix attached to the **head noun** that links it to any post-nominal modifier. Kurmanji noun phrases are **head-initial**, so the head noun always comes first, followed by the ezafe, followed by the modifier.

#### Forms (definite)

| Gender / Number | Ezafe | Example |
|---|---|---|
| Masculine singular | **-ê** (or **-yê** after vowel) | *dest-ê* (the hand of…) |
| Feminine singular | **-a** (or **-ya** after vowel) | *mal-a* (the house of…) |
| Plural (both genders) | **-ên** (or **-yên** after vowel) | *çav-ên* (the eyes of…) |

#### Forms (indefinite — suffix *-ek* precedes the ezafe vowel)

| Gender / Number | Ezafe | Example |
|---|---|---|
| Masculine singular | **-ekî** | *mal-ekî mezin* (a big house) |
| Feminine singular | **-eke** / **-ekê** | *pişîk-eke reş* (a black cat) |
| Plural | **-(i)ne** | *şev-ine tarî* (dark nights) |

> **Dialect note:** In some dialects (Muş, Diyarbakır) the gender distinction is being reduced — feminine indefinite *-ekê* is often replaced by masculine *-ekî*.

#### Key rule: adjectives vs. nouns/possessors
- **Adjectives** → linked with ezafe, but adjective itself stays **bare** (uninflected)
- **Nouns and possessors** → linked with ezafe, and the modifier takes the **oblique case**

#### Use cases with examples

**1. Possession**
```
dest-ê min          → my hand        (dest M → -ê; min = oblique 1sg)
pişîk-a Rojbîn-ê   → Rojbin's cat   (pişîk F → -a; Rojbîn → oblique -ê)
kur-ên we           → your sons      (kur PL → -ên; we = oblique 2pl)
```

**2. Adjective + noun**
```
nan-ê kartî         → stale bread    (nan M → -ê; kartî bare)
mal-a mezin         → the big house  (mal F → -a; mezin bare)
nan-ên hişk         → dry bread (pl) (nan PL → -ên; hişk bare)
```

**3. Compound / attributive nouns** (modifier noun goes oblique)
```
nan-ê tendûr-ê      → tandoori bread      (tendûr → oblique)
cejn-a Newroz-ê     → the Newroz festival (Newroz → oblique)
goşt-ê mirîşk-an   → chicken meat        (mirîşk → oblique plural)
```

**4. Event nominals** (action-as-noun; ezafe obligatory)
```
xirabkirin-a bajêr          → the destruction of the city
çareserî-ya vê pirsgirek-ê  → the solution of this problem
revîn-a ji girtîgeh-ê       → escaping from the prison
```

**5. Chain ezafe** (multiple modifiers — first gets primary form, rest get secondary form)
```
ev her sê pişîk-ên wî yên reş ên li mal-ê
→ each of these three black cats of his at home
```

#### Exercise design implications
- **Beginner exercises (A1):** possession with pronouns (*dest-ê min*, *mal-a te*) and simple adj+noun (*kur-ê mezin*)
- **Intermediate (A2):** compound nouns, noun possessors in oblique
- **Advanced (B1+):** chain ezafe, event nominals
- The gender of the head noun must be stored per-word in the database — it determines which ezafe form to use
- Adjective exercises: learner must choose correct ezafe (-ê/-a/-ên) based on noun gender

---

## 4. Common Learner Errors

> Sources: Mahalingappa (2009) UT Austin; Atlamaz (2021) Bogazici HLS2; Haig (2018); Kurmanji Kurdish For Beginners (Baran Rizgar); NotebookLM synthesis
> 🔲 **Native speaker to verify, add, or reorder based on experience**

### Error 1 — Split ergativity (past transitive case flip)
**The hardest feature.** In past transitive sentences the subject goes oblique and the verb agrees with the object — the opposite of present tense and the opposite of English/Turkish/Arabic.

```
WRONG: Ez ew dîtim.    (treating past like present — subject stays direct)
RIGHT: Min ew dît.     (subject oblique, verb agrees with 3sg object)

WRONG: Min ew dîtim.   (verb agrees with subject "I" instead of object)
RIGHT: Min ew dît.     (3sg ending because object is 3sg)
```

**Research finding:** Even native Kurdish children aged 3;6–4;3 systematically overgeneralise oblique to *both* subject and object (`obl-obl`) before mastering the correct split (Mahalingappa 2009). Heritage learners in Turkish-speaking environments often lose ergative marking entirely, defaulting to accusative alignment under Turkish influence (Atlamaz 2021).

**App implication:** Introduce ergativity late (Grammar Step 6 per curriculum). Explicitly contrast with present tense. Design dedicated exercises that isolate the pattern.

---

### Error 2 — Present stem irregularity
**Explicitly flagged as "the main difficulty"** in Baran Rizgar's textbook. Present stems cannot be predicted from the infinitive for most high-frequency verbs — they must be memorized.

```
dîtin  → bîn-   (dibînim, NOT *didîtim)
gotin  → bêj-   (dibêjim, NOT *digotim)
hatin  → ê-     (têm, NOT *dihatim)
anîn   → în-    (tînim, NOT *dianînim)
xwestin → xwaz- (dixwazim)
```

**App implication:** Every verb card must show both infinitive AND present stem. Spaced repetition on stem recall separately from meaning.

---

### Error 3 — Gender assignment for inanimate nouns
Gender is arbitrary for objects and must be memorized word-by-word. Getting gender wrong cascades into wrong ezafe form AND wrong oblique ending:

```
çav (eye) → MASCULINE → çavê min (my eye), çavî dibînim (I see the eye)
mal (house) → FEMININE → mala min (my house), malê dibînim (I see the house)
```

**App implication:** Gender must be stored per word in the database and shown on every noun card. Never teach a noun without its gender.

---

### Error 4 — Ezafe form selection (gender-driven)
Learners pick the wrong ezafe vowel because they don't know the noun's gender.

```
WRONG: mal-ê mezin   (masculine ezafe on feminine noun)
RIGHT: mal-a mezin   (feminine: -a)

WRONG: kur-a min     (feminine ezafe on masculine noun)
RIGHT: kur-ê min     (masculine: -ê)

PLURAL: always -ên regardless of gender → çav-ên min, mal-ên min
```

---

### Error 5 — i vs î and e vs ê confusion
Two pairs of letters that look similar but are completely different phonemes and different words:

| Written | Phoneme | Example |
|---|---|---|
| i | /ɨ/ (lax, central) | *dil* /dɨl/ (heart) |
| î | /iː/ (tense, long) | *dîk* /diːk/ (rooster) |
| e | /æ/ (lax) | *dest* /dæst/ (hand) |
| ê | /eː/ (tense, long) | *êvar* /eːvar/ (evening) |

Conflating these changes word meaning. Especially problematic in typing exercises.

**App implication:** Character picker bar is essential. Dedicated pronunciation exercises on these pairs early.

---

### Error 6 — Circumpositions (`bi...re`, `ji...re`, `di...de`)
Unlike simple prepositions, Kurmanji uses circumpositions — a preposition before the noun AND a particle after it. Learners either drop the second particle or use the wrong one.

```
WRONG: di mal de    (noun not in oblique)
RIGHT: di malê de   (in the house) — noun must go oblique inside circumposition

WRONG: ji îro       (missing final particle)
RIGHT: ji îro ve    (from today onwards)
```

Three particles: `de` (stationary position), `re` (togetherness/direction), `ve` (moving away). Highly dialectal.

> ✅ Examples confirmed by native speaker.

---

### Error 7 — Aspirated consonants
The three-way stop contrast (pʰ/p/b, tʰ/t/d, kʰ/k/g, ʧʰ/ʧ/ʤ) is nearly invisible to English/Turkish/Arabic speakers but changes word meaning:

```
pʰor (hair) ≠ poz (nose) ≠ boz (grey)
tʰæv (together) ≠ tævɨr (hoe) ≠ dæv (mouth)
```

**Research note:** Baran Rizgar explicitly tells learners these are "difficult to perceive" and can be deferred — beginners will still be understood. TTS and native recordings are the main teaching tool here.

---

### Error 8 — Masculine singular oblique dropping
Written Kurmanji marks masculine singular oblique with `-î` (`gundî`, `mêrî`) but in most spoken dialects this suffix is dropped or replaced by stem-vowel raising (`bajar` → `bajêr`). Learners either:
- Always drop it (hypocorrection from speech)
- Always add it where it's not needed

**Rule of thumb:** `-î` is consistently applied when the noun has a demonstrative or indefinite suffix: `vî gundî`, `gundekî` — always present. Bare masculine noun oblique: variable by dialect.

---

## 5. Dialect Notes

### Target dialect: Hawar standard Kurmanji

The app teaches **Hawar** — the standardised Latin-script Kurmanji orthography developed by Jeladet Ali Bedirkhan (1930s). This is not a regional dialect choice; it is a deliberate decision to **unite Kurdish speakers** across Turkey, Syria, and the diaspora under a shared written standard.

> **v0 scope:** Badinani (northern Iraq Kurmanji) is **out of scope** for v0. It has distinct vocabulary, a masculine gender default for inanimates, and is often written in Arabic script. It may be considered in a future version.

Learners from any Kurmanji-speaking region should recognise what the app teaches, even if their home dialect sounds slightly different. Regional variants are noted below so the app can acknowledge them without teaching them.

---

### What differs by region — for native speaker to fill in

> 🔲 **Please add what you know from experience:**

**Vocabulary variants** — words in the curriculum that differ across regions:

| Hawar (app) | Variant | Region | Notes |
|---|---|---|---|
| | | | |

**Pronunciation variants** — sounds that shift by region:

| Feature | Hawar/standard | Regional variant | Where |
|---|---|---|---|
| Ergativity | Full split ergative | Weakened/accusative | Turkey dialects, Turkish contact |
| | | | |

**Spelling variants learners will encounter in the wild:**

**Policy: the spelling with the most documentation on ku.wiktionary.org is the primary/accepted spelling.** This is an objective, verifiable rule that doesn't depend on regional preference.

| App spelling (primary) | Alternate | ku.wiktionary status | Notes |
|---|---|---|---|
| Axiftin | Axaftin | axiftin has full conjugation table | Confirmed primary |
| Firîn | Firrîn | firîn has full conjugation table | Confirmed primary |
| | | | |

> 🔲 **Native speaker: add any other variant pairs you know of. Verify against ku.wiktionary.**

---

### Dialect vocabulary policy

**Both Hawar and regional variants are accepted — Hawar is always primary.**

| Rule | Detail |
|---|---|
| **Primary answer** | Always Hawar spelling/vocabulary |
| **Accepted alternatives** | Regional variants marked as correct but not shown first |
| **Exercises** | Hawar form is the prompt; regional variant accepted as valid answer |
| **Audio** | Hawar pronunciation recorded/generated first |
| **UI label** | Regional variants shown as "also: …" — never as corrections |

**In practice:**
- If a learner types a regional variant → marked ✅ correct, app shows "✅ Great! We also say: [Hawar form]"
- Hawar form is always what the app *teaches*, regional forms are what it *accepts*
- This applies to spelling, vocabulary, and pronunciation

**Database implication:** Every word needs an `alternatives[]` field for accepted variant forms.

---

### What to tell learners in the app UI:
> *"Kurdlingo teaches Hawar Kurmanji — the shared written standard used by Kurmanji speakers worldwide. Your home dialect may sound a little different, and that's fine — we accept it. Our goal is a Kurdish that brings us all together."*

---

## 6. Audio Recording Priorities

> Tested by native speaker against KurdishTTS.com v4, April 2026.

### KurdishTTS verdict: TRUSTED for production

| Feature tested | Result |
|---|---|
| i vs î contrast | ✅ High contrast, native-sounding |
| e vs ê contrast | ✅ High contrast, native-sounding |
| Aspirated stops (pʰ/p/b) | ✅ Good |
| r trill vs flap | ✅ Very natural |
| q (uvular stop) | ✅ Good |
| Special characters (ê î û ç ş) | ✅ Perfect |
| **Question intonation** | ✅ Works correctly on full sentences |

**Conclusion:** KurdishTTS handles all phonemes and sentence intonation correctly. Fully trusted for production. TTS will not handle isolated words or fragments as questions — always feed complete sentences.

---

### Native recording priority (if recording becomes possible later)

| Priority | Category | Reason |
|---|---|---|
| 🔴 High | Greetings & social phrases | First words learners hear; sets tone for the whole app |
| 🔴 High | Question sentences | TTS intonation is flat |
| 🟡 Medium | Verb imperatives used in lessons | Heard hundreds of times in exercises (`Bimeşe!`, `Bibêje!`) |
| 🟡 Medium | Minimal pairs (i/î, e/ê) | TTS handles these well, but native is ideal for pronunciation lessons |
| 🟢 Low | Vocabulary nouns | TTS is reliable here |
| 🟢 Low | Numbers | TTS handles well |

---

### TTS usage in the app

- **Generate at build time** for all curriculum words and exercise sentences
- **Cache locally** on device — do not call API at runtime during lessons
- **Regenerate** only when curriculum content changes
- **Format:** MP3, consistent speaker voice across all content
