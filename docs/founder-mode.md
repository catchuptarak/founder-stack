# Founder Mode Guide

Founder Mode is designed for people who want to build software products but don't have a technical background. This guide shows you how to use Claude Founder Kit from first idea to live product — without needing to understand the code.

---

## What Founder Mode does

When Claude is in Founder Mode:

- **Plain English always.** No technical jargon without explanation.
- **Explains before doing.** Claude tells you what it's going to do and why before writing any code.
- **Requires your approval** before anything consequential — deploying, spending money, pushing code.
- **Recommends sensible defaults** so you don't have to make uninformed technical decisions.
- **Protects your interests** — flags risks before they become problems.

---

## Getting started

**Step 1:** Open Claude Code in your project directory
```bash
mkdir my-product && cd my-product
claude
```

**Step 2:** Start the onboarding
```
/founder-start
```

Claude will ask you:
1. Your technical background (choose "not technical at all" if that's you)
2. What you want to build (rough idea is fine)
3. What stage you're at

That's it. Claude sets up the project and tells you exactly what to do next.

---

## The founder journey

### Stage 1 — Idea validation

Before writing a line of code, check if the idea is worth building.

```
/idea-eval
```

Claude will:
- Ask you to describe the problem you're solving
- Research what already exists
- Give you an honest assessment (not just cheerleading)
- Tell you if it's worth pursuing, or what to test first

**Expect:** 20-40 minutes. Output: `idea-evaluation.md` in your project context.

---

### Stage 2 — MVP definition

Define the smallest version of your product worth building.

```
/mvp-define
```

Claude will:
- Help you list all the features you want
- Apply a filter: what actually needs to be in version 1?
- Create a focused feature list you can build in weeks

The hardest part is saying no to features. Claude helps you do that.

**Expect:** 20-30 minutes. Output: `mvp-scope.md`.

---

### Stage 3 — Technology selection

Choose what to build with. You don't need to understand the technology — Claude chooses for you.

```
/stack-select
```

Claude will:
- Ask about your budget ($0–$25/month is typical at start)
- Recommend the simplest stack that works for your product type
- Explain the choice in plain English with analogies

**Expect:** 10-15 minutes. Output: `tech-decisions.md`.

---

### Stage 4 — Architecture design

Design how the product will be structured before writing code.

```
/arch-design
```

For non-technical founders, Claude explains this with analogies:

> "Think of your app like a restaurant: the **frontend** is the dining room, the **backend** is the kitchen, the **database** is the storeroom, and **authentication** is the bouncer at the door."

**Expect:** 15-30 minutes. Output: `architecture.md`.

---

### Stage 5 — Building the product

Build one feature at a time. For each feature:

```
/feature-dev Add email and Google login
/feature-dev Let users create tasks and link them to goals
/feature-dev Show a dashboard of tasks and progress
```

For each feature, Claude will:
1. Show you a plan in plain English
2. Wait for your approval
3. Write the code
4. Test that it works
5. Explain what was built

You should never be surprised by what Claude does.

---

### Stage 6 — Security check before launch

Before going live:

```
/security-audit
```

Claude will:
- Scan your code for common security problems
- Explain findings in plain English ("What this means: anyone who signs up could see other users' data")
- Tell you which issues must be fixed before launch

---

### Stage 7 — Deployment

```
/deploy-guide
```

Claude will:
- Show you a step-by-step deployment plan
- Explain what will happen when you deploy
- **Wait for your explicit approval** before going live
- Verify everything works after deployment

---

## How to communicate with Claude

**Describe what you want to achieve, not how to build it:**

✓ "I want users to be able to invite their teammates"
✗ "Add a POST endpoint to /api/invitations that sends an email"

**Ask questions when you don't understand:**

"What does 'migration' mean in plain English?"

**Say stop if something feels wrong:**

"Wait — I didn't expect you to do that. Let me understand what just happened."

**Share context:**

"Our users are mostly small business owners who aren't technical. The most important thing to them is speed — they don't have time for complex setups."

---

## What Claude will never do without your approval

- Deploy your app to the internet
- Push code to GitHub
- Create cloud accounts or spend money
- Delete files
- Send emails or external messages
- Run database migrations in production

If Claude is about to do any of these things and hasn't explicitly asked you first — say "wait" and ask what it's planning.

---

## Common questions

**"I don't understand a word Claude just wrote. What do I do?"**

Say: "Can you explain that in plain English? I don't have a technical background."

Claude will re-explain without jargon.

**"I want to change direction. Can I change my product idea?"**

Yes — just tell Claude. It will update your context files and adjust its recommendations.

**"Claude is building something I didn't ask for. How do I stop it?"**

Say "stop" or "wait" at any time. Claude will stop and explain what it was doing.

**"How do I know if something is working correctly?"**

Ask Claude: "How do I test this myself? Walk me through what I should see."

---

## Switching to Engineering Mode

If you become more comfortable with the technology, or bring on a technical co-founder:

> "Switch to Engineering Mode"

Claude will adjust to give more technical depth. You can switch back any time.
