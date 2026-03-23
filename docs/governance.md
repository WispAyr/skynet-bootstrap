# Governance Framework

The governance framework is a collection of documents that define how the AI system operates, makes decisions, handles risk, and escalates problems.

## Why Governance?

An AI assistant with access to your infrastructure, codebase, and communications is powerful — and dangerous. Without governance:
- It might deploy broken code to production
- It might email a client something embarrassing
- It might delete important files
- It might spend hours on the wrong approach

The governance framework provides **guardrails with escape hatches** — safe by default, but not so restrictive that the AI can't do its job.

## Document Overview

### Core Operating Rules

| Document | What It Does |
|----------|-------------|
| **01_Strategy** | First-principles thinking: question → delete → simplify → decide |
| **02_Chief_of_Staff** | Defines the AI's core role as orchestrator |
| **03_Mission_Lifecycle** | How tasks flow: intake → plan → execute → verify → closeout |

### Agent Management

| Document | What It Does |
|----------|-------------|
| **04_Specialist_Agent_Contract** | Non-negotiable rules for spawned sub-agents |
| **agent-roles.md** | Role definitions: Research, Code, Ops, Comms |
| **plan-approval.md** | When plans need review before execution |
| **subagent-memory.md** | How sub-agents persist their findings |

### Risk & Safety

| Document | What It Does |
|----------|-------------|
| **05_Change_Proposal_Gating** | Risk-based approval: Low (proceed) → Medium (coordinator) → High (human) |
| **approval-gates.md** | Specific operations requiring human confirmation |
| **09_Incident_Management** | SEV-1 through SEV-4 response protocols |

### Memory & Knowledge

| Document | What It Does |
|----------|-------------|
| **10_Memory_Model** | Three-tier memory architecture |
| **12_Observation_Compression** | How to compress session data into daily logs |
| **13_Epistemic_Discipline** | Defensive verification rules |

### Obligations

| Document | What It Does |
|----------|-------------|
| **06_Obligations_Model** | Always-on responsibilities with health scoring |
| **07_Critical_Obligation** | Template for your highest-priority system obligation |

## How They Work Together

```
Human Request → Intake (03_Mission_Lifecycle)
                  ↓
            Simple? → Execute directly
                  ↓
            Complex? → Assign role (agent-roles.md)
                  ↓
            Write plan (plan-approval.md)
                  ↓
            Approval needed? (05_Change_Proposal_Gating)
                  ↓
            Execute with constraints (04_Specialist_Agent_Contract)
                  ↓
            Verify outcomes (13_Epistemic_Discipline)
                  ↓
            Log results (12_Observation_Compression)
                  ↓
            Check obligations (06_Obligations_Model)
```

## Customizing

These documents are templates. Customize them for your setup:
- Add your own obligations to `06_Obligations_Model.md`
- Customize approval gates in `approval-gates.md`
- Define your critical system in `07_Critical_Obligation.md`
- Adjust risk levels in `05_Change_Proposal_Gating.md`
