#!/usr/bin/env bash
# Read-only APN status check. Does not change devices, networks, or files.
# Usage: ./status-check.sh [path-to-device-map.yaml]
# If no path is given, looks for DEVICE_MAP, then device-map.example.yaml
# next to this script.

set -euo pipefail

here="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
map="${1:-${DEVICE_MAP:-$here/device-map.example.yaml}}"

fail() { echo "FAIL: $*" >&2; exit 1; }
ok() { echo "OK: $*"; }

[ -f "$map" ] || fail "device map not found: $map"
[ -s "$map" ] || fail "device map is empty: $map"

# Map must look like YAML and declare a devices: block.
grep -q '^devices:' "$map" || grep -q '^devices:[[:space:]]*$' "$map" || fail "no devices: key in $map"
ok "readable map at $map"

# List device ids (top-level keys under devices:), without a YAML library.
ids="$(awk '
  $0 ~ /^devices:/ { in_dev=1; next }
  in_dev && $0 ~ /^[^[:space:]#]/ { exit }
  in_dev && $0 ~ /^[[:space:]]{2}[A-Za-z0-9_-]+:/ {
    sub(/^[[:space:]]+/, "")
    sub(/:.*$/, "")
    print
  }
' "$map")"

[ -n "$ids" ] || fail "no device ids found under devices:"
count="$(printf '%s\n' "$ids" | grep -c .)"
ok "found $count device(s):"
printf '%s\n' "$ids" | sed 's/^/  - /'

# Local, harmless facts about this machine only. No remote probes by default.
ok "check time: $(date -u '+%Y-%m-%dT%H:%M:%SZ')"
if command -v df >/dev/null 2>&1; then
  # The filesystem that holds the map, not a specific mount path we named.
  df -k "$map" 2>/dev/null | awk 'NR==2 { printf "OK: map filesystem has %s 1K-blocks free\n", $4 }'
fi

echo "All checks are read-only. This script does not reach other devices."
echo "PASS"
