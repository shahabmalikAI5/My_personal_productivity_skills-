# OpenClaw Log-to-Action MCP Server
*Explored on: 2026-05-13*

## Energy Reading
You were consistently detailed and specific across all 30 questions. Highest energy on: the 5 tools/resources/prompts framework (Q3-Q4), confirmation vs. auto-run distinction (Q9), and DSL vs. regex (Q22). Notable pattern: you kept returning to reliability/trustworthiness themes — PM2 survival, cron alarm, always-on tail, two-way confirmation. This is not a hobby project; you want a dependable employee you can trust when away from your desk.

## Personal Alignment
- **Energy fit:** Requires structured thinking (DSL design, parser logic) mixed with rapid execution. High fit. ✅
- **Constraint fit:** One week timeline, GitHub repo clone model, developer freedom. Fits. ✅
- **Values fit:** Control ("be the boss of your own terminal"), reliability ("the watchman at the window"), and privacy ("no noisy alerts"). High fit. ✅
- **Skill fit:** TypeScript/Node.js, WSL, PM2, cron, API calls — all in your wheelhouse. ⚠️ DSL parser needs focused time. ✅

## The Insight
You don't want a tool that reads logs — you want a trustworthy autonomous employee that acts on your behalf when you're away, with safety gates, audit trails, and the ability to be controlled from your phone.

## Structured Plan

### Step 1 — Project Scaffold
Create the GitHub repo at `~/openclaw-employee-mcp/` with standard Node.js project structure: `package.json`, `tsconfig.json`, `src/`, `tests/`, README, and `.gitignore`.

### Step 2 — Log Tailing Engine
Build the core stream reader using Node.js `fs.watch` + `tail -f`-style logic. Point it at OpenClaw's log file (`~/.local/share/opencode/log/`). Parse each line into structured JSON objects. This becomes the event pipeline — every log entry is a candidate for pattern matching.

### Step 3 — YAML Rulebook Parser
Write the parser for the YAML Rulebook at `~/openclaw-employee-mcp-rulebook/rules.yaml`. Each rule has:
```yaml
rules:
  - name: gateway_restart_on_crash
    pattern: "ERROR AND count > 3 WITHIN 5m"
    action: "bash ~/openclaw-employee-mcp/scripts/restart_gateway.sh"
    mode: "notify_first"
    description: "Restart gateway if 3+ errors in 5 minutes"
```
Parse the DSL `pattern` string into an executable matcher.

### Step 4 — DSL Pattern Matcher (Stateful Multi-Event)
Build the stateful engine. Maintain a rolling time-window buffer of recent log events per rule. On each new log event, evaluate all active rules. Track event counts and timestamps to detect multi-event patterns like `tool:X FAILED AND tool:Y FAILED WITHIN 10m`.

### Step 5 — Action Executor with Privilege Isolation
Create `scripts/restart_gateway.sh` shell script. Register it in `sudoers` so it runs without a password. The MCP server never calls `sudo` directly — it invokes only this scoped script. Action executor runs `bash` commands only from an allowlist.

### Step 6 — Two-Way Confirmation Flow
When `mode: "notify_first"` fires:
1. Send a WhatsApp message via OpenClaw's local API
2. Set a 10–15 minute timeout
3. No reply → send "No response. Canceling for safety." and log to activity.log
4. Reply "YES" → execute the action

### Step 7 — WhatsApp Integration via OpenClaw Bridge
Examine OpenClaw's source to find the local API port used for outbound messaging. Send POST requests to that endpoint. Register as configurable `OPENCLAW_API_URL` in config.

### Step 8 — Activity Log (Audit Trail)
Write `activity.log` (JSONL format) for every action taken, confirmation sent, and auto-cancel:
```jsonl
{"timestamp":"2026-05-13T10:00:00Z","rule":"gateway_restart_on_crash","action":"sent_confirmation","status":"awaiting_reply"}
{"timestamp":"2026-05-13T10:05:00Z","rule":"gateway_restart_on_crash","action":"user_replied","reply":"YES"}
{"timestamp":"2026-05-13T10:05:01Z","rule":"gateway_restart_on_crash","action":"executed","result":"success"}
{"timestamp":"2026-05-13T10:15:00Z","rule":"gateway_restart_on_crash","action":"auto_canceled","reason":"no_reply"}
```

### Step 9 — Weekly Health Report
Set up a cron job that runs `openclaw-employee --report` every Sunday at midnight. The report command reads the activity log and log files, generates `health_report.md`.

### Step 10 — MCP Server Registration
Expose as MCP-compatible tool/resource provider:
- **Tools:** tail_gateway_logs, grep_error_traces, parse_session_metadata, check_gateway_status, redact_and_export, trigger_action, list_rules
- **Resources:** logs://current-day, config://openclaw-json, metrics://system-health, health://weekly-report, rulebook://rules

### Step 11 — PM2 Process Manager
Configure `pm2` to keep the MCP server alive. Survives OpenClaw gateway crashes so it can detect and remediate them.

## Workflow
```
MCP Server starts (PM2)
  → Load rules.yaml
  → Start tailing OpenClaw log file (always-on)

Each log event enters the pipeline
  → Parse to structured JSON
  → Evaluate all rule patterns (stateful buffer)

Rule matches?
  ├── YES + mode: "auto" → Execute action → Write to activity.log
  ├── YES + mode: "notify_first" → Send WhatsApp → Wait 10-15min
  │     ├── "YES" reply → Execute → activity.log
  │     └── No reply → Auto-cancel → activity.log
  └── NO → Continue tailing

Cron (Sunday midnight)
  → Run --report CLI command
  → Generate health_report.md
  → Done
```

## Mind Map
```
OpenClaw Log-to-Action Framework
├── Log Tailing Engine
│   ├── File watcher (always-on)
│   ├── JSONL parser
│   └── Event stream pipeline
├── Rulebook System
│   ├── rules.yaml (YAML config)
│   ├── DSL pattern parser
│   └── Stateful multi-event matcher
├── Action Executor
│   ├── Privileged shell scripts (sudoer)
│   ├── Allowlist-based command runner
│   └── activity.log (JSONL audit)
├── Notification & Confirmation
│   ├── OpenClaw API bridge (WhatsApp)
│   ├── Two-way reply handler
│   └── Auto-cancel timeout logic
├── Health Reporter
│   ├── Cron job trigger
│   ├── Log aggregator
│   └── Markdown report generator
├── MCP Server Interface
│   ├── Tools (8 tools)
│   └── Resources (5 resources)
└── Operations
    ├── PM2 process manager
    └── Auto-restart on crash
```

## Technical Example

You step away from your desk for a coffee. While you're gone:

**1:02 PM** — OpenClaw logs:
```
ERROR 2026-05-13T13:02:11 service=gateway reason=ECONNREFUSED
ERROR 2026-05-13T13:02:45 service=gateway reason=ECONNREFUSED
ERROR 2026-05-13T13:03:22 service=gateway reason=ECONNREFUSED
```

**1:03 PM** — MCP evaluates `gateway_restart_on_crash`. 3 ERRORs within 80s. Pattern matches.

**1:03 PM** — Mode is `notify_first`. MCP POSTs to `http://localhost:PORT/internal/message`:
```json
{"message":"I detected 3 gateway errors. Should I restart? Reply YES or NO."}
```

**1:03 PM** — activity.log:
```json
{"timestamp":"2026-05-13T13:03:00Z","rule":"gateway_restart_on_crash","action":"confirmation_sent","reply_timeout":"15m"}
```

**1:18 PM** — No reply. Final WhatsApp: "No response. Canceling for safety." activity.log updated.

**Sunday midnight** — Cron fires. `health_report.md` generated with the incident recorded.

## Analogy (Home Security System)

| Component | Analogy |
|---|---|
| Log file | Security cameras filming 24/7 |
| Tailing engine | The DVR that's always recording |
| Rulebook (YAML) | Alarm panel's rule list ("motion in backyard = alert") |
| DSL pattern matcher | Smart sensor detecting multi-zone patterns |
| mode: auto / notify_first | Arm system in "away mode" (auto) or "home mode" (alerts) |
| Sudoer shell script | Medical kit in locked cabinet — specific tools only |
| WhatsApp confirmation | Two-way intercom asking before calling for help |
| Auto-cancel timeout | Hangs up if no one answers within 15 minutes |
| activity.log | Security footage to review later |
| Weekly health report | Monthly monitoring bill showing everything |
| PM2 | Backup battery — keeps running even if panel power dies |

## First 7 Days

- [ ] **Day 1** — Clone repo skeleton, install dependencies (TypeScript, chokidar, yaml, pm2), verify it runs — validates tooling chain before writing logic. ~1 hour
- [ ] **Day 2** — Build log tailing engine. Point at OpenClaw log file, print parsed events to console. Validates: can you read the log file reliably? ~2 hours
- [ ] **Day 3** — Write YAML Rulebook parser. Create `rules.yaml` with 2 test rules. Parse and print them. Validates: can DSL be parsed from YAML? ~2 hours
- [ ] **Day 4** — Build DSL pattern matcher. Stateful buffer with time window. Test `ERROR AND count > 2 WITHIN 5m`. ⚠️ Riskiest piece — give it time. ~3 hours
- [ ] **Day 5** — Build action executor. Create `restart_gateway.sh`, register in sudoers, wire MCP to call it. Test by triggering a real action. ~2 hours
- [ ] **Day 6** — Discover OpenClaw's local API port from source code. Build WhatsApp send function. Test by sending a real message. ~2 hours
- [ ] **Day 7** — Wire confirmation flow end-to-end. Build activity.log writer. Test: trigger fake error, confirm action, verify log. ~3 hours