# Escalation Decay Pattern

When something goes wrong, don't jump to maximum response. Escalate gradually, and decay back down when things stabilize.

## The Four Flags

| Flag | Mode | Behavior | Example |
|------|------|----------|---------|
| 🟢 1 | **Inform** | Report the issue, take no action | "Disk at 82%" |
| 🟡 2 | **Suggest** | Report + propose solutions | "Disk at 88%. Could archive logs or expand volume." |
| 🟠 3 | **Act** | Attempt auto-recovery | "Disk at 92%. Archived 2GB of old logs." |
| 🔴 4 | **Adapt** | Change strategy entirely | "Disk keeps filling. Set up log rotation cron + moved temp to external." |

## Cooldown Rules

Each flag level has a **cooldown period** before the system escalates further:

- Flag 1 → 2: **30 minutes** of continuous failure
- Flag 2 → 3: **2 hours** or **3 consecutive check failures**
- Flag 3 → 4: **6 hours** or **auto-recovery failed twice**
- Decay: Drop one flag level after **1 hour of clean checks**

## Tracking in memdb

The `escalation_state` table tracks current escalation per obligation:

```sql
CREATE TABLE escalation_state (
  obligation_id TEXT PRIMARY KEY,
  flag_level INTEGER DEFAULT 1,
  last_flagged DATETIME,
  attempts INTEGER DEFAULT 0,
  FOREIGN KEY (obligation_id) REFERENCES obligations(id)
);
```

## Examples

### Disk Filling
1. **Flag 1**: "Disk at 85% on production server"
2. **Flag 2**: "Disk at 90%. Options: archive logs, expand volume, or clear temp files"
3. **Flag 3**: Runs `find /tmp -mtime +7 -delete`, archives old logs
4. **Flag 4**: Sets up log rotation, moves temp directory, adds disk monitoring obligation

### Service Down
1. **Flag 1**: "POS backend not responding to health check"
2. **Flag 2**: "POS down for 30 min. Could restart via PM2, or check if port is blocked"
3. **Flag 3**: Runs `pm2 restart pos-backend`, verifies recovery
4. **Flag 4**: If restart loops, checks for root cause (OOM, config error), notifies human

### Blocked Task
1. **Flag 1**: "SSH to Delta failing — task blocked"
2. **Flag 2**: "Still can't reach Delta. Try ZeroTier IP? Or defer task?"
3. **Flag 3**: Attempts alternative network path, reschedules dependent tasks
4. **Flag 4**: Marks all Delta-dependent tasks as blocked, proposes workaround plan

## Governance Template

See `templates/governance/escalation-decay.md` for the governance integration.

## Key Principle

**Escalation is expensive.** Every flag level costs more attention and autonomy. The decay mechanism ensures the system doesn't stay at high alert when the problem resolves. Think of it as an immune response — proportional, not permanent.
