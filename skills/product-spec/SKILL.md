---
name: product-spec
version: 1.0.0
description: "Write a clear, actionable feature specification. Use for: write a spec, feature specification, product requirements, user stories, acceptance criteria, define a feature properly."
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
triggers:
  - product-spec
  - write a spec
  - feature specification
  - product requirements
  - user stories
  - acceptance criteria
---

## Purpose

Translate a feature idea into a clear specification that both founders and developers can work from. Produces structured requirements, user stories and acceptance criteria.

---

## Step 1 — Read context

```bash
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

---

## Step 2 — Understand the feature

Ask:
1. What feature or improvement do you want to specify?
2. Who will use it?
3. What problem does it solve for them?
4. Are there any constraints (deadline, budget, technical)?

---

## Step 3 — Write the specification

```markdown
# Feature Specification: [Feature Name]

**Version:** 1.0
**Status:** Draft
**Last Updated:** [Date]

---

## Overview

### Problem Statement
[What problem this solves and why it matters]

### Solution
[High-level description of the feature]

### Success Metrics
How will we know this feature is successful?
- [ ] [Metric — e.g., "80% of users complete the onboarding flow"]
- [ ] [Metric]

---

## User Stories

### Primary Story
**As a** [type of user]
**I want to** [action]
**So that** [benefit / outcome]

### Additional Stories
1. As a [user], I want to [action] so that [benefit]
2. ...

---

## Acceptance Criteria

For each user story, define what "done" means:

### [User Story 1]
- [ ] Given [context], when [action], then [expected outcome]
- [ ] Given [context], when [action], then [expected outcome]
- [ ] Error case: Given [bad input], when [action], then [error handling]

---

## Functional Requirements

### Must Have (required for launch)
1. [Requirement]

### Should Have (high value, not blocking)
1. [Requirement]

### Won't Have (explicitly out of scope)
1. [Out of scope item and reason]

---

## Non-Functional Requirements

| Requirement | Target |
|---|---|
| Response time | < 2 seconds for most actions |
| Availability | 99.5% uptime |
| Data retention | [How long data is kept] |

---

## User Interface Notes
[Rough description or wireframe notes — not a full design]

---

## Technical Notes (Engineering Mode only)
[API contracts, data model changes, integration points]

---

## Open Questions
1. [Question that needs an answer before or during implementation]

---

## Dependencies
- [What else must be built or exist first]
```

---

## Step 4 — Save and link

Save to `.claude/context/specs/[feature-name].md`.

Update `current-milestone.md` if this spec is part of the current milestone.

---

## Constraints

- **A spec is not a design document.** It describes *what* to build and *why*, not *how* to build it.
- **Keep it concise.** A good spec fits on 1-2 pages. If it's longer, the feature is too big.
- **Leave architecture to `/arch-design`.** The spec mentions technical implications but doesn't prescribe the implementation.
