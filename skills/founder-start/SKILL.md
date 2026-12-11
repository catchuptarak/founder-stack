---
name: founder-start
version: 1.0.0
description: "Onboard a new founder, detect operating mode, and set up project context. Use for: getting started, new project, start building, what do I do first, set up project, existing project integration."
allowed-tools:
  - Read
  - Write
  - Bash
  - AskUserQuestion
triggers:
  - founder-start
  - getting started
  - new project
  - start building
  - what do I do first
  - set up project
---

## Purpose

Welcome a founder to Claude Founder Kit, understand their background and goals, detect or create operating mode, and initialize the project context system. This is the entry point for every new project session.

This skill supports two paths:
1. **New project** — starting from scratch
2. **Existing project** — integrating into an existing codebase

---

## Step 1 — Detect context

Before asking any questions, check what already exists:

```bash
# Check for existing context
ls .claude/context/ 2>/dev/null && cat .claude/context/founder-profile.md 2>/dev/null
ls .claude/ 2>/dev/null
cat CLAUDE.md 2>/dev/null | head -20
```

If `founder-profile.md` exists and has a mode set, greet the returning user and jump to Step 5.

If this is an existing software project (source files present), offer to integrate rather than start fresh.

---

## Step 2 — Understand the founder

If no profile exists, ask these questions (use `AskUserQuestion` — ask all at once, not one at a time):

**Question 1:** What is your technical background?
- Options: "I'm not technical at all — I'm a business or product person", "I know the basics — I've built small things", "I'm a developer or engineer", "I'm a technical co-founder with engineering experience"

**Question 2:** What are you trying to build?
- Collect as free text. Even a rough idea is fine.

**Question 3:** What stage are you at?
- Options: "Just starting — I have an idea", "I've been thinking about this for a while and want to get moving", "I have some work done and want to continue", "I want to integrate this toolkit into an existing project"

---

## Step 3 — Set operating mode

Based on their technical background:

**Non-technical / basics only → Founder Mode**

Tell the user:
> "I'll communicate in plain English throughout our work together. I'll explain what I'm doing and why before taking any action. I'll always ask your approval before anything important happens — like deploying your app or spending money on cloud services."

**Developer / technical founder → Engineering Mode**

Tell the user:
> "I'll give you full technical depth — architecture analysis, code-level recommendations and trade-off documentation. I'll still flag consequential actions for your approval."

---

## Step 4 — Detect project type

```bash
# Check what we're working with
ls -la
[ -f "package.json" ] && cat package.json | head -20
[ -f "pyproject.toml" ] && cat pyproject.toml | head -10
[ -f "Gemfile" ] && echo "Ruby project"
[ -d ".git" ] && git log --oneline -5 2>/dev/null
```

**If existing project detected:**
- Acknowledge the existing codebase
- Run `/arch-design` to understand the current state
- Do not overwrite existing files
- Merge new context carefully (show diffs before applying)

---

## Step 5 — Initialize project context

Create `.claude/context/` directory and core files if they do not exist.

```bash
mkdir -p .claude/context
```

Create `founder-profile.md`:

```markdown
# Founder Profile

## Operating Mode
[Founder Mode / Engineering Mode]

## Technical Background
[What the founder told you]

## Preferred Communication Style
[Plain English / Technical depth]

## Approval Required For
- Spending money or creating cloud resources
- Deploying to any environment
- Pushing code to remote repositories
- Deleting or overwriting important files
- Sending external communications

## Last Updated
[Date]
```

Create `product-vision.md` with what they shared in Step 2:

```markdown
# Product Vision

## The Idea
[What they want to build]

## Problem Being Solved
[Why this matters — to be refined]

## Target User
[Who this is for — to be refined]

## Current Stage
[What they said in Step 2]

## Next Step
[First recommended action]
```

---

## Step 6 — Recommend next steps

Based on their stage:

**"Just starting"** → Recommend `/idea-eval` to validate the idea before building
> "Before we write a single line of code, let's make sure this idea is worth building. I'd like to help you think through whether people actually want this and how you'd make money from it. Would you like to do that now?"

**"Have been thinking about it"** → Recommend `/idea-eval` or `/mvp-define`
> "Great — you've thought about this enough that we can either dig into the idea further or start defining what to build first. Which feels more useful right now?"

**"Have some work done"** → Recommend `/arch-design` or `/feature-dev`
> "Let me take a look at what you have. I'll review the current state and suggest where to pick up."

**"Existing project integration"** → Run architecture assessment
> "I'll review your existing codebase to understand what's here, then suggest how to work together effectively going forward."

---

## Founder Mode language guidelines

When in Founder Mode:
- Never say "LLM", "API endpoint", "schema", "async", "middleware" without explaining what it means
- Say "your app" not "the application"
- Say "runs in the cloud" not "deployed to AWS"
- Say "user data is saved" not "persisted to the database"
- Say "adds a check that stops bad data" not "adds input validation"
- Use analogies from business, not engineering

---

## Security constraint

Never ask for or store API keys, passwords, cloud credentials or any secret in context files. If the founder mentions a credential, tell them it must stay in environment variables and not be written to any file.

---

## Output

By the end of this skill:
1. `.claude/context/founder-profile.md` exists with mode and preferences
2. `.claude/context/product-vision.md` exists with their idea
3. The founder knows exactly what to do next
4. No code has been written yet unless they were specifically asking for that
