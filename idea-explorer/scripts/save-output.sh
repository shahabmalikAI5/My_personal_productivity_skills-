#!/bin/bash
# Save exploration output with timestamp.
# Usage (stdin):  echo "<content>" | bash save-output.sh "<idea-title>"
# Usage (file):   bash save-output.sh "<idea-title>" -f /path/to/content.md
# Saves to most recently modified empty file in outputs/ if stdin is empty and -f not given.

set -euo pipefail

TITLE="${1:-untitled}"
INPUT_FILE=""
FALLBACK_TO_LAST=""

shift || true
while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      INPUT_FILE="$2"
      shift 2
      ;;
    -l|--last)
      FALLBACK_TO_LAST="1"
      shift
      ;;
    *)
      shift
      ;;
  esac
done

SAFE_TITLE=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//')
DATE=$(date +%Y-%m-%d_%H-%M)
OUTPUTS_DIR="$HOME/.claude/skills/idea-explorer/outputs"
mkdir -p "$OUTPUTS_DIR"

if [[ -n "$INPUT_FILE" ]]; then
  OUTPUT_FILE="$INPUT_FILE"
elif [[ ! -t 0 ]] && CONTENT=$(cat) && [[ -n "$CONTENT" ]]; then
  OUTPUT_FILE="$OUTPUTS_DIR/${DATE}_${SAFE_TITLE}.md"
  printf '%s\n' "$CONTENT" > "$OUTPUT_FILE"
elif [[ -n "$FALLBACK_TO_LAST" ]]; then
  LAST=$(find "$OUTPUTS_DIR" -name "*${SAFE_TITLE}*.md" -type f -newer "$OUTPUTS_DIR/../transcripts" 2>/dev/null | head -1)
  if [[ -z "$LAST" ]]; then
    LAST=$(find "$OUTPUTS_DIR" -name "*.md" -type f 2>/dev/null | sort -r | head -1)
  fi
  if [[ -n "$LAST" && -s "$LAST" ]]; then
    echo "ERROR: no empty file found, last non-empty file is: $LAST" >&2
    exit 1
  fi
  OUTPUT_FILE="$LAST"
  if [[ -z "$OUTPUT_FILE" ]]; then
    echo "ERROR: no output file found in $OUTPUTS_DIR" >&2
    exit 1
  fi
else
  OUTPUT_FILE="$OUTPUTS_DIR/${DATE}_${SAFE_TITLE}.md"
  : > "$OUTPUT_FILE"
fi

if [[ -n "$INPUT_FILE" ]]; then
  OUTPUT_FILE="$INPUT_FILE"
fi

echo "$OUTPUT_FILE"