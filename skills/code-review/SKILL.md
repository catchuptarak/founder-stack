---
name: code-review
version: 1.0.0
description: "Review code changes for quality, correctness, security and maintainability. Use for: code review, review my code, review this PR, review changes, check my code, is this code good."
allowed-tools:
  - Read
  - Bash
triggers:
  - code-review
  - review my code
  - review this PR
  - check my code
  - is this code good
  - review changes
---

## Purpose

Review code for quality, correctness, security risks and maintainability. Produce actionable findings. Does not modify code.

---

## Step 1 — Determine scope

```bash
# Changed files vs main/master
git diff main...HEAD --name-only 2>/dev/null || git diff --name-only HEAD~1 2>/dev/null

# Or review specific files if requested
```

---

## Step 2 — Read relevant code

Read the changed files. Also read any files they depend on to understand context.

---

## Step 3 — Review against checklist

### Correctness
- [ ] Logic is correct — does the code do what it claims?
- [ ] Edge cases handled (empty input, null values, large inputs)
- [ ] No off-by-one errors
- [ ] No race conditions in concurrent code

### Security
- [ ] No hardcoded credentials or secrets
- [ ] Input validated before use
- [ ] No SQL injection risk (parameterized queries or ORM)
- [ ] No path traversal risk (file operations)
- [ ] Auth required on protected endpoints
- [ ] Error messages don't leak internal details

### Code quality
- [ ] Functions do one thing
- [ ] Names are clear and meaningful
- [ ] No unnecessary complexity
- [ ] No copy-pasted code that should be shared
- [ ] Comments explain *why*, not *what*

### Error handling
- [ ] External calls wrapped in try/catch
- [ ] Errors logged with enough context to debug
- [ ] No silent failures
- [ ] Graceful degradation where appropriate

### Tests
- [ ] Business logic is tested
- [ ] Edge cases tested
- [ ] Tests are readable and meaningful

---

## Step 4 — Output

```markdown
## Code Review

### Summary
[1-2 sentence overall assessment]

### Critical Issues
*Must fix before merging*

| Issue | Location | Why It Matters | How to Fix |
|---|---|---|---|
| [Issue] | [File:line] | [Impact] | [Fix] |

### Recommendations
*Should fix but not blocking*

| Issue | Location | Suggestion |
|---|---|---|
| [Issue] | [File:line] | [Suggestion] |

### What Looks Good
1. [Specific positive observation]

### Decision
[ ] APPROVE — ready to merge
[ ] REQUEST CHANGES — fix critical issues first
[ ] DISCUSS — needs conversation before proceeding
```

---

## Constraints

- **Cite specific file and line numbers** for every finding
- **Do not rewrite the code** in this skill — produce findings only
- **Distinguish facts from opinions** — flag opinions clearly
- **Do not flag style issues as bugs** — only raise issues that affect correctness, security or maintainability
