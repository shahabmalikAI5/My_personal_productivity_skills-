#!/bin/bash
# Aggregate all session data for self-review.
# Outputs a JSON object with three arrays: metadata, outputs (text), transcripts (text).
# Usage: bash collect-learnings.sh

LEARNINGS_DIR="$HOME/.claude/skills/idea-explorer/learnings"
OUTPUTS_DIR="$HOME/.claude/skills/idea-explorer/outputs"
TRANSCRIPTS_DIR="$HOME/.claude/skills/idea-explorer/transcripts"

python3 - <<'EOF'
import json, glob, os

def read_files(pattern, as_json=False):
    files = sorted(glob.glob(pattern))
    results = []
    for f in files:
        try:
            with open(f) as fp:
                content = json.load(fp) if as_json else fp.read()
            results.append({"file": os.path.basename(f), "content": content})
        except Exception as e:
            results.append({"file": os.path.basename(f), "error": str(e)})
    return results

learnings_dir  = os.path.expanduser("~/.claude/skills/idea-explorer/learnings")
outputs_dir    = os.path.expanduser("~/.claude/skills/idea-explorer/outputs")
transcripts_dir = os.path.expanduser("~/.claude/skills/idea-explorer/transcripts")

data = {
    "metadata":    read_files(os.path.join(learnings_dir,   "*.json"), as_json=True),
    "outputs":     read_files(os.path.join(outputs_dir,     "*.md")),
    "transcripts": read_files(os.path.join(transcripts_dir, "*.md")),
    "summary": {
        "total_sessions": len(glob.glob(os.path.join(outputs_dir, "*.md"))),
        "sessions_with_metadata": len(glob.glob(os.path.join(learnings_dir, "*.json"))),
        "sessions_with_transcripts": len(glob.glob(os.path.join(transcripts_dir, "*.md"))),
    }
}

print(json.dumps(data, indent=2))
EOF
