# Obligation Tracking System

Obligations are always-on responsibilities that never complete. Unlike tasks (which are finite), obligations run continuously and are measured by health, not completion.

## Concepts

### Obligations vs Tasks

| | Tasks | Obligations |
|---|-------|------------|
| Lifecycle | Start → End | Always running |
| Measurement | Completed or not | Health state |
| Examples | "Fix the auth bug" | "Keep the API running" |
| Tracking | memdb tasks | memdb obligations |

### Health States

| State | Meaning | Action |
|-------|---------|--------|
| **Healthy (pass)** | All checks pass | Log, continue |
| **Degraded (warn)** | Partially failing | Investigate, attempt fix |
| **Critical (fail)** | Service down or data at risk | Immediate action |
| **Unknown** | Can't determine health | Treat as Degraded |

## Using memdb for Obligations

### Add an obligation
```bash
memdb obligation add "API Health" \
  --category=ops \
  --severity=high \
  --check="curl -s -o /dev/null -w '%{http_code}' http://localhost:3000/health" \
  --expected="200"
```

### List obligations
```bash
memdb obligation list                    # All enabled
memdb obligation list --category=ops     # Filter by category
memdb obligation list --status=fail      # Only failing
```

### Check an obligation
```bash
memdb obligation check <id> pass "All endpoints responding"
memdb obligation check <id> fail "API returning 500"
memdb obligation check <id> warn "Response time >2s"
```

### View history
```bash
memdb obligation history <id>            # Last 20 checks
memdb obligation history <id> 50         # Last 50 checks
```

### Health report
```bash
memdb obligation report
```
Output:
```
=== Obligation Health Report ===
Total: 5 | ✅ Pass: 3 | ❌ Fail: 1 | ⚠️ Warn: 0 | ❓ Unknown: 1

--- FAILING ---
API Health  high  3  "API returning 500"

--- STALE (>24h since check) ---
Backup System  unknown  NULL
```

## Heartbeat Integration

During each heartbeat check:
1. Run `memdb obligation report`
2. Investigate any FAILING or STALE obligations
3. Update status with `memdb obligation check`
4. Log findings in daily memory

## Adding Custom Obligations

1. Add to memdb: `memdb obligation add "Name" --severity=high`
2. Document in `governance/06_Obligations_Model.md`
3. If critical, create a dedicated governance doc (like `07_Critical_Obligation.md`)
4. Add check commands for automated verification

## SLA Framework

| Priority | Response | Resolution | Escalate |
|----------|----------|-----------|----------|
| Critical | Immediate | 15 min | Immediately |
| High | 5 min | 1 hour | After 30 min |
| Medium | Next check | Same day | After 3 attempts |
| Low | Next session | Best effort | Don't escalate |
