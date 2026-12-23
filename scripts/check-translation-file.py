#!/usr/bin/env python3
"""Validate a flat translation file before importing it into a translation tool.

Usage:
    check-translation-file.py NEW.json [--existing SOURCE.json ...] [--key-pattern REGEX] [--strict]

Errors (exit 1):
    - not valid JSON, or not a JSON object
    - nested objects (the file must be flat: {"full.dotted.key": "Text"})
    - the same key twice in the file
    - a key that doesn't match the key pattern
    - an empty or non-string value
    - a key that already exists in an --existing file with a different text

Warnings (exit 0, or 1 with --strict):
    - a key that already exists in an --existing file with the same text (reuse it, don't re-import)
    - the same text under several new keys
    - a text that already exists in an --existing file under another key (reuse candidate)
    - unbalanced ICU braces
"""

import argparse
import json
import re
import sys
from collections import defaultdict

DEFAULT_KEY_PATTERN = r"^[a-z0-9]+(?:-[a-z0-9]+)*(?:\.[a-z0-9]+(?:-[a-z0-9]+)*)+$"


def load_pairs(path):
    with open(path, encoding="utf-8") as handle:
        return json.load(handle, object_pairs_hook=lambda pairs: pairs)


def is_object(value):
    return isinstance(value, list) and all(isinstance(item, tuple) for item in value)


def flatten(pairs, prefix=""):
    flat = {}
    for key, value in pairs:
        full_key = f"{prefix}.{key}" if prefix else key
        if is_object(value):
            flat.update(flatten(value, full_key))
        else:
            flat[full_key] = value
    return flat


def has_balanced_braces(text):
    depth = 0
    for char in text:
        depth += char == "{"
        depth -= char == "}"
        if depth < 0:
            return False
    return depth == 0


def main():
    parser = argparse.ArgumentParser(description="Validate a flat translation file.")
    parser.add_argument("file")
    parser.add_argument("--existing", action="append", default=[], help="existing source-locale file (nested or flat)")
    parser.add_argument("--key-pattern", default=DEFAULT_KEY_PATTERN)
    parser.add_argument("--strict", action="store_true", help="treat warnings as errors")
    args = parser.parse_args()

    errors, warnings = [], []

    try:
        pairs = load_pairs(args.file)
    except (OSError, json.JSONDecodeError) as error:
        print(f"ERROR {args.file}: cannot read JSON ({error})")
        return 1

    if not is_object(pairs):
        print(f"ERROR {args.file}: top level must be a JSON object")
        return 1

    existing = {}
    for path in args.existing:
        try:
            existing_pairs = load_pairs(path)
        except (OSError, json.JSONDecodeError) as error:
            print(f"ERROR {path}: cannot read JSON ({error})")
            return 1
        existing.update(flatten(existing_pairs))
    existing_by_text = defaultdict(list)
    for key, value in existing.items():
        if isinstance(value, str):
            existing_by_text[value].append(key)

    key_pattern = re.compile(args.key_pattern)
    seen_keys = set()
    new_by_text = defaultdict(list)

    for key, value in pairs:
        if key in seen_keys:
            errors.append(f"{key}: duplicate key in the file")
            continue
        seen_keys.add(key)

        if is_object(value):
            errors.append(f"{key}: nested object, the file must be flat")
            continue
        if not key_pattern.match(key):
            errors.append(f"{key}: key does not match {args.key_pattern}")
        if not isinstance(value, str) or not value.strip():
            errors.append(f"{key}: value must be a non-empty string")
            continue
        if not has_balanced_braces(value):
            warnings.append(f"{key}: unbalanced ICU braces in {value!r}")

        if key in existing:
            if existing[key] == value:
                warnings.append(f"{key}: already exists with the same text, no need to import it")
            else:
                errors.append(f"{key}: already exists with a different text ({existing[key]!r})")
        else:
            reuse = [other for other in existing_by_text.get(value, []) if other != key]
            if reuse:
                warnings.append(f"{key}: same text already exists under {', '.join(reuse)}, reuse it?")

        new_by_text[value].append(key)

    for text, keys in new_by_text.items():
        if len(keys) > 1:
            warnings.append(f"{', '.join(keys)}: same text {text!r} under several new keys")

    for message in errors:
        print(f"ERROR   {message}")
    for message in warnings:
        print(f"WARNING {message}")

    print(f"{len(seen_keys)} keys checked: {len(errors)} errors, {len(warnings)} warnings")

    if errors or (args.strict and warnings):
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
