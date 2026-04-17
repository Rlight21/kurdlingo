import json
import os

# Define paths
script_dir = os.path.dirname(os.path.abspath(__file__))
project_root = os.path.dirname(script_dir)
input_file = os.path.join(project_root, "data", "processed", "verb_sample_100.txt")
output_file = os.path.join(project_root, "data", "processed", "verb_stems.json")

# Known irregular verbs
irregular_verbs = {
    "çûn", "anîn", "hatin", "bûn", "dan", "xwarin", "vexwarin", "man",
    "hêlan", "gotin", "dadan", "pê ve çûn", "bera dan", "jê birin"
}

# Initialize results and counters
results = []
method_counts = {
    "rule_in": 0,
    "rule_în": 0,
    "rule_an": 0,
    "manual": 0,
    "no_rule": 0
}
irregular_count = 0

# Read input file
with open(input_file, 'r', encoding='utf-8') as f:
    verbs = [line.strip() for line in f if line.strip()]

total_verbs = len(verbs)

for lemma in verbs:
    is_irregular = lemma in irregular_verbs
    if is_irregular:
        # For irregulars, still attempt a stem for known ones; mark method as manual
        # Provide known stems for the most common irregulars
        known_stems = {
            "çûn": "çû",
            "anîn": "anî",
            "hatin": "ê",  # present stem of hatin is 'ê' (di+ê = diê)
            "bûn": "bû",
            "dan": "d",
            "xwarin": "xw",
            "vexwarin": "vexw",
            "man": "mîn",
            "hêlan": "hêl",
            "gotin": "bêj",  # present stem of gotin is 'bêj'
            "dadan": "dad",
            "pê ve çûn": "pê ve çû",
            "bera dan": "bera d",
            "jê birin": "jê bir",
        }
        present_stem = known_stems.get(lemma, lemma)
        method = "manual"
        method_counts["manual"] += 1
        irregular_count += 1
    else:
        # Handle multi-word verbs: work on last word only
        parts = lemma.split()
        last_word = parts[-1]
        method = "no_rule"

        # Check for applicable suffixes (order matters: -în before -in to avoid false match)
        if last_word.endswith("în") and len(last_word) > 2:
            last_word_stemmed = last_word[:-2]
            method = "rule_în"
        elif last_word.endswith("in") and len(last_word) > 2:
            last_word_stemmed = last_word[:-2]
            method = "rule_in"
        elif last_word.endswith("an") and len(last_word) > 2:
            last_word_stemmed = last_word[:-2]
            method = "rule_an"
        else:
            last_word_stemmed = last_word
            method = "no_rule"

        # Rebuild with modified last word
        if method != "no_rule":
            parts[-1] = last_word_stemmed
            present_stem = " ".join(parts)
        else:
            present_stem = lemma

        method_counts[method] += 1

    results.append({
        "lemma": lemma,
        "present_stem": present_stem,
        "is_irregular": is_irregular,
        "method": method
    })

# Write output JSON
with open(output_file, 'w', encoding='utf-8') as f:
    json.dump(results, f, ensure_ascii=False, indent=2)

# Print summary
print(f"Total verbs processed: {total_verbs}")
print("\nMethod counts:")
for method, count in method_counts.items():
    print(f"  {method}: {count}")
print(f"\nIrregular verbs flagged: {irregular_count}")
print(f"Rule-covered verbs: {total_verbs - method_counts['no_rule'] - irregular_count}")
print(f"Coverage (rule_in + rule_în + rule_an + manual): {total_verbs - method_counts['no_rule']} / {total_verbs} = {(total_verbs - method_counts['no_rule']) / total_verbs * 100:.1f}%")
print(f"\nOutput written to: {output_file}")
