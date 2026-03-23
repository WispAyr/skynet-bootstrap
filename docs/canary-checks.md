# Canary Checks

A canary check is a pre/post validation pattern for deployments and changes. The idea: check health before, apply the change, check health after. If health degrades, roll back immediately.

## The Pattern

```
1. Snapshot current state
2. Run health check → must pass (abort if not)
3. Apply change
4. Run health check again
5. If health check fails → rollback to snapshot
6. If health check passes → commit change
```

## Why "Canary"?

Like the canary in the coal mine — a small, cheap test that catches danger before it kills you. Run the check before committing to the change.

## Scripts

### Pre-Deploy (Generic)
`examples/checks/pre-deploy.sh` — Template for any deployment with snapshot, health check, apply, verify, rollback.

### Web Service Canary
`examples/checks/web-service.sh` — Curls a health endpoint before and after a change. If the endpoint stops responding, rolls back.

### Database Canary
`examples/checks/database.sh` — Backs up the database, applies a migration, verifies data integrity, rolls back on error.

## When to Use

- **Always**: Production deployments, config changes, database migrations
- **Usually**: Staging changes that affect shared resources
- **Optional**: Dev environment changes (but good practice)

## Integration with Rollback Snapshots

Canary checks and rollback snapshots work together:
1. Canary's "snapshot" step uses the rollback snapshot script
2. Canary's "rollback" step uses the rollback restore script
3. See `docs/rollback-snapshots.md` for the snapshot system

## Governance Rule

**No production change without a canary check.** If the change doesn't have a health check to validate against, define one first. "I don't know how to check if this worked" is a reason to stop, not a reason to skip checking.
