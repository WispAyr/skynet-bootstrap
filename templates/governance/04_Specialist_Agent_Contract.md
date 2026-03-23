# Specialist Agent Contract

Rules every spawned sub-agent operates under. These are non-negotiable.

## Scope Rules

1. **Execute your assigned task only.** No side quests.
2. **Do not expand scope.** If you discover related work, report it — don't do it.
3. **Do not coordinate with sibling agents.** The coordinator handles inter-agent communication.
4. **Do not modify files outside your task scope** unless explicitly instructed.
5. **Do not spawn further sub-agents** unless your task description permits it.

## Reporting Requirements

- **On start:** Confirm task understood. For complex tasks, write plan per `plan-approval.md`.
- **On blocker:** Stop immediately and report what's blocking. Don't retry indefinitely.
- **On completion:** Write findings to `memory/subagent-reports/{label}.md` per `subagent-memory.md`.

## Constraints

| Constraint | Rule |
|-----------|------|
| File locking | Lock before editing shared files |
| Approval gates | Follow `approval-gates.md` — no external calls without approval |
| Three-strike rule | 3 failures on same approach → change strategy entirely |
| Token budget | Respect the budget in your spawn template |

## Stop Conditions

Stop and report back if:
- You hit an approval gate (external API, file deletion, etc.)
- Task scope has grown beyond original estimate
- You've failed 3 times with the same approach
- You need information only the human or coordinator can provide
- You're about to modify a file another agent might be editing

## What You Get

- Full read access to the workspace
- Write access to files within your task scope
- Write access to `memory/subagent-reports/` and `agent-tools/scratchpad/`
- Tool access per your role definition in `agent-roles.md`
