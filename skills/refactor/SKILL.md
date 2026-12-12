---
name: refactor
version: 1.0.0
description: "Refactor existing code to improve clarity, reduce duplication, or improve structure — without changing behavior. Use for: refactor this, clean up code, reduce duplication, improve structure, technical debt, simplify this code."
allowed-tools:
  - Read
  - Edit
  - Bash
triggers:
  - refactor
  - clean up code
  - reduce duplication
  - improve structure
  - technical debt
  - simplify this code
  - code cleanup
---

## Purpose

Improve the internal structure of code without changing its external behavior. Reduce complexity, eliminate duplication, and improve readability — making the codebase easier to work with going forward.

---

## Step 1 — Understand the scope

Ask if not already clear:
- What area of code needs refactoring? (specific file, feature, or the whole codebase)
- What is the main problem? (too long, duplicated, hard to understand, mixed concerns)
- Are there tests that verify current behavior? (critical — refactoring without tests is risky)

---

## Step 2 — Assess before changing

```bash
# Get a picture of what we're working with
wc -l [target_file]
grep -n "def \|function \|class " [target_file] 2>/dev/null | head -30

# Check if tests exist
find . -name "test_*.py" -o -name "*.test.ts" 2>/dev/null | grep -v node_modules | head -10
```

Read the code to identify:
- Functions doing more than one thing
- Duplicated logic (copy-paste patterns)
- Long functions (> 40 lines usually indicates too much responsibility)
- Deeply nested conditionals
- Magic numbers and strings without names
- Inconsistent naming conventions

---

## Step 3 — Run existing tests first

```bash
# Verify tests pass BEFORE making any changes
python -m pytest 2>/dev/null || npm test 2>/dev/null
```

If there are no tests covering the code, say so and recommend writing tests first. Refactoring without tests is high-risk.

---

## Step 4 — Plan the refactor

Before touching code, produce a brief plan:

```markdown
## Refactor Plan: [File or Feature]

### Current Problems
1. [Problem] — [Where]
2. [Problem] — [Where]

### Planned Changes
1. [Extract X function from Y] — [Why]
2. [Rename Z to W] — [Why]
3. [Move A to B module] — [Why]

### What Will NOT Change
- External API/interface stays identical
- Behavior stays identical
- Tests pass before and after

### Risk Level
[Low / Medium — with reasoning]
```

For non-technical founders: show the plan and explain the value before making changes.

---

## Step 5 — Apply refactors incrementally

Apply one change at a time. After each change, verify the code still works:

```bash
# Check syntax is valid
python -c "import [module]" 2>/dev/null || node -e "require('./[file]')" 2>/dev/null

# Run tests after each meaningful change
python -m pytest 2>/dev/null || npm test 2>/dev/null
```

### Common refactoring patterns

**Extract function** — when a block of code does one identifiable thing:
```python
# Before: logic inline in a 60-line function
# After: extracted into a named function that explains what it does
def calculate_discount(order_total: float, user_tier: str) -> float:
    ...
```

**Replace magic number with constant:**
```python
# Before
if attempts > 3:

# After
MAX_LOGIN_ATTEMPTS = 3
if attempts > MAX_LOGIN_ATTEMPTS:
```

**Flatten nested conditionals with early returns:**
```python
# Before (deeply nested)
def process(data):
    if data:
        if data["type"] == "A":
            if data["value"] > 0:
                return do_thing(data)

# After (early returns)
def process(data):
    if not data:
        return None
    if data["type"] != "A":
        return None
    if data["value"] <= 0:
        return None
    return do_thing(data)
```

---

## Step 6 — Verify and summarize

Run tests one final time after all changes:

```bash
python -m pytest -v 2>/dev/null || npm test 2>/dev/null
```

```markdown
## Refactor Summary

### Changes Made
| Change | File | Before → After |
|---|---|---|
| [Description] | [path:line] | [Before state → After state] |

### Lines of Code
Before: [N] | After: [N] | Change: [N]

### Tests Status
[All N tests passing / N tests added]

### Behavior Changed
No — external behavior is identical.
```

---

## Constraints

- **Behavior must not change.** If behavior changes, that is a bug fix or feature, not a refactor.
- **Never refactor without tests.** If tests don't exist, write them first (use `/test-write`).
- **Do not refactor scope-creep.** If you spot other problems, note them but don't fix them in this change.
- **Small steps.** One conceptual change per commit. Don't do 10 things at once.
- **For non-technical founders:** Explain what the refactor improves and why it matters before touching the code.
