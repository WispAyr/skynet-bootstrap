# Skills System

Skills are trigger-based capabilities that extend the AI's abilities. They're loaded on demand when a matching trigger is detected, keeping the context window lean.

## Structure

```
skills/
├── my-skill/
│   ├── SKILL.md          # Instructions the AI follows
│   ├── scripts/           # Supporting shell/Python scripts
│   ├── references/        # Reference docs, schemas, examples
│   └── assets/            # Images, templates, data files
```

The only required file is `SKILL.md`. Everything else is optional.

## SKILL.md Format

```markdown
# Skill Name

## Triggers
- "keyword one", "keyword two"
- When the user asks about X

## What This Skill Does
Brief description of the capability.

## Instructions
Step-by-step instructions for the AI to follow.

## Scripts
- `scripts/helper.sh` — What it does
- `scripts/process.py` — What it does

## References
- `references/api-docs.md` — API documentation
```

## How Skills Are Loaded

1. OpenClaw scans the `skills/` directory on startup
2. Each skill's description is registered in the available skills list
3. When a user request matches a skill's trigger, the AI reads its `SKILL.md`
4. The AI follows the instructions in the skill file

## Creating a New Skill

1. Create a directory: `skills/my-new-skill/`
2. Write `SKILL.md` with triggers and instructions
3. Add any supporting scripts or references
4. Test by triggering the skill in conversation

## Best Practices

- **Keep SKILL.md focused** — One capability per skill
- **Use scripts for complex operations** — Don't put long bash commands in SKILL.md
- **Include examples** — Show the AI what good output looks like
- **Reference external docs** — Don't duplicate; point to the source
- **Version control** — Skills are code; commit them to git

## Archiving Skills

Move unused skills to `skills/_archived/` to keep the active list clean. They can be restored by moving them back.

## Example

See `examples/skills/hello-world/SKILL.md` for a minimal working skill.
