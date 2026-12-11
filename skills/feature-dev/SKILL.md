---
name: feature-dev
version: 1.0.0
description: "Plan and implement a software feature, following established patterns and security best practices. Use for: build a feature, implement this, add functionality, create an endpoint, build the UI, write the code."
allowed-tools:
  - Read
  - Write
  - Edit
  - Bash
  - AskUserQuestion
triggers:
  - feature-dev
  - build a feature
  - implement this
  - add functionality
  - write the code
  - create endpoint
  - build the UI
---

## Purpose

Design and implement a specific feature following established architecture patterns. Covers backend, frontend and full-stack features.

Produces clean, maintainable, tested code with appropriate security controls.

---

## Step 1 — Read context

```bash
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Read any existing feature spec
cat .claude/context/feature-spec.md 2>/dev/null
```

Also read relevant existing code to understand patterns:

```bash
# Find similar existing features
ls -la
find . -name "*.py" -o -name "*.ts" | grep -v node_modules | grep -v __pycache__ | head -20
```

---

## Step 2 — Understand the feature

If no feature spec exists, ask:

1. **What should this feature do?** (Describe the user action and outcome)
2. **Who uses it?** (Which user type)
3. **What data is involved?** (What needs to be stored or retrieved)
4. **Are there any existing patterns to follow?** (Or read existing code to find them)

---

## Step 3 — Design before coding

Before writing any code, produce a brief design:

```markdown
## Feature Design: [Feature Name]

### User Story
As a [user], I want to [action] so that [outcome].

### Technical Approach
[1-3 sentences describing the implementation plan]

### Files to Create/Modify
| File | Action | Purpose |
|---|---|---|
| [path] | Create/Modify | [What it does] |

### Data Changes
[Any new database tables, fields or migrations needed]

### API Contract (if applicable)
- Method: POST/GET/PUT/DELETE
- Path: /api/...
- Request: { field: type }
- Response: { field: type }

### Security Considerations
[Input validation, auth requirements, rate limiting]

### Tests to Write
1. [Unit test]
2. [Integration test]
```

**For non-technical founders:** Show this design and ask for confirmation before writing code.
> "Here's what I'm going to build. Does this match what you had in mind?"

---

## Step 4 — Implement

Follow these standards:

### Code quality
- Write clear, readable code with meaningful variable names
- Handle errors explicitly — no silent failures
- Validate all external inputs at the boundary
- Never hardcode credentials or secrets
- Use environment variables for configuration

### Security checklist (always apply)
- [ ] Input validated before use (type, length, format)
- [ ] Authentication required where appropriate
- [ ] SQL queries use parameterized statements or ORM
- [ ] File uploads check type and size
- [ ] Error messages do not leak internal details

### Testing
Write at least one test per business logic function:

```bash
# Run tests after implementation
# Python
python -m pytest tests/ -v 2>/dev/null
# Node/TypeScript
npm test 2>/dev/null || npx jest 2>/dev/null
```

---

## Step 5 — Verify implementation

```bash
# Check the app still starts
# Python FastAPI
python -m uvicorn main:app --host 0.0.0.0 --port 8000 &
sleep 2 && curl -s http://localhost:8000/health | head && kill %1 2>/dev/null

# Node
node -e "require('./src/app')" 2>/dev/null && echo "App loads OK"
```

Run any existing tests to check for regressions:

```bash
python -m pytest 2>/dev/null || npm test 2>/dev/null
```

---

## Step 6 — Summarize

```markdown
## Feature Implementation Summary: [Feature Name]

### What Was Built
[Plain-English description]

### Files Changed
| File | Change |
|---|---|
| [path] | [What changed] |

### How to Test
1. [Step-by-step testing instructions]

### Known Limitations
[Any shortcuts taken, things not yet implemented]

### Next Steps
[What to build next]
```

---

## Constraints

- **Never implement consequential features without first showing the design and getting approval from the founder** (especially for non-technical founders)
- **Never introduce dependencies without explaining what they are and why they're needed**
- **Never write code that stores secrets in files** — always use environment variables
- **Do not modify production database directly** — migrations only
- **Do not push code** — always leave that to the founder
