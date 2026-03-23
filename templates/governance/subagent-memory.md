# Sub-Agent Memory Persistence

## Problem
Sub-agents run in isolated sessions. When they complete, their work is announced back to the main session, but if the main session has ended, the knowledge is lost.

## Rules

### For Spawned Sub-Agents
Every sub-agent task description MUST include this instruction:

> **Before completing, write a summary of your findings and actions to `memory/subagent-reports/{label}.md`. Include: what was done, what changed, key findings, and next steps.**

### For the Main Session (when spawning)
1. Always include the memory-write instruction in the task
2. Use a descriptive label so reports are findable
3. After a sub-agent completes, check `memory/subagent-reports/` for its report
4. Incorporate key findings into daily memory

### Report Format
```markdown
# Sub-Agent Report: {task description}
**Date:** {ISO date}
**Duration:** {approximate}

## What Was Done
- ...

## What Changed
- Files modified/created
- Services started/stopped

## Key Findings
- ...

## Next Steps
- ...
```

### On Session Startup
Scan `memory/subagent-reports/` for any new reports since last session.
