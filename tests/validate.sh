#!/usr/bin/env bash
set -euo pipefail

required=(
  ".claude-plugin/plugin.json"
  ".cursor-plugin/plugin.json"
  "commands"
  "hooks/hooks.json"
  "hooks/session-start"
  "hooks/session-start.ps1"
  "skills/arming-chronicle/SKILL.md"
)

echo "Validating required files..."
for path in "${required[@]}"; do
  if [ ! -r "$path" ]; then
    echo "Missing or unreadable: $path" >&2
    exit 1
  fi
done

echo "Validating JSON files..."
python3 - <<'PY2'
import json
for p in ['.claude-plugin/plugin.json','.cursor-plugin/plugin.json','hooks/hooks.json']:
    with open(p,'r',encoding='utf-8') as f:
        json.load(f)
print('JSON valid.')
PY2

echo "Validation passed."
