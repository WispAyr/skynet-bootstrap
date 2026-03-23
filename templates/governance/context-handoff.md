# Context Handoff Protocol

When spawning a sub-agent, context is everything. A bad handoff wastes tokens, breaks things, and creates confusion. A good handoff makes the sub-agent as effective as you'd be.

## Required Sections

Every sub-agent spawn MUST include:

### 1. Objective
What needs to be done. Be specific — not "fix the API" but "the /users endpoint returns 500 when called with an empty body. Fix the validation in src/routes/users.ts."

### 2. What's Been Tried (and Failed)
- List previous attempts and why they didn't work
- Include error messages, not just "it failed"
- This prevents the sub-agent from repeating your mistakes

### 3. Sensitive Areas
- Files not to modify (e.g., "don't touch config/production.json")
- Services that are fragile (e.g., "POS backend is flaky — don't restart it")
- Data that's critical (e.g., "the SQLite DB has no backup right now")

### 4. Human Context
- Current priority: What matters most to the human right now?
- Mood/patience level: Is this urgent-stressed or casual-exploring?
- Time constraints: "Human is waiting" vs "overnight task"

### 5. Adjacent Work
- Other agents running in parallel and what they're touching
- File locks in place
- Recent changes that might affect this work

### 6. Known Constraints
- Broken infrastructure (SSH down, service unreachable)
- Missing tools or permissions
- Rate limits or quotas

## Bad Handoff Example

```
Fix the deployment script. It's broken.
```

## Good Handoff Example

```
## Task
Fix deploy.sh — it fails on the rsync step with "permission denied" 
to production server (10.10.10.5).

## Tried
- Checked SSH keys: key exists at ~/.ssh/deploy_key, permissions 600
- Manual SSH works fine: `ssh -i ~/.ssh/deploy_key deploy@10.10.10.5`
- The error only happens when rsync runs inside the script

## Don't Touch
- /etc/nginx/sites-enabled/* — nginx config was just fixed, don't restart
- The staging deploy script works fine — don't "unify" them

## Context
- Human is waiting on this — deployment blocked for 2 hours
- Another agent is working on the CI pipeline (T3) — don't modify .github/

## Constraints
- ZeroTier is flaky today — use direct IP, not ZT address
- The server has 500MB free disk — don't copy large files
```

## The Difference

The bad handoff forces the sub-agent to discover context through trial and error. The good handoff lets it start working immediately on the actual problem.
