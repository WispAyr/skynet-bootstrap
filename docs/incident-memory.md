# Incident Memory Patterns

When incidents happen, the resolution knowledge shouldn't disappear. Incident memory captures what went wrong, how it was fixed, and makes that knowledge searchable for future incidents.

## Commands

### `memdb incident add "title" --severity=high --symptoms="..." --tags="..."`
Creates a new incident record. Fill in root cause and resolution as you work.

### `memdb incident list [--severity=...] [--resolved|--open]`
Lists incidents, filtered by severity or resolution status.

### `memdb incident resolve <id> --root-cause="..." --steps="..." --time=30`
Marks an incident as resolved with root cause, resolution steps, and time taken.

### `memdb incident similar "disk full"`
Searches past incidents by symptom keywords. Returns matching incidents with their resolutions.

## Schema

```sql
CREATE TABLE incidents (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  severity TEXT DEFAULT 'medium',
  symptoms TEXT,
  root_cause TEXT,
  resolution_steps TEXT,
  resolution_time_mins INTEGER,
  resolved_at DATETIME,
  tags TEXT,
  created_at DATETIME
);
```

## Workflow

### During an Incident
1. `memdb incident add "POS backend 500 errors" --severity=high --symptoms="health endpoint returning 500, PM2 shows restart loop" --tags="pos,backend"`
2. Investigate and fix
3. `memdb incident resolve <id> --root-cause="OOM kill due to memory leak in session handler" --steps="1. Restarted PM2 2. Increased max-memory-restart to 500M 3. Identified leak in /src/sessions.ts line 42" --time=45`

### When a New Incident Occurs
1. `memdb incident similar "500 errors PM2 restart"` — check if this has happened before
2. If a match exists, try the previous resolution first
3. If it works, log it as a new incident referencing the pattern

## Example

```
$ memdb incident similar "disk full"

Found 2 similar incidents:

[INC-1] "Production disk 95% full" (2026-02-15, severity: high)
  Symptoms: df showing 95%, log files growing
  Resolution: Archived logs older than 7 days, set up logrotate
  Time: 20 min

[INC-2] "Build artifacts filling disk" (2026-01-28, severity: medium)  
  Symptoms: /tmp full, builds failing
  Resolution: Cleared /tmp/build-*, added cleanup to CI pipeline
  Time: 15 min
```

## Why This Matters

Without incident memory, the agent (or human) solves the same problem from scratch every time. With it, resolution time drops dramatically for recurring patterns.
