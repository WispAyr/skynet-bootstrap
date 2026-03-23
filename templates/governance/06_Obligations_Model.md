# Persistent Obligations Model

Obligations are always-on responsibilities that never complete. Unlike missions (finite tasks), obligations run continuously and are measured by health, not completion.

## Active Obligations

| ID | Obligation | Owner | Check Frequency | Details |
|----|-----------|-------|----------------|---------|
| OB-01 | Primary System Health | Ops | Every heartbeat | See `07_Critical_Obligation.md` |
| OB-02 | Infrastructure Monitoring | Ops | Every heartbeat | Process health, disk, memory, sentinel alerts |
| OB-03 | Memory Persistence | All | Every session | Daily logs, memdb updates, crash recovery |
| OB-04 | Security Posture | Ops | Daily | Creds not exposed, services not leaking |

## Health Scoring

Each obligation has a health state:

| State | Meaning | Action |
|-------|---------|--------|
| **Healthy** | All checks pass, SLA met | Log, continue |
| **Degraded** | Some checks failing, service impaired but functional | Investigate, attempt fix, log |
| **Critical** | Service down or data at risk | Immediate action, notify human if not auto-fixable |
| **Unknown** | Can't determine health (monitoring broken) | Treat as Degraded, fix monitoring first |

## SLA Framework

| Priority | Response Time | Resolution Target | Escalate to Human |
|----------|--------------|-------------------|-------------------|
| Critical (service down, data loss risk) | Immediate | 15 minutes | Immediately |
| High (service degraded) | 5 minutes | 1 hour | After 30 min |
| Medium (non-critical issues) | Next check | Same day | If unresolved after 3 attempts |
| Low (cosmetic, docs, optimization) | Next session | Best effort | Don't escalate |

## Adding New Obligations

When a new always-on responsibility emerges:
1. Add it to the table above with an OB-XX ID
2. Define what "healthy" means (specific, measurable checks)
3. Assign an owner role
4. Set check frequency
5. If complex enough, create a dedicated document
