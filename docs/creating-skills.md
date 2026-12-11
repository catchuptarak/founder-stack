# Creating Custom Skills

Skills are Markdown files with YAML frontmatter that Claude Code loads and follows. Any team or project can create custom skills.

## File structure

Skills live in `~/.claude/skills/<skill-name>/SKILL.md` for global use, or `.claude/skills/<skill-name>/SKILL.md` for project-specific use.

## Required frontmatter

```yaml
---
name: my-skill-name
version: 1.0.0
description: "One-line description — shown in skill lists. Use for: trigger phrase 1, trigger phrase 2."
allowed-tools:
  - Read
  - Write
  - Bash
  - Edit
  - AskUserQuestion
triggers:
  - my-skill-name
  - natural language trigger
  - another trigger phrase
---
```

**`name`** — kebab-case identifier. Must be unique across all installed skills.

**`version`** — semantic version. Increment when you make significant changes.

**`description`** — shown in Claude's skill list. The `Use for:` section helps Claude route natural language requests to this skill. Be specific — vague descriptions cause the skill to be invoked for the wrong things.

**`allowed-tools`** — which tools the skill is allowed to use. Apply least-privilege:
- `Read` — read files
- `Write` — create new files
- `Edit` — modify existing files
- `Bash` — run shell commands
- `AskUserQuestion` — ask the user multiple choice or free text questions
- `WebSearch` — search the web
- `WebFetch` — fetch a specific URL

**`triggers`** — phrases that cause this skill to be invoked. Include the skill name and 2-5 natural language phrases.

## Skill body

The body is plain Markdown that Claude reads as instructions. Write it like you're briefing a smart colleague — clear, specific and actionable.

### Good skill structure

```markdown
## Purpose
[One paragraph explaining what this skill does and when to use it]

## Step 1 — [Action]
[What to do, including bash commands if needed]

## Step 2 — [Action]
[...]

## Output Format
[Template showing what to produce]

## Constraints
[What not to do, what requires approval, what to flag]
```

### Design principles

**Be specific, not generic.** "Review for security issues" is better than "Review the code." The more specific the instruction, the more useful the output.

**Include bash commands.** Skills can run real shell commands. Show the specific commands to run rather than describing them abstractly.

**Define output templates.** Show the exact format you want Claude to produce. Consistent output format makes skills more useful across sessions.

**List constraints explicitly.** What should the skill never do? What requires human approval? What should it flag but not act on?

**Adapt to operating mode.** Check `.claude/context/founder-profile.md` and change communication style accordingly.

## Example: Custom deployment skill

```markdown
---
name: deploy-staging
version: 1.0.0
description: "Deploy to staging environment. Use for: deploy to staging, push to staging, staging deploy."
allowed-tools:
  - Read
  - Bash
triggers:
  - deploy-staging
  - deploy to staging
  - push to staging
---

## Purpose

Deploy the current branch to the staging environment on Railway.
Always runs tests first. Shows deployment plan before executing.

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
git log --oneline -5
git status
```

## Step 2 — Run tests

```bash
npm test
```

If tests fail, stop and report. Do not deploy with failing tests.

## Step 3 — Show deployment plan

Report what will be deployed:
- Current branch name
- Last commit message
- Tests: passed/failed
- Target: staging environment

Ask for confirmation before proceeding.

## Step 4 — Deploy

```bash
# Only after confirmation
railway environment staging && railway up
```

## Constraints

- Never deploy if tests fail
- Always require explicit confirmation
- Never deploy to production (this skill is staging only)
```

## Project-specific skills

For skills that only make sense for your specific project (e.g., your company's deployment process), put them in `.claude/skills/` within the project repository. They'll be available only when Claude Code is run in that directory.

## Versioning and sharing

When publishing a skill as part of a team's toolkit:
1. Add a `CHANGELOG.md` noting what changed between versions
2. Test the skill on representative inputs before publishing
3. Document any project-specific setup required
4. Use semantic versioning: increment the minor version for new features, patch for fixes

## Validating skills

Run the validator to check your skills for common issues:

```bash
./validate.sh --repo
```

Checks:
- Required frontmatter fields present
- Triggers defined
- No hardcoded credentials
- No proprietary references
