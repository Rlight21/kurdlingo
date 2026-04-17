"""
extract_verb_paradigms.py

Extracts full conjugation paradigms for all curriculum verbs from the kaikki JSONL dump.
Output: data/processed/verb_paradigms.json

Does NOT touch any existing files.
"""

import json
import sys
import io
import os

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8")

# All 31 verbs from the curriculum verb table (Unit 4)
CURRICULUM_VERBS = [
    "bûn", "hebûn", "man", "kirin", "hatin", "çûn", "gotin",
    "axiftin", "dîtin", "bihîstin", "xwarin", "vexwarin",
    "rabûn", "rûniştin", "meşîn", "bezîn", "ketin", "dan",
    "standin", "vekirin", "girtin", "zanîn", "nasîn", "xwestin",
    "hez kirin", "hînbûn", "xwendin", "nivîsîn", "anîn",
    "firîn", "lîstin",
]

KAIKKI_PATH = os.path.join(
    os.path.dirname(__file__), "..", "data", "raw", "kaikki_kurdish.jsonl"
)
OUTPUT_PATH = os.path.join(
    os.path.dirname(__file__), "..", "data", "processed", "verb_paradigms.json"
)


def load_kaikki_verbs(path):
    """Load all verb entries from kaikki JSONL, keyed by word."""
    entries = {}
    with open(path, "rb") as f:
        for line in f:
            try:
                d = json.loads(line.decode("utf-8"))
            except json.JSONDecodeError:
                continue
            if d.get("pos") != "verb":
                continue
            word = d.get("word", "")
            if word not in entries:
                entries[word] = []
            entries[word].append(d)
    return entries


def extract_paradigm(entries):
    """
    From one or more kaikki entries for a word, build a clean paradigm dict:
      - senses: list of gloss strings
      - transitivity: 'T' | 'I' | 'unknown'
      - ipa: first IPA pronunciation found
      - forms: list of {form, tags, raw_tags}
      - examples: list of {text, ref?}
    """
    # Merge all entries for the same word (kaikki sometimes splits senses)
    senses = []
    tags_all = set()
    forms = []
    examples = []
    ipa = None

    for d in entries:
        # Senses + examples
        for sense in d.get("senses", []):
            for gloss in sense.get("glosses", []):
                if gloss not in senses:
                    senses.append(gloss)
            for ex in sense.get("examples", []):
                ex_entry = {"text": ex.get("text", "")}
                if "ref" in ex:
                    ex_entry["ref"] = ex["ref"]
                examples.append(ex_entry)

        # Tags (transitivity)
        for t in d.get("tags", []):
            tags_all.add(t)

        # Forms (conjugation table)
        for frm in d.get("forms", []):
            form_tags = frm.get("tags", [])
            # Skip Arabic-script variants and 'table-tags' metadata rows
            if "Kurdish-Arabic" in form_tags or "table-tags" in form_tags:
                continue
            forms.append({
                "form": frm.get("form", ""),
                "tags": form_tags,
                "raw_tags": frm.get("raw_tags", []),
            })

        # IPA
        if not ipa:
            for sound in d.get("sounds", []):
                if "ipa" in sound:
                    ipa = sound["ipa"]
                    break

    # Determine transitivity
    if "transitive" in tags_all:
        transitivity = "T"
    elif "intransitive" in tags_all:
        transitivity = "I"
    else:
        transitivity = "unknown"

    return {
        "senses": senses,
        "transitivity": transitivity,
        "ipa": ipa,
        "forms": forms,
        "examples": examples[:5],  # cap at 5 to keep file lean
    }


def main():
    print(f"Loading kaikki verbs from {KAIKKI_PATH} ...")
    all_verbs = load_kaikki_verbs(KAIKKI_PATH)
    print(f"  {len(all_verbs)} unique verb lemmas found in kaikki")

    result = {}
    missing = []

    for verb in CURRICULUM_VERBS:
        entries = all_verbs.get(verb)
        if entries:
            result[verb] = extract_paradigm(entries)
            n_forms = len(result[verb]["forms"])
            print(f"  ✓ {verb:20s}  {n_forms} forms")
        else:
            missing.append(verb)
            print(f"  ✗ {verb:20s}  NOT FOUND in kaikki")

    # Write output — never overwrites existing files we care about
    os.makedirs(os.path.dirname(OUTPUT_PATH), exist_ok=True)
    with open(OUTPUT_PATH, "w", encoding="utf-8") as f:
        json.dump(result, f, ensure_ascii=False, indent=2)

    print(f"\nDone. {len(result)} verbs written to {OUTPUT_PATH}")
    if missing:
        print(f"Missing ({len(missing)}): {', '.join(missing)}")
    else:
        print("All curriculum verbs found!")


if __name__ == "__main__":
    main()
