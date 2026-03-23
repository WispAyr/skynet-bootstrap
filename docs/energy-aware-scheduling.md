# Energy-Aware Scheduling

Not all notifications are equal. Not all hours are equal. Energy-aware scheduling matches work urgency to human availability.

## Activity Tracking

Track when the human is active using memdb context:

```bash
memdb ctx set last_human_activity "$(date -u +%FT%TZ)" --category=schedule
memdb ctx set typical_active_hours "22:00-04:00" --category=schedule
```

Update `last_human_activity` on every human message. Over time, patterns emerge.

## Notification Classification

### Immediate (send now, any hour)
- Production service down (POS, critical APIs)
- Security breach or unauthorized access
- Data loss or corruption detected
- Anything with financial impact happening *right now*

### Batchable (queue for active hours)
- Weekly obligation reports
- Trend summaries and dashboards
- Non-urgent task completions
- Interesting findings from research

### Deferrable (next convenient moment)
- Tool discovery suggestions
- Optimization opportunities
- Documentation improvements
- "Nice to know" observations

## Scheduling Rules

```
IF human_active (message in last 30 min):
  → Send immediate + flush batched queue
  → Hold deferrable unless conversation is idle

IF quiet_hours (no activity for 2+ hours):
  → Send immediate only
  → Queue everything else
  → Front-load autonomous work (backups, health checks, research)

IF long_absence (no activity for 12+ hours):
  → Send immediate only
  → Compile batched into a single digest
  → Run all deferred autonomous tasks
```

## Autonomous Work Windows

When the human is away, prioritize:
1. Obligation checks and health monitoring
2. Backup verification
3. Research tasks queued by the human
4. Code maintenance (dependency updates, lint fixes)
5. Memory cleanup and compression

Don't start risky autonomous work during quiet hours — save that for when the human is available to review.

## Implementation

The agent checks `last_human_activity` before sending non-immediate notifications. If the human hasn't been active recently, queue the notification and continue working.

```bash
# Check if human is active
LAST=$(memdb ctx get last_human_activity | tail -1 | tr -d ' ')
AGE_SECS=$(( $(date +%s) - $(date -d "$LAST" +%s 2>/dev/null || echo 0) ))
if [ "$AGE_SECS" -gt 1800 ]; then
  # Human inactive — queue non-urgent notifications
fi
```
