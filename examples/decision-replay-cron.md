# Decision Replay — Cron Setup

## Cron Job

Run monthly on the 1st at 09:00:

```cron
0 9 1 * * /path/to/workspace/scripts/decision-replay.sh
```

## Script: `scripts/decision-replay.sh`

```bash
#!/bin/bash
# decision-replay.sh — Flag old unreviewed decisions for agent review
set -euo pipefail

WORKSPACE="${MEMDB_WORKSPACE:-$(cd "$(dirname "$0")/.." && pwd)}"
MEMDB="$WORKSPACE/tools/memdb"

# Find unreviewed decisions older than 30 days
STALE=$("$MEMDB" query "SELECT COUNT(*) FROM decisions WHERE reviewed_at IS NULL AND made_at < datetime('now', '-30 days');")

if [ "${STALE:-0}" -gt 0 ]; then
  "$MEMDB" event add "Decision replay: $STALE decisions need review" \
    --type=reminder --source=cron --severity=info \
    --details="Run 'memdb query \"SELECT id, topic, decision FROM decisions WHERE reviewed_at IS NULL AND made_at < datetime(now, -30 days)\"' to see them."
  echo "Flagged $STALE decisions for review"
else
  echo "No stale decisions to review"
fi
```

## Agent Workflow

When the agent sees the event on startup:

1. List the stale decisions
2. For each, review context and outcome
3. Update with `reviewed_at` and `outcome_notes`
4. Acknowledge the event

This keeps the decision log from becoming a write-only graveyard.
