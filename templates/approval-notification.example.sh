#!/usr/bin/env bash
# Send a generic approval prompt to a self-hosted push service that speaks
# the ntfy HTTP API (https://ntfy.sh). This script only posts the prompt.
# It does not approve or deny anything itself.
#
# Required environment (never commit these values):
#   NTFY_URL    base URL of your self-hosted server, e.g. https://ntfy.example.com
#   NTFY_TOPIC  a private topic you created
# Optional:
#   NTFY_TOKEN  if your server requires authentication
#
# Usage:
#   ./approval-notification.example.sh "Approve restart of server-1?" "Restart only that host. Reply in your usual channel."

set -euo pipefail

title="${1:-Approval needed}"
body="${2:-An APN action is waiting for your yes or no.}"

[ -n "${NTFY_URL:-}" ] || { echo "Set NTFY_URL to your self-hosted base URL (for example https://ntfy.example.com)" >&2; exit 2; }
[ -n "${NTFY_TOPIC:-}" ] || { echo "Set NTFY_TOPIC to your private topic name" >&2; exit 2; }

# Normalize a single base URL + topic, no trailing slash surprises.
base="${NTFY_URL%/}"
topic="$NTFY_TOPIC"
url="$base/$topic"

headers=(-H "Title: $title" -H "Priority: high" -H "Tags: warning")
if [ -n "${NTFY_TOKEN:-}" ]; then
  headers+=(-H "Authorization: Bearer $NTFY_TOKEN")
fi

# POST only. No retries that could double-notify. Caller decides what to do next.
curl -sS -f -X POST "${headers[@]}" -d "$body" "$url" >/dev/null
echo "sent: approval prompt posted to your notify topic"
