#!/bin/bash
# Example: Seeding obligations into memdb
# Run this after bootstrap.sh to add your custom obligations

MEMDB="${1:-./tools/memdb}"

echo "Seeding example obligations..."

# Infrastructure
$MEMDB obligation add "API Health" \
  --category=ops --severity=critical \
  --check="curl -sf http://localhost:3000/health" \
  --expected="200"

$MEMDB obligation add "Disk Space" \
  --category=infra --severity=high \
  --check="df -h / | tail -1 | awk '{print \$5}' | tr -d '%'" \
  --expected="<90"

$MEMDB obligation add "Database Backups" \
  --category=ops --severity=high \
  --check="find /backups -name '*.sql' -mtime -1 | wc -l" \
  --expected=">0"

# Security
$MEMDB obligation add "SSL Certificates" \
  --category=security --severity=high \
  --check="echo | openssl s_client -connect localhost:443 2>/dev/null | openssl x509 -noout -enddate" \
  --expected="notAfter"

# Memory/AI
$MEMDB obligation add "Memory Persistence" \
  --category=ops --severity=medium \
  --check="test -f data/skynet-memory.db && echo ok" \
  --expected="ok"

echo "Done! Check with: $MEMDB obligation list"
