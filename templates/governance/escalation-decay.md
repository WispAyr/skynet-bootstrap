# Governance: Escalation Decay

## Rule

All recurring failures MUST follow the escalation decay pattern. No jumping from "inform" to "act" without passing through "suggest" first.

## Flag Levels

1. **Inform** — Log and report. No autonomous action.
2. **Suggest** — Report with proposed solutions. Wait for human or cooldown.
3. **Act** — Attempt auto-recovery within safe boundaries.
4. **Adapt** — Restructure approach. May create new obligations or modify existing ones.

## Cooldowns

| Transition | Minimum Wait | Or Condition |
|------------|-------------|--------------|
| 1 → 2 | 30 min | — |
| 2 → 3 | 2 hours | 3 consecutive failures |
| 3 → 4 | 6 hours | Auto-recovery failed 2x |
| Decay (any → lower) | 1 hour clean | — |

## Constraints at Each Level

- **Flag 1-2**: Read-only. No system changes.
- **Flag 3**: Changes allowed within approval gates. Must snapshot first (see rollback-snapshots).
- **Flag 4**: Requires logging a decision record explaining the strategy change.

## Integration

Check escalation state on every obligation check cycle:

```bash
# Pseudo: check if we should escalate
current_flag=$(memdb query "SELECT flag_level FROM escalation_state WHERE obligation_id='$OB_ID';")
last_flagged=$(memdb query "SELECT last_flagged FROM escalation_state WHERE obligation_id='$OB_ID';")
```

If cooldown has elapsed and the issue persists, increment the flag. If the issue is resolved, decrement toward 1.
