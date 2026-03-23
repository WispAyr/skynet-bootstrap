# Observation Compression

When writing to daily memory files (`memory/YYYY-MM-DD.md`), compress verbose logs into human-readable summaries.

## Format

### Raw (Don't Write This)
```
2025-02-05 14:32:17 | exec | npm install axios | success | 2.3s
2025-02-05 14:32:45 | exec | npm install express | success | 1.8s
2025-02-05 14:33:02 | edit | src/api.js | added endpoint | 45 lines
2025-02-05 14:35:18 | exec | npm test | 12 passed | 3.2s
```

### Compressed (Write This)
```
**14:32** Added axios + express dependencies, created API endpoint in `src/api.js`, tests passing
```

## Compression Rules

1. **Time granularity:** HH:MM only, not seconds
2. **Group related actions:** Multiple installs → "Added X + Y dependencies"
3. **Intent over action:** "Set up HTTP client" not "ran npm install axios"
4. **Outcome over process:** "Tests passing" not "ran npm test, 12 tests, 3.2s"
5. **Context over commands:** "Fixed CORS issue" not "edited nginx.conf line 47"

## Section Headers

Use descriptive headers that summarize the work block:

```markdown
## Analytics Dashboard

**10:15** Connected WebSocket to backend, fixed service URL
**10:32** Removed mock mode, dashboard now shows live data
**10:45** Added round-robin cycling
```

## When to Expand

Keep detail when:
- Debugging complex issues (the steps matter)
- Configuration values that might be needed later (ports, paths)
- Decisions with rationale ("chose X over Y because...")

## Token Budget

Target: ~50-100 words per major work block, not per action.
