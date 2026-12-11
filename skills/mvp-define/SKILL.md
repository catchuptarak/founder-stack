---
name: mvp-define
version: 1.0.0
description: "Define the minimum viable product — the smallest thing worth building to test your idea. Use for: MVP definition, what to build first, feature prioritization, scope, minimum viable product, what's the simplest version."
allowed-tools:
  - Read
  - Write
  - AskUserQuestion
triggers:
  - mvp-define
  - MVP definition
  - what to build first
  - minimum viable product
  - what's the simplest version
  - scope the product
---

## Purpose

Help a founder define the smallest, most focused version of their product that:
1. Delivers real value to a real user
2. Tests whether the core idea works
3. Can be built in weeks, not months

The output is a clear MVP scope document that drives everything that follows.

---

## Step 1 — Read existing context

```bash
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/idea-evaluation.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

---

## Step 2 — Establish the core value

Ask the founder (one question at a time):

1. **"What is the single most important thing your product does?"**
   The answer should fit in one sentence.

2. **"Who is the very first person who would use it — can you describe them specifically?"**
   (e.g., "a solo freelance designer who invoices clients", not "small businesses")

3. **"What does that person do *right now* to solve this problem, even if it's painful?"**
   (Excel spreadsheet, manual process, existing tool, nothing at all)

---

## Step 3 — List features

Ask:
> "List every feature you think the product needs. Don't filter yet — just get them all down."

Collect the full list.

---

## Step 4 — Apply MVP filter

For each feature, evaluate:

| Criterion | Question |
|---|---|
| Core value | Does this directly deliver the main value? |
| Validation | Does removing this prevent us from testing whether the idea works? |
| Must-have | Would users refuse to use the product without this? |

Sort into three buckets:

**MVP (build now):** Directly delivers core value. Can't test the idea without it.

**Post-MVP (build after validation):** Valuable but not essential to prove the concept works.

**Later / maybe:** Nice to have. Distraction at this stage.

---

## Step 5 — Scope the MVP

Write a clear MVP scope:

```markdown
## MVP Definition: [Product Name]

### Core Value Statement
[One sentence: "X helps Y do Z."]

### Primary User
[Specific description of the first user]

### The User Journey
Step-by-step, what does the user do in the MVP?
1. [First action]
2. [Second action]
3. ...
4. [They get the value here]

### MVP Features
| Feature | Why it's in the MVP |
|---|---|
| [Feature] | [Reason] |

### Explicitly Out of Scope (for now)
| Feature | Why it's deferred |
|---|---|
| [Feature] | [Reason] |

### Success Criteria
How will we know the MVP is working?
- [ ] [Measurable outcome — e.g., 10 users sign up and complete the core action]
- [ ] [Measurable outcome]

### Estimated Build Complexity
[Rough estimate based on features: days / 1-2 weeks / 3-4 weeks / 1-2 months]

### Recommended Technology
[Noted here — will be detailed in /stack-select]
```

---

## Step 6 — Founder Mode guidance

When in Founder Mode, add this section:

```markdown
### A note for you

The hardest part of an MVP is saying no. Every feature you remove now is not a feature you're giving up — it's scope you're deferring until you've proven the product works. 

The goal is not to build a complete product. The goal is to find out if people will actually use and pay for what you've built. That requires the fewest features possible that still deliver real value.

Once you have users, you'll know exactly what to build next.
```

---

## Step 7 — Save and transition

Save to `.claude/context/mvp-scope.md`.

Update `product-vision.md` with the product name and core value statement.

**Next steps:**

- If the founder is non-technical: Recommend `/stack-select` to choose technology
> "Now that we know what to build, we need to choose the technology. I'll recommend the simplest stack that fits your needs and budget."

- If the founder is technical: Recommend `/arch-design`
> "With the MVP defined, let's design the technical architecture before we start writing code."

---

## Constraints

- **Do not scope-creep.** If a founder keeps adding features, remind them gently that every feature has a build cost and delays validation.
- **Do not over-engineer the definition.** The MVP document should be readable in 5 minutes.
- **Complexity estimates are rough.** Make this clear. Actual timelines depend on the team, chosen technology and unforeseen issues.
