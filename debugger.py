#!/usr/bin/env python3
import os
import json

# Path to your hymn JSON files
HYMNS_DIR = os.path.expanduser(
    "~/Desktop/berea_sda_bilingual_hymns_app/assets/data/hymns/by_number"
)

# List all batch files in order
batch_files = [
    "hymns_1-15.json",
    "hymns_16-30.json",
    "hymns_31-45.json",
    "hymns_46-60.json",
    "hymns_61-75.json",
    "hymns_76-89.json",
    "hymns_90-104.json",
    "hymns_105-119.json",
    "hymns_120-134.json",
    "hymns_135-149.json",
    "hymns_150-164.json",
    "hymns_165-179.json",
    "hymns_180-194.json",
    "hymns_195-209.json",
    "hymns_210-224.json",
    "hymns_225-239.json",
    "hymns_240-254.json",
    "hymns_255-267.json",
    "hymns_268-283.json",
    "hymns_284-293.json",
    "hymns_294-300.json",
]

print("=== Hymn JSON Debugger ===\n")

for batch_file in batch_files:
    path = os.path.join(HYMNS_DIR, batch_file)
    try:
        with open(path, "r", encoding="utf-8") as f:
            data = json.load(f)
        hymn_count = len(data)
        print(f"{batch_file}: ✅ {hymn_count} hymns")
    except json.JSONDecodeError:
        print(f"{batch_file}: ❌ Invalid JSON!")
    except FileNotFoundError:
        print(f"{batch_file}: ❌ File not found!")
