#!/bin/bash
# test.sh — Self-test for hello-world skill
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "$0")" && pwd)"
PASS=0; FAIL=0

check() {
  if eval "$2" >/dev/null 2>&1; then
    echo "  ✅ $1"; PASS=$((PASS+1))
  else
    echo "  ❌ $1"; FAIL=$((FAIL+1))
  fi
}

echo "Testing: hello-world"
check "SKILL.md exists" "test -f '$SKILL_DIR/SKILL.md'"
check "SKILL.md is readable" "cat '$SKILL_DIR/SKILL.md' | head -1 | grep -q '#'"
check "bash available" "command -v bash"
check "echo works" "echo hello"

echo ""
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ] && exit 0 || exit 1
