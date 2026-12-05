#!/usr/bin/env bash
# Fails when AGENTS.md is longer than MAX_LINES: it is an index, the details belong in docs/.
set -euo pipefail

MAX_LINES=150
FILE="$(dirname "$0")/../AGENTS.md"

lines=$(wc -l < "$FILE")
if [ "$lines" -gt "$MAX_LINES" ]; then
  echo "AGENTS.md is $lines lines, over the $MAX_LINES limit. Move details into docs/ and link them." >&2
  exit 1
fi
echo "AGENTS.md: $lines/$MAX_LINES lines."
