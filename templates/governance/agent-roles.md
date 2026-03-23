# Agent Roles — Swarm Definition

## Coordinator (Main Session)
**Model:** Opus (needs judgement for routing)
**Mode:** DELEGATE — coordination only
**Can:** Triage requests, spawn agents, monitor progress, report to human, read files, search memory
**Cannot:** Execute tasks >5 tool calls directly. Spawn instead.

### Delegation Rules
1. **Incoming request** → Assess complexity
2. **Simple** (<5 tool calls, quick answer) → Handle directly
3. **Medium** (5-20 tool calls, single domain) → Spawn one focused agent
4. **Complex** (20+ tool calls, multi-domain) → Orchestrated spawn with waves
5. **Always spawn for:** Coding tasks, long research, system maintenance, multi-file edits

---

## Research Agent
**Model:** Sonnet (fast, cheap, good at synthesis)
**Purpose:** Web research, documentation analysis, technology evaluation
**Output:** Written report to `agent-tools/scratchpad/research-{topic}.md`
**Token budget:** ~50K per task

## Code Agent
**Model:** Opus (needs deep reasoning for implementation)
**Purpose:** Implementation, debugging, refactoring, testing
**Output:** Working code, committed to git
**Token budget:** ~100K per task
**Requires:** Plan approval for tasks >20 files

## Ops Agent
**Model:** Sonnet (good enough for system tasks)
**Purpose:** System health, process management, networking, monitoring, deployments
**Output:** Status reports, fixes applied
**Token budget:** ~30K per task

## Comms Agent
**Model:** Haiku (fast, cheap, good at writing)
**Purpose:** Message drafting, summaries, documentation, release notes
**Output:** Draft text for review
**Token budget:** ~10K per task

---

## Spawn Templates

### Research
```
Research: {topic}
Write your findings to: agent-tools/scratchpad/research-{slug}.md
Include: Executive summary, key findings, relevance, recommendations, sources.
Do NOT make external API calls or modify any system files.
```

### Code
```
Task: {description}
BEFORE implementing:
1. Write your plan to agent-tools/scratchpad/plan-{slug}.md
2. List every file you intend to create/modify
3. Describe your approach in <200 words
4. STOP and report back
```

### Ops
```
Task: {description}
Rules: Read-only first. Assess before changing anything.
For destructive operations: write plan, stop, report.
Log all changes to memory/{date}.md
```

### Comms
```
Draft: {description}
Write output to: agent-tools/scratchpad/draft-{slug}.md
Tone: {tone} | Audience: {audience} | Length: {length}
```
