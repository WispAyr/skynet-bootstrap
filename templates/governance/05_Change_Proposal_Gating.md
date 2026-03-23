# Change Proposal & Write Gating

No production or repository writes happen without appropriate review. The level of review scales with risk.

## Risk Levels

| Level | Definition | Examples |
|-------|-----------|----------|
| **Low** | Reversible, isolated, no user impact | Docs, scratchpad files, dev-only config, adding logs |
| **Medium** | Affects running services or shared code | Process restart, dependency updates, refactoring shared modules |
| **High** | Data loss risk, external-facing, or security-sensitive | Database changes, API key rotation, production deploys, port changes |

## Approval Flow

### Low Risk
- Agent proceeds without explicit approval
- Changes logged in daily memory
- Must still follow epistemic discipline (read before write, verify outcomes)

### Medium Risk
- Agent writes plan to `agent-tools/scratchpad/plan-{id}.md`
- Coordinator reviews and approves
- Changes logged with rationale

### High Risk
- Agent writes detailed plan with rollback strategy
- Coordinator reviews plan
- **Human approves** before execution
- Changes logged with before/after state

## Emergency Override

If a critical obligation is failing:
- Act first to restore service (Low/Medium risk actions only)
- Log everything you did
- Write post-action report immediately
- High-risk actions still need human approval even in emergencies
