# Critical System Obligation — Template (OB-01)

Your primary system's health is the highest-priority obligation. Customize this for your critical service.

## What Must Be True

| Check | How to Verify | Acceptable State |
|-------|--------------|-----------------|
| Backend running | Process manager shows online | Online, no restart loops |
| Frontend running | Process manager shows online | Online, no restart loops |
| API responding | `curl http://localhost:YOUR_PORT/health` returns 200 | <2s response time |
| Database accessible | Health endpoint confirms DB connection | Connected, queries succeeding |
| No data loss | Transactions persisted | All records complete |

## Health States

- **Healthy:** All checks pass. Log and continue.
- **Degraded:** Service up but slow or intermittent. Investigate immediately.
- **Critical:** Service down or data not persisting. Drop everything.

## Escalation

| Situation | Action |
|-----------|--------|
| Service crashed but auto-restarted | Log it, check logs for cause, monitor |
| Service in restart loop | Check logs, attempt fix, notify human within 5 min |
| Service won't start | Notify human immediately with error logs |
| Data missing | **CRITICAL** — notify human immediately, do not attempt data fixes without approval |

## What the AI Can Do Without Approval

- Restart processes
- Check and report logs
- Run diagnostic commands
- Clear caches if documented as safe

## What Requires Human Approval

- Database modifications or migrations
- Changing configuration
- Deploying new code
- Any action that could interrupt active operations
