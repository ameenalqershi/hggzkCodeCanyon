"""Check the traveler's file-backed Arabic and English message catalogs."""
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "assets" / "l10n"


def unique_entries(pairs):
    entries = {}
    for key, value in pairs:
        if key in entries:
            raise ValueError(f"Duplicate translation: {key}")
        if not isinstance(value, str) or not value.strip():
            raise ValueError(f"Empty translation: {key}")
        entries[key] = value
    return entries


def catalog(language):
    messages = {}
    for path in sorted((ROOT / language).glob("*.json")):
        entries = json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=unique_entries)
        for key, value in entries.items():
            if key in messages:
                raise ValueError(f"{language}: {key} also appears in {messages[key][0]}")
            messages[key] = (path.name, sorted(re.findall(r"\{\w+\}", value)))
    if not messages:
        raise ValueError(f"Missing {language} catalog")
    return messages


if __name__ == "__main__":
    english, arabic = catalog("en"), catalog("ar")
    for key in sorted(english.keys() | arabic.keys()):
        if english.get(key) != arabic.get(key):
            raise SystemExit(f"{key}: English {english.get(key)}, Arabic {arabic.get(key)}")
    print(f"Validated {len(english)} messages in each language.")
