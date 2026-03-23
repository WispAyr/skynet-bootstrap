# Plan Approval Protocol

## When Required
- Any spawned agent task estimated >20 tool calls
- Code changes touching >5 files
- Infrastructure changes (ports, services, configs)
- Database modifications

## When NOT Required
- Research tasks (read-only)
- Simple bug fixes (<3 files)
- Documentation/comms drafts
- System health checks

## How It Works

### 1. Agent Writes Plan
Spawned agent writes plan to `agent-tools/scratchpad/plan-{task-id}.md`:

```markdown
# Plan: {Task Title}

## Approach
{2-3 sentences describing the strategy}

## Files to Create/Modify
- `path/to/file.ts` — {what changes}

## Dependencies
- {What this task needs}

## Risks
- {What could go wrong}
- {Mitigation}

## Estimated Scope
- Files: {count}
- Tool calls: {estimate}
```

### 2. Agent Stops and Reports
Agent sends status: "Plan ready for review at {path}"

### 3. Coordinator Reviews
Coordinator reads the plan and checks:
- [ ] Approach makes sense
- [ ] File scope is reasonable
- [ ] No risky operations without gates
- [ ] Token spend is proportional to value

### 4. Approve or Reject
**Approve:** "Plan approved. Proceed." → Agent continues
**Reject:** "Plan rejected. {feedback}." → Agent revises
