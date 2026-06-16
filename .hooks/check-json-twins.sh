#!/usr/bin/env bash
set -euo pipefail

fail=0

for base in spec3 spec3.sdk fixtures3; do
  yaml_file="${base}.yaml"
  json_file="${base}.json"

  if [[ ! -f "$yaml_file" || ! -f "$json_file" ]]; then
    continue
  fi

  yaml_hash=$(python3 -c "import json,yaml,sys; json.dump(yaml.safe_load(open('$yaml_file')), sys.stdout, sort_keys=True)" | md5)
  json_hash=$(python3 -c "import json,sys; json.dump(json.load(open('$json_file')), sys.stdout, sort_keys=True)" | md5)

  if [[ "$yaml_hash" != "$json_hash" ]]; then
    echo "MISMATCH: $yaml_file and $json_file are out of sync."
    echo "  Fix: python3 -c \"import json,yaml; json.dump(yaml.safe_load(open('$yaml_file')), open('$json_file','w'), indent=2)\""
    fail=1
  fi
done

exit $fail
