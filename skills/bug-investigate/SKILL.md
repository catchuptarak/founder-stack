---
name: bug-investigate
version: 1.0.0
description: "Systematically diagnose and fix a bug. Use for: there's a bug, something is broken, error, it's not working, investigate this issue, root cause analysis, debug."
allowed-tools:
  - Read
  - Bash
  - Edit
  - Write
triggers:
  - bug-investigate
  - there's a bug
  - something is broken
  - it's not working
  - investigate this issue
  - debug
  - error
---

## Purpose

Diagnose the root cause of a bug, understand why it happens and implement a targeted fix.

---

## Step 1 — Understand the bug

Collect from the user:
1. **What was expected to happen?**
2. **What actually happened?** (error message, wrong output, crash)
3. **How to reproduce it?** (steps, inputs, conditions)
4. **When did it start?** (after a specific change? always?)

---

## Step 2 — Gather evidence

```bash
# Check recent git changes
git log --oneline -10 2>/dev/null

# Check for error logs
find . -name "*.log" -newer . -mtime -1 2>/dev/null | head -5

# Check for error patterns in source
grep -rn "TODO\|FIXME\|HACK\|BUG\|XXX" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -20
```

---

## Step 3 — Locate the code path

```bash
# Find the relevant function/file
grep -rn "[keyword from error message]" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -20
```

Read the relevant files around the suspected code path.

---

## Step 4 — Form and test hypothesis

State a clear hypothesis: "The bug is caused by X because Y."

Verify by reading the code — does the hypothesis explain all observed symptoms?

---

## Step 5 — Implement fix

Apply the minimal change that fixes the root cause without side effects.

Write a test that would have caught this bug:

```python
def test_bug_fix():
    # Arrange: set up the conditions that caused the bug
    # Act: trigger the code that was broken
    # Assert: verify the correct behavior now
```

---

## Step 6 — Output

```markdown
## Bug Investigation

### Issue
[Description]

### Root Cause
[Why it happened — specific and accurate]

### Code Path
[File:line → File:line showing the execution path to the bug]

### Fix Applied
[What was changed and why]

### Test Added
[Description of test that covers this case]

### How to Verify
1. [Steps to confirm the fix works]

### Prevention
[How to prevent similar bugs — optional]
```
