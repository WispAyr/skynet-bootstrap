# Rollback Snapshots

Every production change gets a snapshot first. No exceptions.

## The Contract

**Before any production change, the agent MUST:**
1. Create a timestamped snapshot of affected files/data
2. Verify the snapshot is readable
3. Only then proceed with the change

**If the agent can't snapshot, it stops and asks.** "I couldn't back this up" is a hard stop, not a skip.

## Snapshot Script

`examples/rollback/snapshot.sh` — Creates a timestamped backup of files and/or databases.

```bash
# Usage
./snapshot.sh /path/to/files            # File snapshot
./snapshot.sh /path/to/db.sqlite --db   # Database snapshot
```

Snapshots are stored in `/tmp/skynet-snapshots/<timestamp>/` by default.

## Rollback Script

`examples/rollback/rollback.sh` — Restores from the most recent snapshot.

```bash
# Usage
./rollback.sh /path/to/files            # Restore files
./rollback.sh /path/to/db.sqlite --db   # Restore database
```

## What Gets Snapshotted

| Change Type | Snapshot Target |
|-------------|----------------|
| Config change | The config file(s) |
| Service deploy | Application directory |
| DB migration | Full database dump |
| Cron modification | Current crontab |
| System config | The specific file (/etc/nginx/...) |

## Governance Rule

This is a **hard rule** in the governance framework:

> No production file, database, or configuration may be modified without a pre-change snapshot. Violations should be flagged in post-incident review.

Add to `AGENTS.md` safety section:
```markdown
- **Snapshot before change:** Every production modification requires a rollback snapshot. No snapshot = no change.
```

## Retention

- Keep snapshots for 7 days minimum
- Clean up snapshots older than 30 days
- Never auto-delete snapshots for changes that caused incidents

## Integration with Canary Checks

Canary checks (see `docs/canary-checks.md`) use rollback snapshots as their safety net. The canary decides *if* to rollback; the snapshot provides *what* to rollback to.
