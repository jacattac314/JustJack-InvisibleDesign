#!/bin/sh
set -eu

ROOT="/Users/jack/Library/Application Support/JustJackSymphony"
KEYCHAIN_SERVICE="com.justjack.linear_api_key"
SOURCE_REPO_KEYCHAIN_SERVICE="com.justjack.symphony.source_repo_url"
KEYCHAIN_ACCOUNT="justjack"

if [ -z "${LINEAR_API_KEY:-}" ]; then
  LINEAR_API_KEY="$(security find-generic-password -a "$KEYCHAIN_ACCOUNT" -s "$KEYCHAIN_SERVICE" -w 2>/dev/null || true)"
  export LINEAR_API_KEY
fi

if [ -z "${LINEAR_API_KEY:-}" ]; then
  echo "LINEAR_API_KEY is missing. Store it with: security add-generic-password -U -a $KEYCHAIN_ACCOUNT -s $KEYCHAIN_SERVICE -w '<token>'" >&2
  exit 2
fi

if [ -z "${SOURCE_REPO_URL:-}" ]; then
  SOURCE_REPO_URL="$(security find-generic-password -a "$KEYCHAIN_ACCOUNT" -s "$SOURCE_REPO_KEYCHAIN_SERVICE" -w 2>/dev/null || true)"
  export SOURCE_REPO_URL
fi

exec "$ROOT/justjack/run-symphony-dashboard.sh"
