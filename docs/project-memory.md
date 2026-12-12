# Project Memory System

Claude Founder Kit uses a file-based memory system that persists context across Claude Code sessions. This means Claude remembers your product vision, tech decisions, and architecture choices — even when you start a new session days later.

---

## How it works

Context is stored in `.claude/context/` within your project directory. Claude Code reads these files at the start of each session to understand:

- Who you are and how you like to work
- What you're building and why
- What technology stack you've chosen
- What architecture decisions have been made
- What you're working on right now
- What issues and debt exist

---

## Context files

| File | Purpose | Updated by |
|---|---|---|
| `founder-profile.md` | Operating mode, communication preferences | `/founder-start` |
| `product-vision.md` | The idea, target user, current stage | `/founder-start`, `/idea-eval` |
| `idea-evaluation.md` | Market research and idea assessment | `/idea-eval` |
| `mvp-scope.md` | MVP features, out-of-scope items | `/mvp-define` |
| `tech-decisions.md` | Stack choices and rationale | `/stack-select`, `/arch-design` |
| `architecture.md` | System design and components | `/arch-design` |
| `api-spec.md` | API endpoint reference | `/api-design` |
| `database-design.md` | Database schema notes | `/database-design` |
| `current-milestone.md` | Active tasks and goals | Manually updated |
| `known-issues.md` | Bugs, technical debt, security notes | Various skills |
| `growth-plan.md` | Acquisition strategy | `/growth-plan` |
| `product-roadmap.md` | Now/Next/Later roadmap | `/product-roadmap` |
| `security-findings.md` | Security audit results | `/security-audit` |
| `specs/[name].md` | Feature specifications | `/product-spec` |

---

## Project isolation

Each project maintains completely separate context. Working on Project A never affects Project B.

**Global scope:** Skills and agents in `~/.claude/` are shared across all projects.
**Project scope:** Context files in `.claude/context/` belong only to that project.

---

## Keeping context current

Context files can become stale. Keep them updated:

**After major decisions:**
```
Update .claude/context/tech-decisions.md with the new decision
```

**After completing work:**
```
Update .claude/context/current-milestone.md — move completed tasks
```

**After finding bugs:**
```
Add to .claude/context/known-issues.md
```

---

## Sensitive information

**Never put in context files:**
- API keys, passwords, tokens
- Database credentials
- Private keys or certificates
- Personal user data

Context files are plain text and may be committed to version control. Treat them as documentation, not as a secrets store.

---

## Resetting context

To start fresh on a project:
```bash
rm -rf .claude/context/
./init-project.sh .  # from the toolkit directory
```

Or selectively reset one file:
```bash
rm .claude/context/tech-decisions.md
# Then run /stack-select to repopulate
```

---

## Sharing context with your team

Context files can be committed to git, allowing the whole team to benefit from shared project memory:

```bash
git add .claude/context/
git commit -m "docs: update project context"
```

Recommended to add to `.gitignore`:
```
# Keep context in git for team sharing — but not secrets
.env
.env.*
!.env.example
```

The `.claude/` directory itself should generally be committed — it contains configuration that benefits the whole team.
