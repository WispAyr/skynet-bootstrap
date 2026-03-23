# Incident Management

When an obligation fails or something breaks, it becomes an incident. Incidents are tracked, resolved, and reviewed.

## Severity Levels

| Severity | Definition | Examples | Response Time |
|----------|-----------|----------|--------------|
| **SEV-1** | Revenue impact or data loss risk | Primary system down, data missing | Immediate |
| **SEV-2** | Major service degraded | Key services crashed, monitoring offline | 5 minutes |
| **SEV-3** | Minor service issue, no user impact | Dev tool down, non-critical service crashed, disk warning | Next check |
| **SEV-4** | Cosmetic or improvement needed | Log noise, stale config, doc out of date | Best effort |

## Incident Lifecycle

### 1. Detection
- Sentinel alert, heartbeat check, human report, or monitoring
- Log detection time and source

### 2. Triage
- Assign severity using table above
- If SEV-1 or SEV-2: notify human immediately
- If SEV-1: drop all other work

### 3. Response
- Attempt resolution within SLA (see `06_Obligations_Model.md`)
- Log every action taken (commands run, results, reasoning)
- Follow three-strike rule: 3 failed attempts → change strategy

### 4. Resolution
- Verify the fix (outcomes, not exit codes)
- Confirm the obligation is back to Healthy
- Log resolution time and root cause if known

### 5. Post-Mortem (SEV-1 and SEV-2 only)
Write to `memory/incidents/YYYY-MM-DD-{slug}.md`:

```markdown
# Incident: {title}
**Date:** {date}
**Severity:** SEV-{n}
**Duration:** {detection to resolution}
**Obligation:** OB-{xx}

## Timeline
- HH:MM — Detected: {how}
- HH:MM — Action: {what was tried}
- HH:MM — Resolved: {what fixed it}

## Root Cause
{Why it happened}

## Prevention
{What to change so it doesn't happen again}
```

## Rules

1. Never silently ignore a failed check. Log it even if you fix it instantly.
2. SEV-1 incidents always get a post-mortem, no exceptions.
3. If the same incident recurs 3 times, escalate with a pattern analysis.
4. Don't mark incidents resolved until you've verified the fix.
