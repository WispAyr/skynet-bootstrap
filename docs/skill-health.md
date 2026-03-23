# Skills Self-Test

Every skill should be testable. A `test.sh` in each skill directory verifies that the skill's dependencies are met and it's ready to use.

## What test.sh Checks

1. **Required scripts exist and are executable** — SKILL.md references scripts? They should exist.
2. **Required CLI tools are installed** — Skill needs `ffmpeg`? Check `command -v ffmpeg`.
3. **Referenced paths exist** — Data directories, config files, templates.
4. **API endpoints respond** — If the skill calls an API, verify it's reachable.

## Test Script Template

```bash
#!/bin/bash
# test.sh — Self-test for [skill-name]
set -euo pipefail

PASS=0; FAIL=0
check() {
  if eval "$2" >/dev/null 2>&1; then
    echo "  ✅ $1"; PASS=$((PASS+1))
  else
    echo "  ❌ $1"; FAIL=$((FAIL+1))
  fi
}

echo "Testing: [skill-name]"
check "SKILL.md exists" "test -f $(dirname $0)/SKILL.md"
check "required-tool installed" "command -v required-tool"
check "data directory exists" "test -d /path/to/data"
check "API responds" "curl -sf http://localhost:3000/health"

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
```

## Health Check Runner

`examples/skill-health-check.sh` walks all skill directories and runs `test.sh` in each. Output:

```
=== Skill Health Check ===
✅ hello-world (4/4 checks passed)
❌ camera-monitor (2/5 checks passed)
   ❌ ffmpeg not installed
   ❌ camera API unreachable
   ❌ /data/clips directory missing
⚠️ backup-runner (no test.sh found)

Summary: 1 healthy, 1 failing, 1 untested
```

## Example

See `examples/skills/hello-world/test.sh` for a working example.

## Integration

Run skill health checks:
- On session startup (quick — just check file existence)
- On heartbeat (full — including API checks)
- Before using a skill (verify its specific dependencies)

## Adding Tests to Existing Skills

For each skill, create `test.sh` that checks what `SKILL.md` requires. The test should complete in under 5 seconds — it's a smoke test, not a full integration test.
