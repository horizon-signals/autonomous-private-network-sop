#!/usr/bin/env bash
# Map a generic button event to an APN voice-button action.
# Bind this script to your own button, shortcut, or on-screen control.
# Usage: ./voice-button.example.sh <hold|release|hold_and_scroll|double_press|single_press>
# Optional: CURRENT_AGENT overrides the default agent id.

set -euo pipefail

event="${1:-}"
agent="${CURRENT_AGENT:-assistant}"

case "$event" in
  hold)
    action="start_voice_capture"
    note="begin listening for the owner"
    ;;
  release)
    action="send_transcript_to_current_agent"
    note="send the transcript to $agent"
    ;;
  hold_and_scroll)
    action="cycle_agent"
    note="scroll the agent picker; keep $agent unless a new one is chosen"
    ;;
  double_press)
    action="open_current_agent_chat"
    note="jump visually to the conversation with $agent"
    ;;
  single_press)
    action="ignore"
    note="no-op; change this if you want a listen toggle"
    ;;
  *)
    echo "usage: $0 <hold|release|hold_and_scroll|double_press|single_press>" >&2
    exit 2
    ;;
esac

# Print a single line your own dispatcher can read. Nothing is sent from here.
printf 'event=%s action=%s agent=%s note=%s\n' "$event" "$action" "$agent" "$note"
