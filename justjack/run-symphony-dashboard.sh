#!/bin/sh
set -eu

ROOT="${SYMPHONY_ROOT:-/Users/jack/Library/Application Support/JustJackSymphony}"
MISE="$ROOT/bin/mise"
SYMPHONY_DIR="$ROOT/symphony-main/elixir"
WORKFLOW="$ROOT/justjack/WORKFLOW.md"
LOGS_ROOT="$ROOT/log"

export MISE_DATA_DIR="$ROOT/.mise-data"
export MISE_STATE_DIR="$ROOT/.mise-state"
export MISE_CACHE_DIR="$ROOT/.mise-cache"
export MISE_CONFIG_DIR="$ROOT/.mise-config"

if [ -z "${LINEAR_API_KEY:-}" ]; then
  echo "LINEAR_API_KEY is required. Export a Linear personal API key, then rerun this script." >&2
  exit 2
fi

cd "$SYMPHONY_DIR"
exec "$MISE" exec -- ./bin/symphony \
  --i-understand-that-this-will-be-running-without-the-usual-guardrails \
  --port 4000 \
  --logs-root "$LOGS_ROOT" \
  "$WORKFLOW"
