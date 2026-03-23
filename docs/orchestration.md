# Multi-Agent Orchestration

The main session acts as a coordinator, delegating work to specialized sub-agents. This keeps complex tasks manageable and parallelizable.

## The Delegation Model

```
                    ┌──────────────┐
                    │  Coordinator  │
                    │  (Main Agent) │
                    └──────┬───────┘
                           │
              ┌────────────┼────────────┐
              │            │            │
        ┌─────┴─────┐ ┌───┴───┐ ┌─────┴─────┐
        │  Research  │ │ Code  │ │   Ops     │
        │  (Sonnet)  │ │(Opus) │ │ (Sonnet)  │
        └───────────┘ └───────┘ └───────────┘
```

## When to Delegate

| Complexity | Tool Calls | Action |
|-----------|-----------|--------|
| Simple | <5 | Handle directly |
| Medium | 5-20, single domain | Spawn one agent |
| Complex | 20+, multi-domain | Orchestrated spawn with waves |
| Always | Any | Coding, long research, system maintenance |

## Agent Roles

### Research Agent (Sonnet)
- Web search, docs analysis, technology evaluation
- Output: Report in scratchpad
- Budget: ~50K tokens

### Code Agent (Opus)
- Implementation, debugging, refactoring, testing
- Output: Working code, committed to git
- Budget: ~100K tokens
- Requires plan approval for >20 files

### Ops Agent (Sonnet)
- System health, process management, monitoring
- Output: Status reports, fixes applied
- Budget: ~30K tokens

### Comms Agent (Haiku)
- Message drafting, summaries, documentation
- Output: Draft text for review
- Budget: ~10K tokens

## Orchestrated Spawning (Wave Pattern)

For complex work with task dependencies:

```
Wave 1: T1 (no deps)           → spawn, wait, verify
Wave 2: T2, T3 (need T1)       → spawn parallel, wait, verify
Wave 3: T4 (needs T2, T3)      → spawn, wait, verify
```

### Planning
1. Break work into discrete tasks
2. Map dependencies (`depends_on: []`)
3. Assign agent roles
4. Execute in waves (parallelize within waves)

### Key Rules
- Give spawned agents rich context (what deps produced, where files are)
- Verify between waves before proceeding
- Use file locking for shared files
- Every agent writes to `memory/subagent-reports/`

## Memory Persistence

Sub-agents are ephemeral — they run, complete, and disappear. To preserve their work:

1. Every sub-agent writes to `memory/subagent-reports/{label}.md`
2. Coordinator checks reports after completion
3. Key findings get incorporated into daily memory or memdb

## Best Practices

- **Match model to task** — Don't use Opus for simple lookups
- **Rich context** — Give agents everything they need upfront
- **Verify between waves** — Don't assume Wave 1 succeeded
- **File locking** — Prevent concurrent edits to the same file
- **Budget awareness** — Track token spend across agents
