# Skynet Bootstrap

> Bootstrap framework for building an autonomous AI operations system on [OpenClaw](https://openclaw.com) — quantum-inspired memory, governance, multi-agent orchestration, obligation tracking.

## What Is This?

Skynet is a comprehensive operating framework that transforms OpenClaw (a Claude-based AI assistant) from a simple chatbot into a persistent, self-governing digital operations system. It provides:

- **Structured memory** that survives session restarts (the AI wakes fresh each time)
- **Governance framework** defining how the AI makes decisions, handles risk, and escalates
- **Multi-agent orchestration** for delegating complex work to specialized sub-agents
- **Obligation tracking** for always-on responsibilities (monitoring, backups, health checks)
- **Skill system** for extensible, trigger-based capabilities
- **Crash recovery** so work-in-progress isn't lost between sessions

Think of it as an operating system layer on top of OpenClaw — giving your AI assistant memory, rules, accountability, and the ability to manage complex operations autonomously.

## Architecture Overview

```
┌─────────────────────────────────────────────────┐
│                   OpenClaw                       │
│  ┌───────────────────────────────────────────┐  │
│  │              Skynet Framework              │  │
│  │                                           │  │
│  │  ┌─────────┐ ┌──────────┐ ┌───────────┐  │  │
│  │  │ Identity │ │ Memory   │ │Governance │  │  │
│  │  │ SOUL.md  │ │ memdb    │ │ 15 docs   │  │  │
│  │  │ USER.md  │ │ daily md │ │ rules     │  │  │
│  │  └─────────┘ └──────────┘ └───────────┘  │  │
│  │                                           │  │
│  │  ┌─────────┐ ┌──────────┐ ┌───────────┐  │  │
│  │  │ Skills  │ │Obligations│ │  Agents   │  │  │
│  │  │ trigger │ │ always-on │ │ delegate  │  │  │
│  │  │ based   │ │ health   │ │ specialize│  │  │
│  │  └─────────┘ └──────────┘ └───────────┘  │  │
│  └───────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

## Quantum-Inspired Memory Architecture

The framework uses a quantum-inspired approach to memory management, addressing the fundamental challenge that AI sessions are stateless:

### Observation Compression
Like quantum measurement collapsing a wave function, verbose session data is compressed into essential observations. Raw tool outputs (hundreds of lines) become compressed daily summaries (~50-100 words per work block). See [docs/quantum-memory.md](docs/quantum-memory.md).

### Decoherence Hierarchy (Three-Tier Memory)
Memory exists at three levels, each with different persistence and fidelity:

| Tier | Persistence | Examples |
|------|-------------|---------|
| **Global (Permanent)** | Months+ | Identity files, governance docs, stored contexts |
| **Project (Persistent)** | Days–weeks | Active tasks, decisions, events, daily logs |
| **Ephemeral (Session)** | Hours | Scratchpad files, tool outputs, conversation |

### Epistemic Discipline
The framework enforces defensive verification — never trust empty output, never overwrite without reading, verify outcomes not exit codes. This prevents the AI from hallucinating state.

### State Preparation
On each session start, the AI performs a deterministic "state preparation" sequence — loading identity, checking active tasks, reading recent memory — to reconstruct working context from persistent storage.

## The Governance Framework

Fifteen documents define how the system operates:

| Document | Purpose |
|----------|---------|
| Strategy | First-principles decision framework |
| Chief of Staff | Core role definition |
| Mission Lifecycle | Task flow from intake to closeout |
| Specialist Agent Contract | Rules sub-agents operate under |
| Change Proposal Gating | Risk-based approval for writes |
| Obligations Model | Always-on responsibilities and SLAs |
| Critical Obligation Template | Template for critical system obligations |
| Incident Management | Severity levels, response, post-mortems |
| Memory Model | Three-tier memory architecture |
| Observation Compression | How to write daily memory logs |
| Epistemic Discipline | Defensive verification rules |
| Agent Roles | Role definitions for spawned agents |
| Approval Gates | Operations requiring human confirmation |
| Plan Approval | When and how plans need review |
| Sub-Agent Memory | How sub-agents persist findings |

See [docs/governance.md](docs/governance.md) for full details.

## Multi-Agent Orchestration

The main session acts as a **coordinator**, not a worker:

- **<5 tool calls** → Handle directly
- **5-20 tool calls** → Spawn one focused agent
- **20+ tool calls** → Orchestrated spawn with dependency waves

Agent roles: **Research** (fast, cheap), **Code** (deep reasoning), **Ops** (system tasks), **Comms** (writing/drafting).

See [docs/orchestration.md](docs/orchestration.md).

## Skills System

Skills are trigger-based capabilities loaded on demand:

```
skills/
├── my-skill/
│   ├── SKILL.md          # Instructions for the AI
│   ├── scripts/           # Supporting scripts
│   └── references/        # Reference docs
```

See [docs/skills.md](docs/skills.md).

## Obligation Tracking

Obligations are always-on responsibilities measured by health, not completion:

- Health states: Healthy → Degraded → Critical → Unknown
- SLA framework with escalation rules
- Automated checking via `memdb obligation report`
- Historical tracking with `memdb obligation history`

See [docs/obligations.md](docs/obligations.md).

## Operational Patterns

The framework includes battle-tested patterns for autonomous AI operations:

| Pattern | Documentation | What It Does |
|---------|--------------|--------------|
| **Escalation Decay** | [docs/escalation-decay.md](docs/escalation-decay.md) | Gradual response escalation (inform → suggest → act → adapt) with cooldown |
| **Obligation Trends** | [docs/obligation-trends.md](docs/obligation-trends.md) | Pass rate tracking, consecutive fails, trend projection |
| **Decision Replay** | [docs/decision-replay.md](docs/decision-replay.md) | Monthly review of past decisions — "was this the right call?" |
| **Context Handoff** | [templates/governance/context-handoff.md](templates/governance/context-handoff.md) | Structured protocol for sub-agent spawning with full context |
| **Canary Checks** | [docs/canary-checks.md](docs/canary-checks.md) | Pre/post health validation for deployments with auto-rollback |
| **Energy-Aware Scheduling** | [docs/energy-aware-scheduling.md](docs/energy-aware-scheduling.md) | Match notification urgency to human availability |
| **Rollback Snapshots** | [docs/rollback-snapshots.md](docs/rollback-snapshots.md) | Mandatory pre-change snapshots for production safety |
| **Skills Self-Test** | [docs/skill-health.md](docs/skill-health.md) | Automated dependency verification for each skill |
| **Incident Memory** | [docs/incident-memory.md](docs/incident-memory.md) | Searchable incident database with resolution patterns |
| **Feedback Loop** | [docs/feedback-loop.md](docs/feedback-loop.md) | Track human approval/disapproval to learn preferences |

## Quick Start

```bash
git clone https://github.com/YOUR_USERNAME/skynet-bootstrap.git
cd skynet-bootstrap
chmod +x bootstrap.sh
./bootstrap.sh /path/to/your/openclaw/workspace
```

The bootstrap script will:
1. ✅ Check prerequisites (OpenClaw, SQLite, git, gh CLI)
2. 📁 Create directory structure
3. 📄 Copy template files
4. 🗄️ Initialize the memory database
5. 🔧 Seed default obligations
6. ⏰ Set up cron jobs (daily memory summary)
7. ✓ Validate the setup

## After Bootstrap

1. **Edit `SOUL.md`** — Define your AI's personality and boundaries
2. **Edit `USER.md`** — Fill in your preferences and context
3. **Edit `TOOLS.md`** — Add your services, URLs, and project locations
4. **Add obligations** — Define what your AI should always be monitoring
5. **Create skills** — Build trigger-based capabilities for your workflow
6. **Set up `AGENTS.md`** — Customize the startup sequence and delegation rules

## Project Structure

```
workspace/
├── AGENTS.md              # Operating rules and startup sequence
├── SOUL.md                # AI identity and personality
├── USER.md                # Human operator profile
├── IDENTITY.md            # AI identity metadata
├── TOOLS.md               # Service URLs, ports, projects
├── HEARTBEAT.md           # Health check checklist
├── governance/            # 15 governance documents
│   ├── 01_Strategy.md
│   ├── 03_Mission_Lifecycle.md
│   ├── ...
│   └── subagent-memory.md
├── skills/                # Trigger-based capabilities
├── memory/                # Persistent memory
│   ├── YYYY-MM-DD.md      # Daily compressed logs
│   ├── active-tasks.md    # Crash recovery
│   ├── subagent-reports/  # Sub-agent findings
│   └── incidents/         # Post-mortem records
├── tools/
│   └── memdb              # Memory database CLI (tasks, decisions, incidents, feedback, obligations)
├── data/
│   ├── skynet-memory.db   # SQLite memory database
│   └── sentinel-alerts.json
└── scripts/               # Automation scripts
```

## Requirements

- [OpenClaw](https://openclaw.com) installed and configured
- SQLite3
- Git + GitHub CLI (`gh`)
- Bash 4+
- macOS or Linux

## License

MIT

## Contributing

This is a personal operations framework shared for the community. Fork it, adapt it, make it yours. PRs welcome for improvements to the bootstrap process, documentation, or new governance templates.
