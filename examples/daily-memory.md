# Daily Memory: 2026-03-23

## Summary
Productive day focused on infrastructure work and a new feature deployment.

## API Refactoring
**09:15** Refactored auth middleware to support JWT + API key authentication. Added rate limiting (100 req/min per key). Tests passing.
**09:45** Deployed to staging, verified with curl — all endpoints responding correctly.

## Dashboard Update
**11:00** Added real-time WebSocket connection to dashboard. Replaced polling with push updates. CPU usage dropped ~15%.
**11:30** Fixed timezone display bug — was showing UTC, now uses user's configured timezone.

## Infrastructure
**14:00** Disk usage hit 87% — cleaned up old log files and Docker images. Down to 62%.
**14:15** Updated SSL certificate (was expiring in 5 days). New cert valid until 2027-03-23.

## Decisions Made
- **JWT over sessions:** Chose JWT for API auth because stateless = simpler scaling. Trade-off: can't revoke individual tokens without a blocklist.
- **WebSocket over polling:** Dashboard was making 60 API calls/min per user. WebSocket reduces to 1 persistent connection.

## Obligations
- ✅ API Health: All endpoints responding <200ms
- ✅ Disk Space: 62% used (was 87%, cleaned up)
- ✅ Backups: Last backup 4 hours ago
- ⚠️ SSL: Renewed (was about to expire)

## Blocked
- Database migration for new user roles — waiting on schema approval

## Notes
- The WebSocket implementation uses reconnect with exponential backoff (1s → 2s → 4s → max 30s)
- Found a potential memory leak in the event handler — logged as task for tomorrow
