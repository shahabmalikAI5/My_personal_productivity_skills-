#!/bin/bash
# Save structured session metadata for self-improvement learning.
# Usage (stdin): echo '<json>' | bash save-session-meta.sh
# Usage (file):  bash save-session-meta.sh -f /path/to/meta.json
# Prints: saved file path, then SESSION_COUNT=N on the next line.

set -euo pipefail

INPUT_FILE=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      INPUT_FILE="$2"
      shift 2
      ;;
    *)
      shift
      ;;
  esac
done

LEARNINGS_DIR="$HOME/.claude/skills/idea-explorer/learnings"
mkdir -p "$LEARNINGS_DIR"

DATE=$(date +%Y-%m-%d_%H-%M)

if [[ -n "$INPUT_FILE" ]]; then
  OUTPUT_FILE="$INPUT_FILE"
elif [[ ! -t 0 ]] && CONTENT=$(cat) && [[ -n "$CONTENT" ]]; then
  OUTPUT_FILE="$LEARNINGS_DIR/${DATE}_meta.json"
  printf '%s' "$CONTENT" > "$OUTPUT_FILE"
else
  OUTPUT_FILE="$LEARNINGS_DIR/${DATE}_meta.json"
fi

echo "$OUTPUT_FILE"
COUNT=$(ls "$HOME/.claude/skills/idea-explorer/learnings/"*_meta.json 2>/dev/null | wc -l | tr -d ' ')
echo "SESSION_COUNT=$COUNT"