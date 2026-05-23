# My Personal Productivity Skills

A collection of custom AI agent skills designed to support daily productivity, learning, and personal development. Each skill is purpose-built for specific workflows and habits.

## Skills Overview

### 📖 Evening Reading
**Activate:** "what should I read tonight?", "evening reading", "log my reading", "done reading"

Guides your nightly reading routine with personalized recommendations based on energy level and current progress. Features:
- Smart recommendation engine (prioritizes in-progress books)
- Energy-aware suggestions (articles for tired evenings, dense material when energized)
- Session logging with progress tracking
- Reading backlog management

**Location:** `evening-reading/`

---

### 💡 Idea Explorer
**Activate:** "help me think through", "explore this idea", "let me dump my thoughts", "deep dive into this"

Structured exploration skill for working through fuzzy concepts and developing rough ideas into actionable plans. Features:
- Divergence mapping (8-10 different directions before committing)
- Multi-round questioning with energy tracking
- Gap analysis and extended thinking review
- Personal alignment check (energy fit, constraint fit, values fit, skill fit)
- Comprehensive output: step-by-step plan, workflow, mind map, technical example, analogy, first 7 days
- Self-improvement loop (auto-runs every 5 sessions)

**Location:** `idea-explorer/`

---

### 📅 Plan My Day
**Activate:** "plan my day", "brain dump", "what should I do today?", "help me prioritize"

Daily planning and evening review skill for managing tasks and staying focused. Features:
- Morning planning with energy-grouped tasks
- ONE THING focus identification
- Mid-session accountability checks
- Evening wrap-up and accomplishment review
- Weekly review and goal-setting

**Location:** `plan-my-day/`

---

### 💪 Workout Tracker
**Activate:** "I worked out", "workout done", "log my workout", "how's my streak", "show my progress"

Daily home workout logger with streak tracking and progressive overload management. Features:
- Session logging (pushups, situps, chinups, step-ups)
- Automatic progression (+2 reps after 3 sessions at same count)
- Streak tracking and best streak history
- Progress visualization
- Vision-forward motivation (six pack + muscle transformation)

**Location:** `workout-tracker/`

---

### 🚀 Project to GitHub
**Purpose:** Automation and integration skill (already deployed separately)

---

## Project Structure

```
my-personal-productivity-skills/
├── README.md                 # This file
├── .gitignore               # Git exclusions
├── evening-reading/
│   ├── SKILL.md             # Skill definition and behavior guide
│   ├── references/          # User data (reading log, references)
│   └── evals/               # Evaluation results and benchmarks
├── idea-explorer/
│   ├── SKILL.md
│   ├── references/          # Divergence guide and workflows
│   ├── outputs/             # Saved exploration plans
│   ├── transcripts/         # Session transcripts
│   ├── learnings/           # Session metadata and insights
│   ├── evals/               # Evaluation results
│   └── scripts/             # Helper scripts for saving and collecting learnings
├── plan-my-day/
│   ├── SKILL.md
│   ├── references/          # Planning templates
│   ├── evals/               # Evaluation results
│   ├── assets/              # Visual assets
│   └── scripts/             # Planning utilities
└── workout-tracker/
    ├── SKILL.md
    ├── references/          # Workout log and progress history
    └── evals/               # Evaluation results
```

## How to Use

### For Agent Integration
Install skills in your AI agent framework (Claude Code, custom agent, etc.) by placing the skill folder in `~/.claude/skills/` or using the appropriate import interface for your agent.

### For Workflow Integration
Each skill can be integrated into agent workflows via the Skill tool by referencing its name:
- `evening-reading`
- `idea-explorer`
- `plan-my-day`
- `workout-tracker`

### File Loading
Each skill is configured to load specific reference files on demand:
- **evening-reading:** reads `references/reading-log.md` before every session
- **idea-explorer:** reads `references/divergence-guide.md` before Phase 0
- **plan-my-day:** loads templates as needed
- **workout-tracker:** reads `references/workout-log.md` before logging

## Evaluation & Performance

Each skill includes evaluation data in its `evals/` directory:
- `evals.json` — evaluation metadata and configuration
- `workspace/` — detailed benchmark results and grading per iteration
- Test cases demonstrating skill performance

View the `benchmark.json` files to see skill performance metrics and iterations.

## Development & Self-Improvement

### Idea Explorer Self-Review
The idea-explorer skill runs automatic self-reviews every 5 sessions:
- Analyzes patterns across energy readings, alignment checks, and insights
- Identifies question quality issues and areas for improvement
- Proposes specific SKILL.md edits based on session data

Track learning and improvement in `idea-explorer/learnings/`.

### Adding New Skills
To add a new skill:
1. Create a new directory with `SKILL.md` at the root
2. Define the skill name, description, activation triggers, and behavior guide
3. Add `references/`, `evals/`, and other subdirectories as needed
4. Include clear documentation of file loading patterns
5. Commit with a message: "Add [skill-name] skill"

## Key Design Principles

- **Single-trigger activation** — Skills activate on specific keywords/phrases to avoid false positives
- **Reference-first design** — All skills read user data from `references/` files before generating output
- **Minimal output** — Outputs are concise and action-oriented, not verbose
- **User-centric** — Skills are tailored to specific workflows and habits
- **Evaluable** — Every skill includes eval data to measure performance and iterate
- **Automatable** — Self-improvement loops and self-review processes built in where relevant

## Contributing & Feedback

Each skill includes feedback mechanisms:
- **Post-session feedback** — Users can flag issues or suggest improvements after each session
- **Eval-based iteration** — Performance metrics guide which areas need work
- **Self-review findings** — Automatic analysis surfaces patterns across multiple sessions

---

**Last Updated:** May 23, 2026  
**Repository:** My Personal Productivity Skills  
**Owner:** Shahab Malik
