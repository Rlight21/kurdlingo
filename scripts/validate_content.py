"""
validate_content.py

Basic checks on lesson content, run in CI and locally:

    python3 scripts/validate_content.py

- every .json file under data/ and Kurdlingo/Resources/ parses
- seed_unit_*.json files have the expected shape and sane values
- Kurmanji text is Unicode NFC (so "ê" is one code point, not e + combining mark)

Exits non-zero on the first run with any problem, listing all problems found.
"""

import json
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
JSON_DIRS = [ROOT / "data", ROOT / "Kurdlingo" / "Resources"]
SEED_GLOB = "Kurdlingo/Resources/seed_unit_*.json"
REQUIRED_FIELDS = {"word", "pos", "glosses", "unit_number", "difficulty_rating"}

problems: list[str] = []


def problem(path: Path, msg: str) -> None:
    problems.append(f"{path.relative_to(ROOT)}: {msg}")


def check_json_parses() -> int:
    count = 0
    for d in JSON_DIRS:
        for path in sorted(d.rglob("*.json")):
            count += 1
            try:
                json.loads(path.read_text(encoding="utf-8"))
            except (json.JSONDecodeError, UnicodeDecodeError) as e:
                problem(path, f"does not parse: {e}")
    return count


def check_seed(path: Path) -> int:
    data = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(data, dict) or "vocabulary" not in data:
        problem(path, "expected an object with a 'vocabulary' list")
        return 0
    vocab = data["vocabulary"]
    unit_numbers = {item.get("unit_number") for item in vocab}
    if len(unit_numbers) != 1:
        problem(path, f"items span several unit_numbers: {sorted(map(str, unit_numbers))}")

    seen: set[str] = set()
    for i, item in enumerate(vocab):
        where = f"item {i} ({item.get('word', '?')!r})"
        missing = REQUIRED_FIELDS - item.keys()
        if missing:
            problem(path, f"{where} missing {sorted(missing)}")
            continue
        word = item["word"]
        if not isinstance(word, str) or not word.strip():
            problem(path, f"{where} has an empty word")
            continue
        if unicodedata.normalize("NFC", word) != word:
            problem(path, f"{where} word is not NFC-normalised")
        key = word.casefold()
        if key in seen:
            problem(path, f"{where} duplicate word in this unit")
        seen.add(key)
        en = item["glosses"].get("en") if isinstance(item["glosses"], dict) else None
        if not isinstance(en, list) or not en or not all(isinstance(g, str) and g for g in en):
            problem(path, f"{where} glosses.en must be a non-empty list of strings")
        rating = item["difficulty_rating"]
        if not isinstance(rating, (int, float)) or not 0 <= rating <= 1:
            problem(path, f"{where} difficulty_rating {rating!r} not in 0..1")
    return len(vocab)


def main() -> int:
    files = check_json_parses()
    words = 0
    seeds = sorted(ROOT.glob(SEED_GLOB))
    if not seeds:
        problems.append(f"no files match {SEED_GLOB}")
    for path in seeds:
        words += check_seed(path)

    if problems:
        print(f"{len(problems)} problem(s):")
        for p in problems:
            print(f"  - {p}")
        return 1
    print(f"OK: {files} JSON files parse; {len(seeds)} seed units, {words} words checked.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
