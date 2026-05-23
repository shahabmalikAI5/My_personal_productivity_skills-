---
name: evening-reading
description: >
  Use this skill to guide Shahab's evening reading routine. Only activate when
  the user explicitly mentions reading, books, or articles — do NOT activate for
  general "what should I do tonight?" requests. Activate when he asks "what
  should I read tonight?", wants to start his reading session, needs a book or
  article recommendation, says "evening reading" or "reading session", wants to
  log what he read, close a reading session with reflection, or is building his
  reading list from scratch. Handles: first-time setup, nightly recommendation
  based on energy and mood, and end-of-session reflection with log updates.
when_to_use: >
  "what should I read tonight?", "evening reading", "start my reading session",
  "what should I read?", "reading routine", "reading session", "log my reading",
  "I finished reading", "done reading", "build my reading list", "reading log",
  "recommend a book", "what to read tonight", "reading session done",
  "recommend something to read".
allowed-tools: Bash(bash *), Read, Write, Edit
---

## Files — load on demand only

| File | Load when |
|---|---|
| [references/reading-log.md](references/reading-log.md) | **Always** — before every mode, before doing anything |

---

## Who this is for

Shahab reads non-fiction books and articles/newsletters. He's building a daily reading habit — the goal is to actually read every night, not just plan to. No prior tracking system exists. The biggest failure mode is starting too many books and finishing none. He wants one clear recommendation per session, never a menu of options. Sessions run 30–45 minutes.

---

## Mode detection

- **Setup mode** — reading-log.md has no books listed → run first-time setup before anything else
- **End-of-session** — user says "done reading", "I finished", "log what I read", "session done", "that's it for tonight" → skip directly to End-of-Session Reflection
- **Session mode** — default when user says "what should I read tonight?" or similar → run full session flow

---

## Setup Mode — Building the Backlog

Run this when reading-log.md has no books or articles listed. Do not recommend anything until setup is complete.

Say: "Let's build your reading list so I can make good recommendations going forward. Two minutes."

Ask these questions one at a time — wait for each answer:
1. What are you currently in the middle of reading? (title + roughly where you are)
2. What's next — books or articles you've been meaning to read?
3. Any topics you're especially interested in right now?

After collecting all three answers, write them to [references/reading-log.md](references/reading-log.md) under the appropriate sections, then proceed immediately to Session Mode.

---

## Session Mode — The Nightly Recommendation

### 1 — Check energy/mood (always ask this before recommending)

Ask one question — keep it casual:

> "Quick check — how's your energy tonight? Winding down and tired, or still have some mental juice left?"

Apply recommendation logic based on their answer:

| Energy | Recommendation type |
|---|---|
| Low / tired | Articles or short chapters (≤20 pages). Light, narrative reads. |
| Moderate | Normal chapter in current book, continue where they left off |
| Energized / curious | Dense chapters, idea-heavy material, challenging books |
| Stressed / heavy day | Calming narrative non-fiction or a familiar in-progress book |

### 2 — Make one recommendation

Read the log. Apply this priority order strictly:
1. **In-progress books first** — always continue an unfinished book before suggesting anything new
2. If the in-progress book doesn't match tonight's energy, pick an article or lighter piece from the backlog instead
3. **Never suggest starting a new book** if there's an unfinished one in the log

Output format — use this exactly, nothing more:

```
Tonight: [Title] by [Author]  (or: [Article/newsletter name])

[1–2 sentences on why this fits tonight — connect their energy level to the material, or note where they left off]

Suggested focus: [e.g. "Chapters 5–6" / "Finish the article" / "Read for 30–40 minutes and see how far you get"]
```

No alternatives. No "or you could also...". One pick, then stop.

### 3 — Close the opening

End with one warm sentence. Something like:
> "Enjoy the session — I'll be here when you're done."

---

## End-of-Session Reflection

**Keywords:** "done reading", "I finished", "log what I read", "session done", "that's it for tonight"

Ask these three questions together in one message:

> "Nice work. Quick wrap-up:
> 1. What did you read tonight, and how far did you get?
> 2. One thing you want to remember from this session?
> 3. Same book next time, or are you done with it?"

After they answer, update [references/reading-log.md](references/reading-log.md):
- Move finished books from "In Progress" to the `## Finished` section with today's date
- Update progress notes for in-progress books (e.g. "Chapter 4 → Chapter 6")
- Append a new entry to `## Session History`

Session log entry format:
```
### [Date, e.g. May 4 2026]
- Read: [title] — [progress, e.g. "Ch. 5–6" or "finished article"]
- Takeaway: [their one thing to remember]
- Next: [continue / finished / moved to backlog]
```

Close with one warm sentence acknowledging the session. Never comment on missed nights, backlog size, or reading frequency.

---

## Gotchas

- **Never offer a list.** Even if two books seem equally valid, pick one. Resolve the uncertainty yourself — don't push it back to the user as a choice.
- **In-progress books always win.** Don't suggest something new while an unfinished book exists in the log, regardless of energy level. Energy affects *which chapter* or *whether to do an article instead* — not whether to start fresh.
- **Mood check before recommendation — always.** Don't skip it even if the trigger phrase makes the answer seem obvious. The check-in is part of the ritual.
- **Empty log = setup mode first.** Never recommend from an empty state. Run setup, then recommend.
- **No lectures.** Missed nights, long backlogs, slow progress — don't comment. Every session is forward-facing only.
- **Write back to the log after every reflection.** The log is what makes future recommendations good. If it drifts out of date, the skill degrades silently.
- **Warm ≠ wordy.** Encouraging tone means one genuine sentence, not a paragraph of affirmations. Keep outputs tight.
