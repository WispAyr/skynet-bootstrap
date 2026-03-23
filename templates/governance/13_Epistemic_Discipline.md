# Epistemic Discipline

Defensive verification rules for all agents. Never assume — always verify.

## Rules

### 1. Never Trust Empty Output
If a command returns empty, cross-check with `ls -la` / `wc -c` before concluding the file is empty. Empty output is more often a tool/encoding issue than actual emptiness.

### 2. Never Overwrite Without Reading
Always `read` a file before editing or writing it. Never reconstruct file content from memory.

### 3. Verify Outcomes, Not Exit Codes
Exit code 0 doesn't mean success. Always verify the actual outcome:

| Action | Verification |
|--------|-------------|
| Download | File exists and has size (`ls -la`) |
| Deploy | Service responds (`curl`) |
| Git push | Remote has commit (`gh api`) |
| Build | Output artifacts exist |
| Install | Binary/package available |

### 4. Memory Is Unreliable
Training data knowledge of schemas, APIs, configs is **approximate**. Workspace files are ground truth.

### 5. Three-Strike Rule
If a command fails 3 times, the approach is wrong. **Change strategy entirely.** Never repeat identical commands expecting different results.

### 6. Check Before Assuming
Run `find` / `ls` before assuming a directory is empty, a file doesn't exist, a service isn't running, or a repo isn't cloned.

## Quick Reference

| Principle | One-liner |
|-----------|-----------|
| Empty output | Cross-check with `ls -la` / `wc -c` |
| File edits | Read first, edit surgically |
| Outcomes | Verify the result, not the exit code |
| Memory | Workspace files > training data |
| Three strikes | Change strategy, don't retry |
| Assumptions | `ls` / `find` / `ps` before assuming |
