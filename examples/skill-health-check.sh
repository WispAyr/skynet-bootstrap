#!/bin/bash
# skill-health-check.sh — Run test.sh in every skill directory
# Usage: ./skill-health-check.sh [skills-directory]
set -euo pipefail

SKILLS_DIR="${1:-$(cd "$(dirname "$0")/../skills" 2>/dev/null && pwd || echo "./skills")}"
HEALTHY=0; FAILING=0; UNTESTED=0

echo "=== Skill Health Check ==="
echo "Scanning: $SKILLS_DIR"
echo ""

for skill_dir in "$SKILLS_DIR"/*/; do
  [ -d "$skill_dir" ] || continue
  skill_name=$(basename "$skill_dir")

  if [ -f "$skill_dir/test.sh" ]; then
    if bash "$skill_dir/test.sh" 2>/dev/null; then
      echo "✅ $skill_name"
      HEALTHY=$((HEALTHY+1))
    else
      echo "❌ $skill_name"
      FAILING=$((FAILING+1))
    fi
  else
    echo "⚠️  $skill_name (no test.sh)"
    UNTESTED=$((UNTESTED+1))
  fi
done

echo ""
echo "Summary: $HEALTHY healthy, $FAILING failing, $UNTESTED untested"
[ "$FAILING" -eq 0 ] && exit 0 || exit 1
