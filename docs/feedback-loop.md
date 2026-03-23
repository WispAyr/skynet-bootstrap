# Human Feedback Loop

Track whether the human liked what you did. Over time, this builds a model of preferences that pure instructions can't capture.

## Commands

### `memdb feedback add "context" --rating=positive --detail="..."`
Log feedback after completing work.

### `memdb feedback list [--rating=positive|negative|neutral] [--limit=20]`
View recent feedback.

### `memdb feedback stats`
Shows approval rate, common negative patterns, and trends.

## Schema

```sql
CREATE TABLE feedback (
  id TEXT PRIMARY KEY,
  context TEXT NOT NULL,
  rating TEXT CHECK(rating IN ('positive','negative','neutral')),
  detail TEXT,
  created_at DATETIME
);
```

## When to Log Feedback

- **Explicit**: Human says "nice work" → positive. "That's wrong" → negative.
- **Implicit**: Human undoes your change → negative. Human builds on your work → positive.
- **Neutral**: Human acknowledges without opinion → neutral.

Don't over-log. One feedback entry per meaningful interaction, not per message.

## Using Feedback

Before repeating a type of work, check past feedback:

```bash
memdb feedback list --rating=negative
```

If you see patterns like "too verbose commit messages" or "don't refactor without asking", adjust behavior accordingly.

### Stats Output

```
=== Feedback Stats ===
Total: 47 entries
  Positive: 34 (72%)
  Negative: 8 (17%)
  Neutral: 5 (11%)

Common negative patterns:
  - "too many notifications" (3x)
  - "changed files I didn't ask about" (2x)
  - "commit message too long" (2x)

Trend (last 7 days): 85% positive (improving)
```

## The Principle

Instructions tell you what to do. Feedback tells you *how* the human wants it done. Both matter, but feedback is the one that evolves.

## Integration

- Log feedback as part of task completion
- Review feedback stats on weekly heartbeat
- When negative feedback repeats 3+ times on the same pattern, add it to `AGENTS.md` as a rule
