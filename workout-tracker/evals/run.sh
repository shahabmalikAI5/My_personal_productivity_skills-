#!/bin/bash
# Eval runner for workout-tracker
# Usage: bash evals/run.sh [iteration-number]
# Runs all prompts in evals.json, saves raw output, prints summary.

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
EVALS_FILE="$SKILL_DIR/evals/evals.json"
ITER=${1:-1}
WORKSPACE="$SKILL_DIR/evals/workspace/iteration-$ITER"
CLAUDE_BIN=$(which claude 2>/dev/null || find "$HOME/.nvm" -name "claude" -maxdepth 6 2>/dev/null | head -1 || echo "")

if [ -z "$CLAUDE_BIN" ]; then
  echo "ERROR: claude binary not found. Install Claude Code CLI first." >&2
  exit 1
fi

if ! command -v jq &>/dev/null; then
  echo "ERROR: jq not found. Install with: sudo apt install jq" >&2
  exit 1
fi

mkdir -p "$WORKSPACE"
eval_count=$(jq '.evals | length' "$EVALS_FILE")
total=0

echo "=== workout-tracker evals — iteration $ITER ==="
echo ""

for i in $(seq 0 $((eval_count - 1))); do
  id=$(jq -r ".evals[$i].id" "$EVALS_FILE")
  type=$(jq -r ".evals[$i].type" "$EVALS_FILE")
  prompt=$(jq -r ".evals[$i].prompt" "$EVALS_FILE")
  expected=$(jq -r ".evals[$i].expected_output" "$EVALS_FILE")

  eval_dir="$WORKSPACE/eval-$id/with_skill"
  mkdir -p "$eval_dir"

  echo "[$((i+1))/$eval_count] eval-$id ($type)"
  echo "  Prompt: $prompt"

  "$CLAUDE_BIN" -p "$prompt" > "$eval_dir/raw_output.txt" 2>&1

  echo "  Expected: $expected"
  echo "  Output saved → $eval_dir/raw_output.txt"
  echo ""
  total=$((total + 1))
done

echo "=== Done: $total evals run ==="
echo "Review raw_output.txt files, then write grading.json for each."
echo "Workspace: $WORKSPACE"
