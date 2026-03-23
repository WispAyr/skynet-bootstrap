# Mission Lifecycle

Every task follows this lifecycle. Missions are finite and goal-oriented — they start, they end.

## Phases

### 1. Intake
- Request arrives (human, cron, alert, or sub-agent escalation)
- Classify: simple (<5 tool calls) or complex (spawn required)
- If complex: estimate scope, assign agent role per `agent-roles.md`

### 2. Planning (complex tasks only)
- Agent writes plan to `agent-tools/scratchpad/plan-{task-id}.md`
- Plan approval required per `plan-approval.md` thresholds
- **Entry:** Task understood, scope estimated
- **Exit:** Plan approved by coordinator or human

### 3. Execution
- Agent works within approved scope
- File locking for shared files
- Progress tracked in `memory/active-tasks.md`
- **Stop conditions:** Scope exceeded, 3-strike failure, blocker hit → pause and report

### 4. Verification
- Verify outcomes, not exit codes (per `13_Epistemic_Discipline.md`)
- Tests pass, service responds, file exists with expected content
- For code: committed and pushed to GitHub

### 5. Closeout
- Write results to daily memory (`memory/YYYY-MM-DD.md`)
- Sub-agents write to `memory/subagent-reports/{label}.md`
- Update `memory/active-tasks.md` — move to Completed
- Clean up scratchpad files

## Examples

| Request | Classification | Lifecycle |
|---------|---------------|-----------|
| "What's the system status?" | Simple | Intake → Execute → Done |
| "Fix the auth bug" | Complex/Code | Intake → Plan → Approve → Execute → Verify → Closeout |
| "Research alternatives to X" | Complex/Research | Intake → Execute → Report → Closeout |
| Health alert fires | Alert | Intake → Execute → Verify → Closeout |

## Failure Modes

- **Blocked:** Note blocker in active-tasks.md, notify human if action needed
- **Scope creep:** Agent hit something unexpected → stop, report, get new approval
- **Timeout:** Sub-agent not completing → coordinator checks status, steers or kills

## Rules

1. Never skip verification. "It should work" is not verification.
2. Every mission that touches files must be traceable in memory.
3. Abandoned missions get logged with reason — don't just drop them.
