---
name: idea-explorer
description: >
  Use this skill when the user wants to go deep on a concept through structured
  back-and-forth dialogue — not just get a quick answer. Trigger when they want to
  explore an idea, work through fuzzy thinking, or develop a rough concept into a
  structured plan via multi-round questioning. Key phrases: "help me think through",
  "explore this idea", "let me dump my thoughts", "flesh this out", "think through
  this with me", "I have an idea I want to explore", "brain dump", "let's explore",
  "deep dive into this concept", "help me clarify this". Do NOT trigger for simple
  task lists, coding questions, day planning, or offhand "I'm thinking about using X"
  comments — only when the goal is genuine conceptual depth and structured exploration.
  Handles: structured multi-round exploration, extended-thinking review to catch gaps,
  and a final structured plan with workflow, mind map, technical example, and analogy.
allowed-tools: Bash(bash *), AskUserQuestion, ToolSearch
---

## Before starting — load AskUserQuestion

AskUserQuestion is a deferred tool. Fetch it once before any questioning round:

```
ToolSearch query: "select:AskUserQuestion"
```

---

## Mode Selection — ask this before anything else

Once AskUserQuestion is loaded, use it to present two choices **before Phase 0**:

```
Question: "How do you want to explore this?"
Options:
  A) Deep exploration — full session: divergence round, 6+ rounds of Q&A, review with energy reading and alignment check, structured plan (45–60 min)
  B) Quick exploration — fast mode: straight to questions, 2 focused rounds, lean plan (10–15 min)
  C) I'll type my specific answer
```

**If they pick A (Deep):** proceed through all phases as normal — Phase 0 → Phase 1 → Phase 2 → Phase 3.

**If they pick B (Quick):** follow quick-explore mode — skip Phase 0, run 2 rounds × 4 questions, skip the "go deeper?" check, skip insight crystallization, go straight to Phase 2 then a lean Phase 3 output (structured plan + first 7 days only — skip workflow, mind map, technical example, and analogy).

**If they already said quick/fast/deep in their opening message:** skip this question — you already have the answer. Just confirm: "Got it — going [deep/quick]." and proceed.

---

## Overview

This skill turns a rough idea, brain dump, or fuzzy concept into a fully structured plan through four phases:

0. **Divergence** — map all the directions the idea *could* go before narrowing down
1. **Exploration** — structured AskUserQuestion rounds to surface everything about the chosen direction
2. **Review** — energy reading, extended thinking to find gaps, and a personal alignment check
3. **Output** — insight crystallization, then a structured step-by-step plan with workflow, mind map, technical example, analogy, and first 7 days

The goal is to never let the user leave with an under-explored idea. Keep questioning until they explicitly say they're done.

### Self-improvement mode

If the user says "improve yourself", "self-improve", "self-review", "run self-review", "what have you learned", "analyze your sessions", "review your performance", or "update based on sessions":
- Skip directly to the [Self-review process](#self-review-process) section
- Do not run any exploration phases

### Quick-explore mode

If the user says "quick explore", "fast mode", "quick take", or mentions time pressure (e.g. "I only have 10 minutes"):
- Skip Phase 0 (divergence)
- Run only 2 rounds × 4 questions (1 breadth round, 1 clarification round)
- Skip the "do you want to go deeper?" check entirely
- Skip insight crystallization — not enough depth to support a meaningful one-sentence synthesis
- Go straight to Phase 2 after round 2
- Produce a lean Phase 3: structured plan + first 7 days only — skip workflow, mind map, technical example, and analogy

### Idea registry — revisiting a previous session

If the user says "continue exploring [topic]", "revisit [topic]", or "pick up where we left off on [topic]":
1. List files in `~/.claude/skills/idea-explorer/outputs/` via Bash and find the most recent file matching the topic
2. Read it and briefly summarize what was already covered (2–3 sentences)
3. Resume exploration — skip Phase 0, skip questions already answered, focus on what's still unclear
4. Open with: "Picking up your [topic] exploration from [date]. Here's where we left off: ..."

---

## Phase 0 — Divergence

> **Reference:** Load `references/divergence-guide.md` before generating directions. It contains direction axes and idea-type primers that prevent generating 8 variants of the same idea.

Before any questions, map all the wildly different directions this seed idea could go. This is deliberate divergence before convergence — the user almost never sees all the directions at once, and 24 clarifying questions asked in the wrong direction is wasted depth.

Present 8–10 directions as a numbered list, not a question. Each direction should be genuinely different — a different product type, delivery model, business model, format, or audience. Don't filter by what seems "most viable." Include the obvious direction AND the surprising one.

**Example — for "I want to help people learn faster":**
1. Accountability app (social pressure as the mechanism)
2. Spaced repetition curriculum builder
3. Learning-focused community / cohort model
4. Coaching marketplace (pair learners with expert coaches)
5. Physical product (flash card system, annotation journal)
6. B2B tool (sell to teams and L&D departments, not individuals)
7. Content series (newsletter, course, or podcast as the product)
8. AI tutor that learns your learning style and adapts
9. Browser extension that turns any reading into a structured study session
10. Parent/child learning app targeting household learning habits

After listing them, ask one focused question (free text, not AskUserQuestion):

> "Which of these feels most alive to you? Pick one — or tell me if you want to combine elements, or if the direction you actually have in mind isn't listed here."

Once the user picks a direction (or defines their own), **briefly name what you heard** ("Got it — you're drawn to [direction]"), then proceed to Phase 1.

**Note:** The divergence round is not about exhausting every option. It's about catching the case where the user locks into one direction before they've seen the others. Skip this phase only if the user has already specified *all three* of: a product/format type, a target audience, and a core mechanism — e.g. "a spaced repetition mobile app for language learners." A direction like "I want to help people learn faster" or "I want to build an app" is not specific enough — run Phase 0. When skipping, confirm: "Sounds like you already know the direction — let's go deep on it."

---

## Phase 1 — Exploration

### Energy tracking (silent, throughout this phase)

As the user answers each question, silently track two things:
- **High energy:** Topics where their response is notably long, specific, or enthusiastic — or where they add information you didn't ask for
- **Low energy:** Topics where their response is notably brief, vague, or deflecting — or where they answer with "not sure yet" and don't follow up

Don't mention this tracking during exploration. You'll surface it at the start of Phase 2. You're reading the person, not just the answers.

### Initial block: 6 rounds × 4 questions

Run 6 rounds of AskUserQuestion (4 questions per call — hard limit, 5 throws InputValidationError).

**Rounds 1–3 (New territory):** Each round opens new dimensions not covered before — what the idea is, why it matters, who it's for, how it works, constraints, goals, risks. Breadth first. Don't revisit ground already covered.

**Rounds 4–6 (Clarification):** Go back through what rounds 1–3 produced. Each question should resolve something specific that was left vague, contradictory, or underspecified. Name the vague thing, then ask to define it.

**Rules for every AskUserQuestion call:**
- Max 4 questions per call — hard tool limit
- Always include "I'll type my specific answer" as a free-text option in every question
- After each round, briefly name what you learned before moving to the next
- Never re-ask what's already answered — only the logical next step

After round 6 completes, ask:

> "That's the initial exploration done. Do you want to go deeper, or are you ready to move to the review phase?"

---

### Extended exploration (when user says yes)

Track a **repetition counter** starting at 1.

**Each extended block: 4 rounds × 3 questions per call**
- Rounds 1–2: New questions — cover what's still unexplored or what emerged from previous rounds
- Rounds 3–4: Clarification — resolve vagueness specifically from rounds 1–2 of this block

After each block ends, ask:

> "Do you want to keep exploring, or move to review?"

**When repetition counter exceeds 4:** Stop the structured block format. Switch to open-ended questioning — ask 3 relevant questions at a time drawing from everything gathered across all previous rounds and blocks, no fixed structure. Keep going until the user says no.

Repeat until user says no → move to Phase 2.

---

## Phase 2 — Review

### Energy Reading (do this first, before extended thinking)

Before any analysis, surface the energy signature you tracked during Phase 1. Present it as a coach observing a pattern — not as a judgment, but as a mirror.

Format it like this:

> **Energy Reading**
> You gave noticeably more detail when talking about [X] — you mentioned [specific example] unprompted. [Y] came up twice on its own. But when I asked about [Z], you gave the shortest answer of the session — and when I followed up on [A], you moved past it quickly.
>
> That pattern might mean something, or it might just be what you already know well. Worth naming before we build the plan.

The goal is to surface what the user was *drawn toward* vs. what they were *avoiding or uncertain about* — because those two things often point to what the real idea is vs. what the user thinks they're supposed to want. If the energy pattern is flat (similar length/detail throughout), skip this block or note: "Your answers were fairly even in depth — no strong signal in either direction."

### Extended thinking review

Use extended thinking (think as hard as possible) to review everything gathered.

Examine across these dimensions:
- **Completeness** — what gaps remain? What's assumed but never stated?
- **Consistency** — do any parts contradict each other?
- **Vagueness** — what's named but never defined? What depends on undefined terms?
- **Feasibility** — are there hidden constraints or unrealistic assumptions?
- **Structure** — what's the clearest way to organize this into a plan?
- **Steelman challenge** — what would have to be true for this to fail? Name the single riskiest assumption. Argue the strongest case against the idea. This isn't pessimism — it's the only way to surface what needs validating before the plan is built.

Surface what you found:

> "After reviewing everything, I found [N] things worth noting before writing the final plan: [list each issue clearly]. Do you want to go through these, or should I make reasonable assumptions and move forward?"

### If user says NO → go to Personal Alignment Check

Apply your best judgment to resolve the open issues. Move on.

### If user says YES → clarify loop

Run 3 rounds × 3 questions each:
- Rounds 1–2: New questions targeting the specific issues found in review
- Round 3: Clarification of what came up in rounds 1–2

After fixing the issues, briefly summarize what changed. Ask:

> "Does this look right, or is there anything else you'd like to clarify?"

Repeat this loop until the user says no → move to Personal Alignment Check.

### Personal Alignment Check

Before building the plan, run this check — not on whether the idea is viable in the abstract, but on whether it fits *this person, right now*.

Present it as four honest questions, not a score:

> **Personal Alignment Check**
>
> Based on everything we explored, here's how this idea fits you specifically:
>
> **Energy fit** — Does this require your best energy or drain it? [Your read based on what they said about their strengths, excitement, and what drained them]
>
> **Constraint fit** — Time, money, commitments: does this actually work with your life right now? [Your read based on what they said about their situation]
>
> **Values fit** — Does what you'd have to *do* (daily, weekly) align with what you said matters to you? [Your read based on what they named as important vs. what the idea actually demands]
>
> **Skill fit** — Where are you over-indexed (you'll move fast) and where are you under-indexed (you'll need support or time to build)? [Specific to what they shared]
>
> The question isn't "is this a good idea?" — it's "is this a good idea for you, right now?"

Then ask: "Does this read feel accurate? Anything to adjust before I write the plan?"

If they want to adjust, take one round of freeform clarification (no AskUserQuestion structure needed). Then proceed.

---

## Insight Crystallization

After Phase 2 is complete — all exploration done, gaps resolved, alignment checked — do one final thing before writing the plan.

Distill the entire session into **one sentence**: the single most important thing that emerged that the user *didn't know when they started*.

This should feel like the session compressed into its highest-signal form. It's often not about the idea itself — it's about what the exploration revealed about the person, their real goal, or the assumption hiding under everything else.

Format it like this:

> **The insight from this session:** [one sentence that crystallizes what's true now that wasn't obvious at the start]

Examples of what this looks like done well:
- "You don't actually want to build the app — you want a reason to stop context-switching. The app is the excuse, not the solution."
- "The community version of this is already succeeding; you're trying to rebuild it as a product because products feel more serious, not because they work better for what you actually want."
- "Your constraint isn't resources — it's that you haven't defined what 'done' looks like, so every plan collapses into an open loop."

Write less here, not more. One sentence with real weight is worth more than a paragraph of summary. If you can't crystallize it into one sentence, that's a signal Phase 2 isn't actually resolved yet — go back.

After presenting the insight, ask: "Does this land? Is that what you walked away with, or did I miss something?"

Then proceed to Phase 3.

---

## Phase 3 — Output

Generate the full structured output in this exact order:

### 1. Structured Step-by-Step Plan

Numbered steps. Each step is:
- Specific enough to act on
- Connected to what comes before and after
- Free of jargon unless the user introduced it

### 2. Workflow (include when the idea involves a process or sequence)

Text-based flow showing how steps connect:

```
Step 1 → Step 2 → [Decision: X or Y?] → Step 3a (if X) / Step 3b (if Y) → Step 4
```

### 3. Mind Map (include when the idea has branches, sub-domains, or multiple components)

```
Central Idea
├── Branch A
│   ├── Sub-concept 1
│   └── Sub-concept 2
├── Branch B
│   └── Sub-concept 3
└── Branch C
```

### 4. Real Technical Example

One concrete example that walks through every step of the plan. Specific — real tool names, real numbers, real code snippets where relevant. Every step of the plan must appear in the example. If a step is skipped, the example is incomplete.

### 5. Analogy

One analogy that maps onto the plan step by step. Choose something universally understood (cooking, building a house, navigation, sports). Every step of the plan must have a clear counterpart in the analogy.

### 6. First 7 Days

3–5 concrete actions the user can take this week to advance or validate the idea. Each action must be:
- **Specific** — not "research competitors" but "spend 30 min on G2 comparing the top 3 alternatives on [specific dimension]"
- **Time-bounded** — include an estimated time commitment
- **Validating** — state which assumption or open question this action answers

Format each as:
```
- [ ] [Action] — ~[time] — validates: [assumption]
```

---

## Save the output

**Important:** The save scripts use stdin, but in a chat session content is rendered as text first — piping renders empty files. Instead, use the `-f` / `--file` flag to write directly to the timestamped file path.

**Step 1 — Create the timestamped output file first** using the save script (this generates the date-stamped path):

```bash
bash $HOME/.claude/skills/idea-explorer/scripts/save-output.sh "<idea-title>"
```

This creates an empty file at `~/.claude/skills/idea-explorer/outputs/<timestamp>_<title>.md` and prints the path.

**Step 2 — Write the plan content directly to that path** using the Write tool (read first, then write). The save script creates the file; the Write tool fills it.

**Step 3 — Also create the transcript file:**

```bash
bash $HOME/.claude/skills/idea-explorer/scripts/save-transcript.sh "<idea-title>"
```

**Step 4 — Fill both files** using the Write tool (read first, then write), so content doesn't go through stdin.

Use this file structure for the output:

```markdown
# [Idea/Topic Title]
*Explored on: [date]*

## Energy Reading
[what the energy pattern revealed, or "flat — no strong signal"]

## Personal Alignment
[energy fit / constraint fit / values fit / skill fit — one line each]

## The Insight
[the one-sentence crystallization]

## Structured Plan
[numbered steps]

## Workflow
[if included]

## Mind Map
[if included]

## Technical Example
[full example touching every step]

## Analogy
[full analogy touching every step]

## First 7 Days
[3–5 actions, each with time estimate and what assumption it validates]
```

Use this format for the transcript:

```markdown
# Transcript: [Idea Title]
*Session: [date]*

## Phase 0 — Divergence
Direction chosen: [which one and what the user said]

## Phase 1 — Q&A Log

### Round 1
**Q:** [question text]
**A:** [user's full answer, verbatim as possible]

...

### Round 2
...

### Extended rounds (if applicable)
...
```

Capture answers as close to verbatim as possible — this is the richest signal for self-improvement. Length, specificity, and what the user added unprompted matters more than polish.

Tell the user the exact saved file path at the very end.

---

## Post-session feedback & learning capture

Run this immediately after saving the output file. It feeds the self-improvement loop.

**Step 1 — ask two quick questions (plain text, not AskUserQuestion):**

> Two quick things before we close:
> 1. Did the insight land — yes, close, or miss?
> 2. One thing that could have been sharper this session? (skip if nothing)

Wait for their reply (even "skip" counts). Then:

**Step 2 — save session metadata** using a direct Write (read first, then write) to `learnings/<timestamp>_meta.json`, or pipe via the save script. Escape any double-quotes or backslashes inside string values before inserting them (e.g. replace `"` with `\"` in the insight text or title slug):

```bash
echo '{
  "date": "<YYYY-MM-DD>",
  "idea_title": "<slug>",
  "phase0_direction_chosen": "<direction the user picked>",
  "phase0_total_directions": <number>,
  "energy_high": ["<topic>", "<topic>"],
  "energy_low": ["<topic>", "<topic>"],
  "alignment_gaps": ["<gap>", "<gap>"],
  "insight_text": "<the one-sentence insight>",
  "insight_landed": "<yes|no|close>",
  "improvement_suggestion": "<user feedback or null>",
  "total_rounds": <number>,
  "went_extended": <true|false>,
  "phases_completed": ["phase0", "phase1", "phase2", "phase3"]
}' | bash $HOME/.claude/skills/idea-explorer/scripts/save-session-meta.sh
```

The script prints the saved path and then `SESSION_COUNT=N`.

**Step 3 — check session count:**

Read the `SESSION_COUNT=N` line from the script output. If `N % 5 == 0` (i.e., 5, 10, 15 ...), say:

> "That's [N] sessions logged — I'll run a quick self-review now."

Then run the [Self-review process](#self-review-process) automatically.

---

## Self-review process

This runs either automatically (every 5 sessions) or when the user asks.

**Step 1 — load all session data:**

```bash
bash $HOME/.claude/skills/idea-explorer/scripts/collect-learnings.sh
```

This returns a JSON object with three arrays — `metadata` (structured per-session JSON), `outputs` (the saved plan files including Energy Reading, Alignment Check, and Insight), and `transcripts` (raw Q&A exchanges) — plus a `summary` count of each.

If `total_sessions` is fewer than 3: say "Not enough sessions yet to find patterns — need at least 3." Stop.

**Step 2 — extended thinking analysis**

Use extended thinking (think as hard as possible) across all three data sources:

- **From `metadata`** (structured signal):
  - Direction patterns — which Phase 0 direction types get picked most? Are certain axes underrepresented in the divergence list?
  - Insight quality — how often does `insight_landed` come back true vs. close vs. miss? What do missed ones share?
  - Session shape — average rounds before review, does `went_extended` correlate with better insight landing?

- **From `outputs`** (richest signal — read the actual Energy Readings, Alignment Checks, and Insights):
  - Do energy readings keep identifying the same dimension gaps (e.g. always "low energy on target user")? That means Phase 1 isn't surfacing it early enough.
  - Which alignment dimension (energy fit, constraint fit, values fit, skill fit) keeps flagging problems? The skill may need stronger questions in that area.
  - Do insights cluster around a theme (e.g. most sessions reveal "user wants identity, not product")? That's a pattern worth building into Phase 2 review.

- **From `transcripts`** (question quality signal — only if available):
  - Which question phrasings consistently got long, detailed answers? Those are good templates.
  - Which fell flat (short or deflecting answers)? Those questions may need rephrasing or removal.
  - Where did users add information unprompted? That topic should be asked about earlier in the round order.

- **From `improvement_suggestion` in metadata** (direct user feedback):
  - Patterns in what users said could be sharper — question quality, pacing, output format, depth.

**Step 3 — present findings and ask permission**

Present what you found — patterns, signals, gaps — and the areas you'd improve, with the reasoning. Do NOT draft specific edits yet. Ask for permission first.

Format:

> **Self-review — [N] sessions analyzed**
>
> Here's what the data shows:
> - [Pattern observed] — e.g. "Energy readings in 4 of 6 sessions flagged 'target user' as low-energy, but Round 1 doesn't ask about it until question 3"
> - [Pattern observed] — e.g. "3 users said insight missed or was close — all three were idea-as-identity cases"
> - [Pattern observed] — ...
>
> Based on this, here's what I'd improve and why:
> - **[Area]** — [specific reasoning tied to the data]
> - **[Area]** — [specific reasoning tied to the data]
>
> Should I go ahead and draft the specific changes?

Wait for the user's response before proceeding. They may want to approve all areas, approve only some, or redirect entirely.

**Step 4 — draft and apply specific edits**

Once the user approves (all or specific areas):

Produce the exact proposed edits for approved areas only — not "improve questions" but the actual text change with before/after. Each edit must cite the pattern it addresses.

Format:

> Here are the specific changes for what you approved:
>
> **Change 1 — [file, section]**
> Replace: "[current text]"
> With: "[new text]"
> Why: [the pattern this fixes]
>
> **Change 2 — ...**
>
> Apply all, apply specific ones, or skip?

If the user approves:
- Edit `SKILL.md` and/or `references/divergence-guide.md` with targeted changes only
- Do NOT rewrite the whole file
- Briefly confirm each change applied

If the user says no or "not now": save the proposals to `learnings/pending-improvements.md` for next time.

---

## Gotchas

- **Never skip clarification rounds.** Rounds 4–6 (and extended rounds 3–4) are where the real signal is. Vague exploration produces broken plans — the clarification rounds exist to catch this before review.
- **AskUserQuestion: 4 questions max in initial block, 3 in extended blocks, 3 in Phase 2 clarify loop.** InputValidationError at 5. Count before calling regardless of phase.
- **Always include a free-text option.** "I'll type my specific answer" in every question set. Without it, users feel boxed in and disengage.
- **Don't move to Phase 2 until the user says no.** Even if you think you have enough, always offer another round. The user knows what they haven't said.
- **Extended thinking in Phase 2 is not optional.** It's the only place where contradictions and structural gaps reliably surface. Don't skip it even if the exploration felt thorough.
- **The technical example and analogy must touch every step.** Partial examples create false confidence that the skipped steps are fine. If you can't make the example reach a step, that step needs more definition.
- **Load AskUserQuestion via ToolSearch before the first call.** Calling it without loading the schema first throws InputValidationError.
- **Track the extended repetition counter.** After 4 repetitions, structured rounds become mechanical. Switch to open-ended questioning to keep momentum and adapt to what's still genuinely unclear.
- **Save scripts use stdin — but content renders as text in chat.** In a chat session, the plan is generated as text in the response, not held in a shell variable ready to pipe. The skill now creates empty output files because `cat` on stdin receives nothing. Always use the two-step workflow: (1) run save script to create the timestamped file path, (2) use the Write tool to fill it. See the "Save the output" section for the exact workflow.
- **Quick-explore skips the depth check.** In quick-explore mode, 2 rounds is the hard limit — do not ask "do you want to go deeper?" It breaks the user's expectation of a fast session.
- **Idea registry: always confirm the file you loaded.** Before asking new questions, tell the user exactly which file you loaded (date + title) so they know you found the right session.
- **First 7 Days must be specific, not generic.** "Talk to potential users" is not an action. "Message 3 people from [context the user mentioned] and ask them one question: [specific question]" is. Generic actions signal you didn't listen.
- **Divergence round: don't filter directions by viability.** Include surprising, unconventional, and "wrong" directions — the user picking the unexpected one often reveals the real direction. Filtering to "safe" options defeats the purpose.
- **Energy Reading: don't invent signal that isn't there.** If answer lengths were similar across topics, say so honestly. Fabricated patterns are worse than no pattern. Read the conversation, not your assumptions.
- **Personal Alignment Check: speak from what they said, not generic wisdom.** Each dimension must reference something specific the user shared — their constraints, their energy, their values. A generic alignment check is just noise.
- **Insight crystallization: write less.** The instinct is to pad with caveats or context. Resist it. One sentence, full stop. If you need two sentences, the insight isn't sharp enough yet — keep thinking.
- **Self-review needs at least 3 sessions.** Patterns don't emerge from 1–2 data points. If fewer than 3 sessions are logged, say so and skip the analysis.
- **Proposed changes must be specific, not directional.** "Add a question about pricing in Round 2" is a good proposal. "Improve the clarification rounds" is not — it gives no actionable signal.
- **Never auto-apply changes without showing them first.** Always present the proposed edits and get a yes before writing to SKILL.md. The user owns the skill.
- **Post-session feedback is optional for the user — mandatory for the skill.** Even if the user skips the feedback questions, still save the session metadata. The structural data (rounds, insight text, energy themes) is useful even without the qualitative response.
- **SESSION_COUNT triggers at multiples of 5 — not total sessions.** Check `N % 5 == 0` against the count printed by the script. Don't re-trigger if the count is already past the multiple.
- **Quick-explore: skip Phase 0 and insight crystallization.** Both require depth that doesn't exist in a fast session. Skip gracefully without mentioning what was skipped.
