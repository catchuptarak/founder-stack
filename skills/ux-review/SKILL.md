---
name: ux-review
version: 1.0.0
description: "Review a user interface or user flow for usability, clarity, and conversion. Use for: UX review, UI review, usability, improve the UI, user experience, is my UI good, make it easier to use, onboarding review."
allowed-tools:
  - Read
  - Bash
  - AskUserQuestion
triggers:
  - ux-review
  - UI review
  - usability review
  - improve the UI
  - user experience review
  - is my UI good
  - onboarding review
  - make it easier to use
---

## Purpose

Review a user interface or flow for clarity, usability and conversion. Identify where users get confused, where they drop off, and what would make the experience simpler and more effective.

---

## Step 1 — Read context

```bash
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Find UI files
find . -name "*.tsx" -o -name "*.jsx" -o -name "*.vue" 2>/dev/null | grep -v node_modules | grep -v ".test." | head -20
```

---

## Step 2 — Understand what to review

Ask:
1. **What flow or screen are we reviewing?** (onboarding, payment, main dashboard, specific feature)
2. **Who is the target user?** (non-technical, developer, business person)
3. **What is the user trying to accomplish?**
4. **Is there a specific problem you've noticed?** (users dropping off, confused feedback, support tickets about this area)

---

## Step 3 — Review the code or description

Read the relevant UI files. Look for:

### Clarity issues
- Labels that don't explain what they do
- Buttons with generic labels ("Submit", "Click here")
- Error messages that describe the error but not how to fix it
- Forms that ask for information without explaining why
- Jargon the target user wouldn't understand

### Flow issues
- Required steps that could be deferred or removed
- Decisions the user shouldn't have to make
- Missing progress indicators for multi-step flows
- No way to go back or undo
- Unclear what happens after clicking a button

### Friction points
- Required fields that aren't truly required
- Too many options presented at once
- No defaults for optional fields
- Poor mobile experience
- Slow operations without loading indicators

### Trust signals (for new users)
- Missing explanation of what the product does
- No social proof or examples
- Unclear privacy/data handling
- No clear way to get help

---

## Step 4 — Produce findings

```markdown
## UX Review: [Screen / Flow Name]

### User Goal
[What the user is trying to accomplish]

### User: [Target user profile]

---

### Critical Issues
*Users cannot complete their goal because of these*

| Issue | Location | What Happens | How to Fix |
|---|---|---|---|
| [Issue] | [File/component] | [User impact] | [Specific fix] |

---

### High Impact Improvements
*Users can complete the goal but these create friction or confusion*

| Issue | Location | Friction | Suggested Change |
|---|---|---|---|
| [Issue] | [File/component] | [What's hard] | [Improvement] |

---

### Nice to Have
*Would improve the experience but not blocking*

1. [Improvement]
2. [Improvement]

---

### What Works Well
1. [Specific positive]
2. [Specific positive]

---

### Recommended Fix Order
1. [Most important first]
2. ...

---

### Quick Wins (< 1 hour each)
1. [Change] — [File to modify]
2. [Change] — [File to modify]
```

---

## Step 5 — Onboarding-specific review

If reviewing onboarding, apply this additional framework:

**The "Aha moment" test:** How many steps does it take for a new user to experience the core value? The goal is fewer than 3.

**The "Mom test" for UI:** Could your mom (or someone with no technical background) figure out what to do next without help?

**Drop-off risk points:**
- Registration form (every required field costs ~5% conversions)
- Email verification (20–40% of users never verify)
- Complex setup steps (break into smaller increments)
- Empty state (new users with no data are most likely to leave)

---

## Founder Mode guidance

Explain UX tradeoffs:
> "Every field you add to the signup form costs you users. Every click between a user and their goal costs you users. The goal of a good UX review is to find and remove those costs — not to make it pretty, but to make it effective."

---

## Constraints

- **Cite specific components or files** for every finding — not vague suggestions.
- **Prioritize by user impact.** A confusing label on a rarely-used screen matters less than a broken primary flow.
- **This skill produces findings only.** Use `/feature-dev` to implement changes.
- **Consider the actual user, not an idealized one.** Most users will not read instructions. Design for that.
