# Obligation Trend Tracking

Raw pass/fail checks tell you the present. Trends tell you the future.

## Commands

### `memdb obligation trend <id>`

Reads `obligation_log` and calculates:

- **Pass rate (7 days)**: Percentage of checks that passed in the last week
- **Pass rate (30 days)**: Same, but monthly view
- **Consecutive fails**: How many checks in a row have failed
- **Projection**: For numeric obligations, simple linear projection — "at this rate, will breach threshold in X days"

Example output:
```
Obligation: Disk Space
Pass rate (7d):  94% (47/50 checks)
Pass rate (30d): 87% (182/209 checks)
Consecutive fails: 0
Trend: Disk usage increasing ~2%/week. At this rate, breaches 90% in ~18 days.
```

### `memdb obligation dashboard`

Compact health summary across all obligations:

```
=== Obligation Dashboard ===
✅ System Health        | 7d: 100% | 30d: 98% | streak: 42 pass
✅ Memory Persistence   | 7d: 100% | 30d: 100% | streak: 89 pass
⚠️ Disk Space           | 7d: 94%  | 30d: 87% | streak: 3 pass  ↗ trending worse
❌ Git Repos Pushed     | 7d: 60%  | 30d: 72% | streak: 2 fail
❓ Security Posture     | 7d: —    | 30d: —   | never checked
```

## Why This Matters

- A 100% pass rate today means nothing if it was 60% last week — you got lucky
- A 90% pass rate that's trending up is fine — you're fixing things
- A 95% pass rate trending down needs attention before it becomes a problem

## Trend Indicators

| Symbol | Meaning |
|--------|---------|
| ↗ | Getting worse (pass rate declining) |
| ↘ | Getting better (pass rate improving) |
| → | Stable |
| — | Not enough data |

Trends compare the 7-day rate against the 30-day rate. If 7d < 30d, things are getting worse.

## Integration

Run the dashboard on session startup or heartbeat to get a quick read on system health. Use trends to prioritize which obligations need attention — a slowly degrading obligation is more important than one that had a single blip.
