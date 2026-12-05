#!/usr/bin/env bash
# Runs before every tool call. Exit 2 blocks the call and tells the agent why.
# Blocks: reading or touching .env files (except .env.example), and force-pushing.
set -euo pipefail

target=$(python3 -c '
import json, sys
tool_input = json.load(sys.stdin).get("tool_input", {})
print(tool_input.get("command") or tool_input.get("file_path") or tool_input.get("path") or "")
')

without_example=$(printf '%s' "$target" | sed 's/\.env\.example//g')
if printf '%s' "$without_example" | grep -Eq '\.env([^A-Za-z0-9_]|$)'; then
  echo "Blocked: .env holds secrets and is off limits. Use .env.example for the variable names." >&2
  exit 2
fi

if printf '%s' "$target" | grep -Eq 'git[[:space:]]+push.*(--force|[[:space:]]-f([[:space:]]|$))'; then
  echo "Blocked: force-pushing rewrites shared history. Push normally, or ask the human." >&2
  exit 2
fi

exit 0
