# Decision Replay

Decisions age. What seemed right 30 days ago may look different now. Decision replay is a structured pattern for reviewing past decisions and learning from outcomes.

## The Pattern

Monthly (or on a cron schedule), the agent:

1. Pulls all decisions older than 30 days that haven't been reviewed
2. For each decision, asks: "Was this the right call? What actually happened?"
3. Updates the decision record with `reviewed_at` and `outcome_notes`

## Schema Updates

Two new columns on the `decisions` table:

```sql
ALTER TABLE decisions ADD COLUMN reviewed_at DATETIME;
ALTER TABLE decisions ADD COLUMN outcome_notes TEXT;
```

## How It Works

```bash
# Find unreviewed decisions >30 days old
memdb query "SELECT id, topic, decision, reasoning, made_at 
  FROM decisions 
  WHERE reviewed_at IS NULL 
  AND made_at < datetime('now', '-30 days')
  ORDER BY made_at;"
```

For each decision, the agent evaluates:

- **Outcome**: What actually happened as a result?
- **Correctness**: Was the decision right given what we know now?
- **Lessons**: What would we do differently?

Then updates:
```bash
memdb query "UPDATE decisions SET reviewed_at='$(date -u +%FT%TZ)', 
  outcome_notes='Worked well — kept this approach' 
  WHERE id='<decision-id>';"
```

## Example Reviews

**Decision**: "Use PM2 instead of systemd for service management"
**30 days later**: "Good call — PM2 log management and restart policies have prevented 3 outages. Keeping."

**Decision**: "Skip automated backups for staging DB"  
**30 days later**: "Bad call — lost staging data during a failed migration. Adding backup obligation."

## Cron Setup

See `examples/decision-replay-cron.md` for the cron job definition.

## Why Bother?

- Prevents repeating mistakes the AI has already made
- Builds institutional memory about what works in this environment
- Catches decisions that seemed fine but had slow-burn consequences
- Creates accountability — decisions aren't fire-and-forget
