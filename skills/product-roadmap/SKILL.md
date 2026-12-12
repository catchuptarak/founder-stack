---
name: product-roadmap
version: 1.0.0
description: "Build a product roadmap that prioritizes what matters, defers what doesn't, and communicates clearly. Use for: roadmap, what to build next, prioritization, feature backlog, product planning, what should we focus on."
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
triggers:
  - product-roadmap
  - what to build next
  - prioritization
  - feature backlog
  - product planning
  - roadmap
  - what should we focus on
---

## Purpose

Build a focused, honest product roadmap using a "Now / Next / Later" framework. Connect features to business goals, force prioritization decisions, and produce a clear plan the founder can act on.

---

## Step 1 — Read context

```bash
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/current-milestone.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
# Read any existing specs
ls .claude/context/specs/ 2>/dev/null
```

---

## Step 2 — Gather inputs

Ask:
1. **What is your most important goal for the next 3 months?** (e.g., reach 100 paying customers, reduce churn below 5%, launch mobile app)
2. **What feedback have you received from users?** (What do they say they want? What do they complain about?)
3. **What are you considering building?** (List everything — don't filter yet)
4. **Are there any hard deadlines or external commitments?**

---

## Step 3 — Apply prioritization framework

For each potential feature or improvement:

### ICE Scoring
| Factor | 1-5 Scale |
|---|---|
| **Impact** — How much does this move the goal? | |
| **Confidence** — How certain are we it'll work? | |
| **Effort** — How hard is it? (5 = easy, 1 = very hard) | |

**ICE Score = Impact × Confidence × Effort**

### Filter by type
- **User-requested** — something multiple users have asked for
- **Retention fix** — something causing users to leave
- **Acquisition driver** — something that helps get new users
- **Technical debt** — something slowing down future development
- **Nice to have** — interesting but not tied to goals

---

## Step 4 — Build the roadmap

```markdown
## Product Roadmap: [Product Name]

**Updated:** [Date]
**Goal for this period:** [Main goal — 1 sentence]

---

### Now (This month)
*Building and shipping right now. Clear acceptance criteria. Assigned.*

| Feature | Why Now | Success Criteria | Owner |
|---|---|---|---|
| [Feature] | [Business reason] | [How we know it's done] | [Who] |

---

### Next (Next 1–2 months)
*Planned and prioritized. Waiting for "Now" to clear. May change based on what we learn.*

| Feature | Why This Order | Notes |
|---|---|---|
| [Feature] | [Reason for priority] | [Open questions] |

---

### Later (Backlog)
*Not prioritized yet. Good ideas we want to do eventually.*

| Feature | Why We Want It | Why Not Now |
|---|---|---|
| [Feature] | [Value] | [Reason deferred] |

---

### Won't Do (Explicitly declined)
*Ideas considered and rejected. Keeping this list prevents revisiting them.*

| Feature | Why We Said No |
|---|---|
| [Feature] | [Clear reason] |

---

### Open Questions
*Decisions we need to make before proceeding*

1. [Question] — [Who will decide and when]

---

### How to Update This Roadmap
Review this every 2–4 weeks. After every significant user feedback session. When a "Now" item ships, pull from "Next".
```

---

## Step 5 — Save and link

Save to `.claude/context/product-roadmap.md`.

Update `current-milestone.md` to reflect what's in "Now".

---

## Founder Mode guidance

Explain roadmap philosophy:
> "A roadmap is a hypothesis, not a promise. The 'Now' items are what you're building — they should be specific and achievable in days or weeks. The 'Later' items might change completely based on what you learn from real users. That's fine. The goal is to have a clear answer to 'what are we doing right now?' — not to predict the future."

---

## Constraints

- **Challenge vague features.** "Improve performance" is not a roadmap item. "Make the main dashboard load in under 1 second" is.
- **Connect features to goals.** If a feature doesn't connect to the stated goal, ask why it's in "Now".
- **Cap "Now" at 3–5 items.** A list of 20 items in "Now" means nothing is prioritized.
- **Never recommend building features before fixing retention.** If users aren't coming back, more features won't save it.
