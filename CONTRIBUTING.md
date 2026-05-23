# Contributing to My Personal Productivity Skills

Thank you for your interest in contributing! This guide explains how to contribute skills, improvements, and feedback to the project.

## Ways to Contribute

### 1. **Suggest Improvements**
Found a bug or have an idea to make a skill better? Open an issue with:
- Which skill is affected
- What the issue is (include examples if possible)
- Your suggested fix (if you have one)

### 2. **Report Evaluation Issues**
Run the evals and found unexpected results? Share:
- Which skill and which test case
- The actual vs. expected behavior
- Your environment (AI agent/model used, version, etc.)

### 3. **Create a New Skill**
Have a productivity workflow or habit you want to automate? Follow the [Creating a New Skill](#creating-a-new-skill) section below.

### 4. **Improve Existing Skills**
- Fix bugs in skill behavior
- Enhance question quality in idea-explorer
- Improve recommendation logic in evening-reading
- Add new workout exercises to workout-tracker
- Expand planning templates in plan-my-day

### 5. **Share Learnings**
Found a pattern in how the skills work? Documented a workflow that works well? Create an issue or discussion with:
- Your observation or workflow
- Why it matters
- How you'd suggest incorporating it

## Creating a New Skill

### Step 1: Plan Your Skill
Define:
- **Name** — short, kebab-case (e.g., `habit-tracker`, `focus-timer`)
- **Purpose** — what workflow does it support?
- **Activation triggers** — what phrases/keywords activate it?
- **Core behavior** — what does it do in each mode?
- **Reference files** — what user data does it read/write?

### Step 2: Create the Skill Directory

```bash
mkdir your-skill-name
cd your-skill-name
```

### Step 3: Write SKILL.md

Use this template:

```yaml
---
name: your-skill-name
description: >
  One-line description of what this skill does.
  Multi-line descriptions go here, wrapped at ~70 chars.
when_to_use: >
  "phrase 1", "phrase 2", "phrase 3", "activate on these keywords"
allowed-tools: Read, Write, Edit, Bash(bash *)
---

## Files — load on demand only

| File | Load when |
|---|---|
| [references/data.md](references/data.md) | **Always** — before every mode |

---

## Who this is for

[Brief description of the user and their workflow]

---

## Mode detection

- **Mode A** — user says X → do this
- **Mode B** — user says Y → do that
- **Default mode** — fallback behavior

---

## [Mode Name] Mode

[Detailed behavior for this mode, step by step]

---

## Gotchas

- **Never X.** [Why]
- **Always Y.** [Why]
```

Key sections:
- **Frontmatter** — name, description, activation triggers, allowed tools
- **Files section** — what gets loaded and when
- **Who this is for** — user profile and context
- **Mode detection** — how to pick the right behavior
- **Mode sections** — step-by-step behavior for each mode
- **Gotchas** — common mistakes and edge cases

### Step 4: Create Reference Files

Add `references/` directory and any data files your skill needs:
- User data (logs, lists, history)
- Configuration (settings, templates)
- Reference material (guides, examples)

Example:
```
your-skill-name/
├── SKILL.md
└── references/
    ├── user-data.md
    └── templates.md
```

### Step 5: Write Helper Scripts (Optional)

If your skill needs to save/load data, add `scripts/` directory:

```bash
your-skill-name/
├── SKILL.md
├── references/
└── scripts/
    ├── save-output.sh
    ├── load-data.sh
    └── cleanup.sh
```

### Step 6: Set Up Evaluation (Optional)

Create evaluation test cases in `evals/`:

```
your-skill-name/
├── evals/
│   ├── evals.json          # eval configuration
│   ├── run.sh              # script to run evals
│   └── workspace/          # generated results
```

### Step 7: Test Locally

Before submitting:
1. Test with a real user workflow
2. Verify reference files are read/written correctly
3. Check all activation triggers work
4. Run edge cases (empty state, errors, etc.)
5. Document any gotchas you discover

## Improving Existing Skills

### Fix a Bug

1. **Identify the issue** — which mode, which step, what's wrong?
2. **Update SKILL.md** — modify the behavior description or gotchas
3. **Update reference files** if needed
4. **Test the fix** — verify it works and doesn't break other modes
5. **Commit with a clear message:**
   ```
   Fix [skill-name]: [what was broken] → [how it's fixed]
   ```

### Enhance a Skill

Examples:
- **evening-reading** — add more recommendation logic, improve article matching
- **idea-explorer** — add new divergence directions, improve phase 2 review questions
- **plan-my-day** — add new planning templates, improve task prioritization
- **workout-tracker** — add new exercises, improve progression logic

Process:
1. Propose the enhancement in an issue first (get feedback before implementing)
2. Update SKILL.md with the new behavior
3. Test thoroughly
4. Run evals to check you didn't break anything
5. Commit and submit

## Testing & Evaluation

### Run Existing Evals

Each skill has evaluation tests. To run them:

```bash
cd [skill-name]/evals
bash run.sh
```

Check results in `workspace/` directory.

### Add New Test Cases

If you're fixing a bug or adding a feature, add a test case:

```bash
cd [skill-name]/evals
# Add your test to evals.json
# Run: bash run.sh
# Check results in workspace/
```

## Submission Process

### For Bug Fixes

1. Fork the repo
2. Create a branch: `git checkout -b fix/skill-name-issue`
3. Make your changes
4. Test thoroughly
5. Commit with a clear message
6. Push and open a Pull Request

### For New Skills

1. Fork the repo
2. Create a branch: `git checkout -b feature/new-skill-name`
3. Create your skill following the [Creating a New Skill](#creating-a-new-skill) guide
4. Add it to `README.md`
5. Test and evaluate
6. Push and open a Pull Request

### PR Checklist

- [ ] Skill has a clear, detailed `SKILL.md`
- [ ] `when_to_use` triggers are specific (not overly broad)
- [ ] All gotchas are documented
- [ ] Reference files are present and linked correctly
- [ ] Behavior is tested with real workflows
- [ ] README.md is updated (for new skills)
- [ ] Commit messages are clear and descriptive

## Code of Conduct

Be respectful and constructive. This project is for productivity and learning — keep discussions focused on that goal.

## Questions?

- Check existing issues first
- Look at similar skills for patterns
- Review the README.md overview
- Ask in a new issue if stuck

---

**Thank you for contributing!** Every improvement makes these skills more useful for everyone.
