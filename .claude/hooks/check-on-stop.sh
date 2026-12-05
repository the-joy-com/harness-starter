#!/usr/bin/env bash
# Runs when the agent finishes. If AGENTS.md is too long, exit 2 sends it back to fix it, once.
set -uo pipefail

if grep -q '"stop_hook_active": *true'; then
  exit 0
fi

if ! output=$(bash "$CLAUDE_PROJECT_DIR/scripts/check-agents-md.sh" 2>&1); then
  echo "$output" >&2
  exit 2
fi
exit 0
