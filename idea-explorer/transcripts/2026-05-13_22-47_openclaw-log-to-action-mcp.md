# Transcript: OpenClaw Log-to-Action MCP Server
*Session: 2026-05-13*

## Phase 0 — Divergence
Direction chosen: **10. Log-to-action framework** — "Not just reading logs, but triggering actions based on log conditions."

## Phase 1 — Q&A Log

### Round 1
**Q:** What problem does this solve? What's the main pain point — manual monitoring or recurring errors going unnoticed?
**A:** Manual monitoring that takes too much time, recurring errors that go unnoticed.

**Q:** Who is this for? Solo, small team, or any OpenClaw user?
**A:** Any OpenClaw user.

**Q:** What types of actions do you have in mind? Give 2-3 examples.
**A:** 5 Tools + 5 Resources + 5 Prompts framework. Tools: tail_gateway_logs, grep_error_traces, parse_session_metadata, check_gateway_status, redact_and_export. Resources: logs://current-day, config://openclaw-json, metrics://system-health, registry://active-channels, schema://log-format. 5 Prompts: Live Debugger, Privacy Guard, Performance Monitor, Config Auditor, History Hunter.

**Q:** What's the trigger condition?
**A:** Event-Driven Pushing via tail -f logic. WSL MCP server listens to log file reactively.

### Round 2
**Q:** How do you configure triggers?
**A:** Natural language to agent, agent updates Rulebook file. Combines ease of talking with permanence of config.

**Q:** Where do triggered actions execute?
**A:** Local hands + remote notification. Local execution + WhatsApp and email notifications.

**Q:** Technical preference for MCP server implementation?
**A:** TypeScript/Node.js.

**Q:** Local instance only or multi-user?
**A:** Local only.

### Round 3
**Q:** Comfort level with automated local actions?
**A:** Confirmation for big actions, automatic for small. Ask first for pm2 restart, auto-clear old logs.

**Q:** Notification noise-vs-signal balance?
**A:** Silent mode with error alerts. No summaries, just critical errors. Weekly health report file instead.

**Q:** Where should Rulebook live?
**A:** ~/openclaw-employee-mcp-rulebook/. Easy to edit with VS Code, keeps custom code safe on reset.

**Q:** Timeline?
**A:** Build this week.

### Round 4
**Q:** How categorize confirm vs. auto?
**A:** Explicit tagging in Rulebook. mode: "auto" or mode: "notify_first". Lets me trust incrementally.

**Q:** WhatsApp notifications — how?
**A:** Already linked and working with OpenClaw.

**Q:** Weekly health report — what to include?
**A:** Markdown format. Error counts, tool usage, action history. Human and AI readable.

**Q:** How does MCP detect conditions? Polling or push?
**A:** Event-Driven Pushing via tail -f. WSL MCP listens to log file. Reacts within seconds, not minutes.

### Round 5
**Q:** Confirmation flow for notify_first mode?
**A:** Two-Way WhatsApp. Send message asking YES/NO, wait for reply, execute on YES.

**Q:** Pattern matching engine?
**A:** Simple DSL. Plain English-style code like "IF ERROR AND count > 3 WITHIN 5m". Not regex.

**Q:** Install/deploy process?
**A:** GitHub repo clone. Open in VS Code, customize, see results instantly. Best for developer flexibility.

**Q:** Read-only resources or action-trigger only?
**A:** Both. Action-trigger for proactive work, resources for on-demand questions like health_report.md.

### Round 6
**Q:** Rulebook file format?
**A:** YAML. Gold standard config. Easy to type, AI reads perfectly, cleaner than JSON.

**Q:** Write action history back to Rulebook?
**A:** Separate activity.log file. Keep Rulebook clean as instructions only. Audit without clutter.

**Q:** Error detection patterns?
**A:** Complex conditions. Patterns like "Google Search tool failed 3 times in 5 minutes." Smart, not annoying.

**Q:** MCP server as plugin or separate process?
**A:** Separate PM2 process. Survives gateway crashes, can detect and restart gateway.

### Extended Round 1
**Q:** How does MCP send WhatsApp messages through OpenClaw?
**A:** Local API Endpoint. POST request to OpenClaw's local address, OpenClaw forwards to phone.

**Q:** Can DSL patterns reference multiple events?
**A:** Multi-Event Stateful Matching. Connect the dots — tool A fails AND tool B fails usually means internet down.

**Q:** Weekly report trigger?
**A:** Cron Job. Linux/WSL system alarm. Run openclaw-employee --report every Sunday at midnight.

### Extended Round 2
**Q:** Rulebook DSL formal syntax?
**A:** Formal YAML keys: pattern:, action:, mode:, description:. Parser prefers strict rules. AI doesn't confuse instructions vs. descriptions.

**Q:** Cron integration — CLI or self-trigger?
**A:** External script. Cron calls openclaw-employee --report. Keeps MCP lightweight, system alarm fires even if MCP busy.

**Q:** Start dormant or always-on?
**A:** Immediately Active (always-on tailing). Catch mistakes as they happen. Watchman at window from second server starts.

## Phase 2 — Clarifications

### Completeness clarification
**A:** Specialized shell script with sudo privileges. Tiny restart_gateway.sh with passwordless sudo. Only one specific lock. Never full sudo rights. Safer and professional.

### Consistency clarification
**A:** Auto-cancel + log entry. 10-15 min timeout, send "No response. Canceling for safety." message, write to activity.log. Safety > Action when away.

### Vagueness clarification
**A:** Discovery and Bridge Mode. Look at OpenClaw source code to find which port it uses for WhatsApp. Find the internal hook and bridge into it. Most custom part of the build.