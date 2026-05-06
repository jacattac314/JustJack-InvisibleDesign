#!/bin/sh
set -eu

LABEL="com.justjack.symphony"
URL="http://127.0.0.1:4000/api/v1/state"

if curl -fsS --max-time 5 "$URL" >/dev/null; then
  echo "Symphony dashboard is healthy: $URL"
  exit 0
fi

echo "Symphony dashboard health check failed; restarting $LABEL" >&2
launchctl kickstart -k "gui/$(id -u)/$LABEL"
