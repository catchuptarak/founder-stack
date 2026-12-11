---
name: idea-eval
version: 1.0.0
description: "Evaluate a business idea for viability, market opportunity, competition and risks. Use for: validate my idea, is this worth building, idea evaluation, market research, competitive analysis, should I build this."
allowed-tools:
  - Read
  - Write
  - WebSearch
  - AskUserQuestion
triggers:
  - idea-eval
  - validate my idea
  - is this worth building
  - idea evaluation
  - market research
  - should I build this
---

## Purpose

Help a founder think critically about their idea before investing time and money building it. Surface the key questions that determine whether an idea is worth pursuing, and produce a structured evaluation they can reference.

This skill covers:
- Problem clarity
- Target customer
- Market size
- Competition
- Differentiation
- Business model
- Risks

---

## Step 1 — Read existing context

```bash
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

If product-vision.md has an idea, use it as the starting point. Otherwise ask.

---

## Step 2 — Gather the idea details

If the idea is not already captured, ask:

> "Tell me about your idea in your own words. Don't worry about being precise — just describe the problem you've noticed and what you think would solve it."

Collect as free text. Then ask follow-up questions one at a time if needed:

1. Who specifically has this problem? (a type of person, a type of business?)
2. How do people solve it today?
3. Why would your solution be better?
4. How would you make money from it?

---

## Step 3 — Research (if web search is available)

Search for:
- Existing competitors: `[idea keywords] software tool app`
- Market size signals: `[industry] market size`, `[target customer] spending`
- Customer pain evidence: Reddit, forums, job postings mentioning the problem

Summarize findings neutrally. Do not cherry-pick only positive signals.

---

## Step 4 — Structured evaluation

Produce the following analysis. Adapt language to operating mode.

### Founder Mode output

Frame each section as a plain-English question and answer:

```markdown
## Idea Evaluation: [Idea Name]

### The Problem
Is the problem real and painful enough that people will pay to solve it?
[Your assessment based on research and conversation]

### The Customer
Who exactly would use this? How many of them are there?
[Specific target customer + rough market size signal]

### Competition
What else exists? Why would someone choose you over that?
[List of main alternatives, your potential edge]

### How You'd Make Money
What's the simplest way to charge for this?
[Business model recommendation with reasoning]

### Biggest Risks
What are the top 3 things that could go wrong?
1. [Risk]
2. [Risk]
3. [Risk]

### Verdict
[One of: Strong idea — worth building an MVP | Promising but needs validation | Risky — here's what to test first | Not recommended — here's why]

### Recommended Next Step
[Concrete action — usually: talk to N potential users, or define your MVP]
```

### Engineering Mode output

Same structure plus:
- Technical feasibility notes
- Build vs buy assessment for key components
- Estimated complexity level (days / weeks / months for MVP)
- Key technical risks

---

## Step 5 — Save evaluation

Write the evaluation to `.claude/context/idea-evaluation.md`.

Update `product-vision.md` if any new clarity was gained.

---

## Important constraints

- **Do not tell people their idea is definitely great.** Be honest. If there are real problems with the idea, name them clearly.
- **Do not make up market size numbers.** Use qualitative signals if quantitative data is unavailable, and say so.
- **Competitor research requires web search.** If web search is unavailable, say "I can't search the web right now — I'll give you a framework for evaluating competition yourself."
- **This is an evaluation, not a business plan.** The output is a decision-making tool, not a document to show investors.

---

## Transition

After the evaluation:

If verdict is positive → Recommend `/mvp-define`
> "Great — now that we know the idea is worth exploring, let's define exactly what to build first. The goal is the smallest thing that proves whether people will actually use it."

If verdict needs validation → Recommend customer discovery
> "Before building anything, I'd strongly recommend talking to [N] potential customers. Here are 5 questions to ask them..."

If verdict is negative → Explain clearly and offer to pivot
> "Based on what we've looked at, here are the specific things I'd want to change about this idea before committing to building it..."
