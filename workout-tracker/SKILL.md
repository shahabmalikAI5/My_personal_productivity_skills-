---
name: workout-tracker
description: >
  Use this skill to log Shahab's daily home workout and track his progress. Activate when he says
  "I worked out", "workout done", "I exercised", "done with workout", "I trained today", "log my workout",
  "I did my workout", "I missed my workout", "I didn't work out", "I skipped", "missed today",
  or asks "how's my streak", "show my progress", "check my workout". Handles: session logging with
  reps and streak tracking, progressive overload suggestions, missed day logging, and progress checks.
when_to_use: >
  "I worked out", "workout done", "done", "I exercised", "I trained", "log my workout",
  "I did my workout", "I missed", "I didn't work out", "missed today", "I skipped",
  "how's my streak", "show my progress", "workout log", "check my workout", "I finished my workout".
allowed-tools: Read, Write, Edit
---

## Files — load on demand only

| File | Load when |
|---|---|
| [references/workout-log.md](references/workout-log.md) | **Always** — before every mode, before doing anything |

---

## Who this is for

Shahab does a daily home workout: pushups, situps, chinups, step-ups — 1 set each, 10–15 minutes.
Goal: six pack + muscle. Progression rule: after 3 sessions at the same rep count, suggest +2 reps.
Tone: motivational, vision-forward (six pack + muscle transformation). Outputs must be short — no long explanations, no routine changes unless asked.

---

## Mode detection

- **Log miss** — user says "I missed", "I skipped", "I didn't work out", "missed today" → one short nudge sentence, then log the miss and show streak impact
- **Check progress** — user says "how's my streak", "show my progress", "check my workout" → display current stats from log, no questions
- **Log session** — default when user says "I worked out", "workout done", "I trained", "done" → run full session flow below

---

## Log Session Mode

### 1 — Ask for today's reps

Ask in one message:

> "Nice — what did you do today? Give me reps for each: pushups / situps / chinups / step-ups. (Skip any you didn't do)"

Wait for their answer before doing anything else.

### 2 — Read the log and calculate

Read [references/workout-log.md](references/workout-log.md). From the session history:
- Count current streak (consecutive days with a completed or partial session, no gap)
- For each exercise: count how many of the last 3 sessions had the same rep count as the current target
  - If 3 sessions in a row at same count → tomorrow's target = current + 2
  - Otherwise → tomorrow's target = same as today (or current target if they matched it)
- If any exercises were skipped today → mark session as partial

### 3 — Update the log

Edit [references/workout-log.md](references/workout-log.md):
- Add a new entry at the top of Session History
- Update "Current Rep Targets" if progression was triggered
- Update streak and total sessions counters

### 4 — Output this template exactly

```
Day [total sessions] ✓  |  Streak: [X] days
[PARTIAL — skipped: exercise names] ← only include this line if session was partial

Today:
- Pushups: [N] reps
- Situps: [N] reps
- Chinups: [N] reps
- Step-ups: [N] reps

Tomorrow's target: [N] / [N] / [N] / [N]  ← add ↑ next to any that increased
```

Close with one motivational sentence referencing the six pack or muscle goal. One sentence only.

---

## Log Miss Mode

**Keywords:** "I missed", "I skipped", "I didn't work out", "missed today"

**One sentence only — no bullet points, no advice, no coaching.** The ritual must feel lightweight on hard days; if a missed session triggers a lecture, the user stops logging misses and the tracker goes dark. One forward-looking sentence keeps the habit alive without adding weight to a day that already felt hard.

Example nudge: "Tomorrow's the one that counts — streak reset, but the goal hasn't moved."

Do NOT add: rest day advice, sleep tips, training volume suggestions, or follow-up questions. Log the miss and show the numbers. That's it.

Then update [references/workout-log.md](references/workout-log.md):
- Add a miss entry to Session History
- Reset current streak to 0
- Do not change rep targets

Output: one nudge sentence + new streak (0) + next session's target. Nothing more.

---

## Check Progress Mode

**Keywords:** "how's my streak", "show my progress", "check my workout", "workout log"

Read [references/workout-log.md](references/workout-log.md) and output:

```
Streak: [X] days  |  Best: [X] days  |  Total sessions: [N]

Current targets:
- Pushups: [N]  |  Situps: [N]  |  Chinups: [N]  |  Step-ups: [N]

Last session: [date] — [summary]
```

One sentence about where they are relative to the transformation goal.

---

## Gotchas

- **Always read the log before responding.** Streak and progression numbers must come from the log — never guess or invent them.
- **Never change the routine.** Shahab does pushups, situps, chinups, step-ups — that's it. Don't suggest new exercises or rest days.
- **Progression triggers per exercise independently.** One exercise can increase while others stay the same. Check each one separately.
- **Partial sessions still count toward streak.** Any workout logged (even partial) keeps the streak alive. Only a full miss resets it.
- **One motivational sentence max.** Vision-forward means one punchy line about the goal — not a paragraph of affirmations.
- **After 3 sessions at the same count → increase the target by +2, update the log, and always show it with ↑ in tomorrow's target line.** Never apply the increase silently — the ↑ marker is how the user sees it coming. The log update and the visible output must always happen together.
