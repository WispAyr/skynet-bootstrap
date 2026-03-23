# HEARTBEAT.md

## Quick Checks

### 1. Obligation Health (PRIMARY — do this first)
Run obligation checks and report:
```bash
cd $WORKSPACE && ./tools/memdb obligation report
```
If any obligations are FAILING or STALE, investigate and report.

To update an obligation status after checking:
```bash
./tools/memdb obligation check <id> <pass|fail|warn> "detail"
```

### 2. System Resources
- Check load avg + free RAM. Alert if load >6 or free RAM <200MB.
- Check disk usage. Alert if >95%.
- Review process count and total memory footprint.

### 3. Active Tasks (memdb first)
```bash
./tools/memdb task list --status=active
```
Flag any task not updated in >7 days. Check `memory/active-tasks.md` as backup.

### 4. Sub-agent Reports
Scan `memory/subagent-reports/` for new reports since last heartbeat. Incorporate key findings.

### 5. Git Audit (daily, first morning beat only)
Flag orphaned repos, unpushed changes.

### 6. Sentinel Alerts
Check `data/sentinel-alerts.json` for infrastructure changes.

## State
Update `memory/skynet-state.json` after checks.

If nothing needs attention: HEARTBEAT_OK
