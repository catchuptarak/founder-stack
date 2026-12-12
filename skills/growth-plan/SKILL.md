---
name: growth-plan
version: 1.0.0
description: "Build a growth strategy and marketing plan for a software product. Use for: growth plan, marketing strategy, acquire users, get customers, growth hacking, distribution, go to market, launch strategy, how do I get users."
allowed-tools:
  - Read
  - Write
  - WebSearch
  - AskUserQuestion
triggers:
  - growth-plan
  - marketing strategy
  - get customers
  - acquire users
  - go to market
  - launch strategy
  - how do I get users
  - distribution strategy
---

## Purpose

Help a founder build a realistic plan to acquire their first users, then grow beyond them. Focus on channels that work at early stage without big budgets. Connect growth tactics to the product's specific positioning.

This skill covers:
- Target customer and positioning
- Acquisition channels (organic, paid, partnerships)
- Launch strategy
- Retention levers
- Metrics to track

---

## Step 1 — Read context

```bash
cat .claude/context/product-vision.md 2>/dev/null
cat .claude/context/mvp-scope.md 2>/dev/null
cat .claude/context/idea-evaluation.md 2>/dev/null
cat .claude/context/founder-profile.md 2>/dev/null
```

---

## Step 2 — Understand current state

Ask (all at once):

1. **Where are you now?**
   - Just launching (0 users)
   - Early users (1–50 users)
   - Traction (50–500 users)
   - Growing (500+ users)

2. **Budget for marketing?**
   - $0 — purely organic for now
   - Under $500/month
   - $500–2,000/month
   - Flexible

3. **How did your first users find you?** (or how do you plan to get the first ones?)

4. **Have you tried any channels? What worked and what didn't?**

---

## Step 3 — Define target customer and positioning

Before recommending channels, clarify:

**Who exactly is the customer?**
- Not "small businesses" — "solo freelance designers who invoice more than 10 clients/month"
- Not "developers" — "backend engineers at Series A startups who write Python"

**What is the core positioning?**
- Complete the sentence: "[Product] is the only [category] that [unique benefit] for [specific customer]"

---

## Step 4 — Recommend growth channels

Apply this framework based on product type and stage:

### Consumer / prosumer products
1. Content (SEO, YouTube, blog) — slow to start, compounds over time
2. Community (Reddit, Discord, Slack groups) — high intent, low cost
3. Product-led growth — free tier, viral loops, referrals
4. Launch platforms — Product Hunt, Hacker News, Twitter/X

### B2B products
1. Outbound (direct email/LinkedIn) — controllable, high effort per customer
2. Partnerships — complementary tool integrations
3. Content (SEO targeting buyer keywords) — builds over 6–12 months
4. Referral programs — existing customers refer others

### Developer tools
1. GitHub presence, documentation quality
2. Hacker News (Show HN), Reddit, dev Twitter
3. Free tier / open source as distribution
4. Developer community presence

---

## Step 5 — Build the growth plan

```markdown
## Growth Plan: [Product Name]

### Target Customer
[Specific, one-sentence description]

### Core Positioning
[Completed positioning sentence]

### Stage: [Current stage]

---

### 30-Day Plan: Get to First 10 Users

**Channel:** [Primary channel for first 10 users — usually direct outreach or community]

**Actions:**
1. [Specific action — e.g., "Post in 3 Slack communities where target customers hang out"]
2. [Specific action]
3. [Specific action]

**Goal:** [Number] users who have actually used the product

---

### 90-Day Plan: Get to 100 Users

**Primary Channel:** [Channel with best signal]
**Secondary Channel:** [Diversification]

**Actions:**
1. [Specific action with timeline]
2. [Specific action]
3. [Specific action]

**Goal:** [Number] active users, [retention metric]

---

### Key Metrics to Track
| Metric | Target | How to Measure |
|---|---|---|
| New users / week | [N] | Analytics |
| Activation rate | > [N]% | Product analytics |
| Retention (Day 7) | > [N]% | Cohort analysis |
| Referral rate | [N]% | Manual tracking initially |

---

### Channels to Avoid Right Now
1. [Channel] — [Why not at this stage]
2. [Channel] — [Why not at this stage]

---

### Budget Allocation
| Channel | Monthly Budget | Expected Return |
|---|---|---|
| [Channel] | $[N] | [Expectation] |

---

### Launch Checklist (if pre-launch)
- [ ] Landing page live and converts
- [ ] Product works for first 10 users
- [ ] Onboarding flow clear (users know what to do)
- [ ] Feedback collection mechanism in place
- [ ] Social proof ready (even a single testimonial)
```

---

## Step 6 — Save plan

Write to `.claude/context/growth-plan.md`.

---

## Founder Mode guidance

Explain channel tradeoffs plainly:
> "Paid ads are like renting customers — you stop paying, they stop coming. Content is like owning customers — it takes longer but keeps working. At your stage, [recommendation] makes sense because [plain reason]."

---

## Constraints

- **Do not recommend expensive paid ads for pre-revenue products.** At early stage, free channels (community, outreach, content) have better economics.
- **Do not recommend doing everything at once.** Focus on one channel until it's working, then diversify.
- **Do not make up conversion rates or cost numbers.** Use ranges and label them estimates.
- **Growth without retention is a leaky bucket.** Always ask about retention before recommending acquisition.
