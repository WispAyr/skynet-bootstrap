# Memory Model

The AI wakes fresh every session. These are the tiers of memory that provide continuity.

## Three Tiers

### Tier 1: Global (Permanent)
Files that define identity, rules, and long-term knowledge. Rarely change.

| File | Purpose |
|------|---------|
| `SOUL.md` | Identity and personality |
| `USER.md` | Human's preferences and context |
| `AGENTS.md` | Operating rules and startup sequence |
| `TOOLS.md` | Service URLs, ports, project locations |
| `governance/*.md` | Rules of engagement |
| `memdb` contexts | Stored facts, device states |

**What goes here:** Things true for months+. Identity, infrastructure, relationships.

### Tier 2: Project (Persistent, evolving)
Working knowledge that persists across sessions but changes regularly.

| Store | Purpose |
|-------|---------|
| `memdb` tasks | Active/blocked/completed work items |
| `memdb` decisions | Past decisions with reasoning (searchable) |
| `memdb` events | Things that happened, with ack status |
| `memory/active-tasks.md` | Crash recovery — what was in progress |
| `memory/subagent-reports/` | What sub-agents found and did |
| `memory/incidents/` | Post-mortem records |

**What goes here:** Current work state, recent decisions, active problems. Days to weeks.

### Tier 3: Ephemeral (Session-scoped)
Temporary working data discarded after use.

| Store | Purpose |
|-------|---------|
| `agent-tools/scratchpad/` | Plans, drafts, research — disposable |
| Tool call results | Command output, API responses |
| Context window | Current conversation and reasoning |

**What goes here:** Intermediate results, drafts, exploration. If it matters, promote to Tier 2.

## On Session Start

1. `memdb task list --status=active` + `memdb event list --unacknowledged`
2. Check `data/sentinel-alerts.json`
3. Read `memory/active-tasks.md`
4. Read `SOUL.md`, `USER.md`
5. Read `memory/YYYY-MM-DD.md` (today + yesterday)
6. Scan `memory/subagent-reports/` for new reports

## Rules

1. **Write it down or lose it.** Mental notes don't survive restarts.
2. **memdb is primary.** Use it for structured data (tasks, decisions, events, contexts).
3. **Daily markdown is secondary.** Use `memory/YYYY-MM-DD.md` for narrative context.
4. **Compress, don't dump.** Follow `12_Observation_Compression.md` for daily logs.
5. **Promote important ephemeral data.** If scratchpad research matters, move findings to memdb or daily memory.
