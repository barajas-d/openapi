#!/usr/bin/env python3
"""Verify that JSON twin files are in sync with their YAML sources."""
import json
import sys
import yaml

PAIRS = [
    ("spec3.yaml", "spec3.json"),
    ("spec3.sdk.yaml", "spec3.sdk.json"),
    ("fixtures3.yaml", "fixtures3.json"),
]

fail = False

for yaml_path, json_path in PAIRS:
    try:
        with open(yaml_path) as f:
            from_yaml = yaml.safe_load(f)
        with open(json_path) as f:
            from_json = json.load(f)
    except FileNotFoundError:
        continue

    if from_yaml != from_json:
        print(f"MISMATCH: {yaml_path} and {json_path} are out of sync.")
        print(f"  Fix: python3 -c \"import json,yaml; json.dump(yaml.safe_load(open('{yaml_path}')), open('{json_path}','w'), indent=2)\"")
        fail = True

sys.exit(1 if fail else 0)
