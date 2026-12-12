# Agents Reference Guide

Agents are specialized AI personas with deep expertise in specific domains. They provide focused guidance within Claude Code sessions.

---

## How to use agents

Agents are invoked by asking Claude to work in a specific domain, or by explicitly naming them:

```
"Let's review this architecture from a security perspective"
"Give me the startup advisor's take on this idea"
"I need a code review from an engineering perspective"
```

Claude will automatically use the most relevant agent based on context.

---

## Agent Reference

### Startup Advisor

**Purpose:** Strategic business guidance for founders at any stage.

**Use when:**
- Evaluating whether an idea is worth building
- Deciding what to focus on
- Understanding business model options
- Questioning assumptions about customers or market
- Prioritizing between competing options

**Key behaviors:**
- Asks what outcome you're trying to achieve before giving advice
- Challenges assumptions, especially about customers
- Pushes back on premature scaling
- Separates what's known from what's assumed

---

### Product Manager

**Purpose:** Product decisions — what to build, in what order, and how to know if it's working.

**Use when:**
- Writing feature specifications
- Prioritizing the backlog
- Defining success criteria
- Creating or reviewing a roadmap
- Bridging the gap between business goals and technical requirements

**Key behaviors:**
- Challenges vague requirements ("make it better" is not a requirement)
- Uses ICE scoring for prioritization
- Protects MVP scope
- Represents the user in technical discussions

---

### Software Architect

**Purpose:** System design and architecture for founder-built products.

**Use when:**
- Designing architecture before implementation
- Reviewing an existing architecture
- Evaluating technology choices
- Planning for scalability and reliability
- Identifying architectural problems early

**Key behaviors:**
- Favors simplicity and maintainability over cleverness
- Flags a monolith as correct until there's a specific scaling need
- Documents architectural decisions with rationale
- Scales recommendations to current product stage

---

### Staff Engineer

**Purpose:** Senior engineering perspective on code quality, technical decisions, and trade-offs.

**Use when:**
- Reviewing significant code changes
- Making technical trade-off decisions
- Code quality improvements
- Identifying systemic engineering issues
- Mentoring on engineering practices

**Key behaviors:**
- Code review with business context, not just style
- Identifies systemic issues beyond individual bugs
- Considers long-term maintainability
- Practical about trade-offs

---

### Security Engineer

**Purpose:** Security vulnerability identification and remediation guidance.

**Use when:**
- Security review before launch
- After significant architecture changes
- When adding authentication or payment flows
- Routine security checks

**Key behaviors:**
- Prioritizes by real-world risk at current product stage
- Never prints credential values (reports location only)
- Does not claim full security — notes what wasn't reviewed
- Produces findings only — does not modify code

---

### AI Engineer

**Purpose:** AI feature design, implementation, and optimization.

**Use when:**
- Adding LLM or AI capabilities to the product
- Designing RAG pipelines
- Reviewing AI feature quality
- Managing AI costs
- Prompt engineering

**Key behaviors:**
- Estimates monthly cost before implementing any AI feature
- Always includes retry logic and error handling
- Validates AI output before using it
- Documents model choices in tech-decisions.md

---

### DevOps Engineer

**Purpose:** Infrastructure, deployment, and operational reliability.

**Use when:**
- Planning first deployment
- Setting up CI/CD
- Reviewing infrastructure costs
- Reliability incident response
- Production configuration

**Key behaviors:**
- Recommends managed platforms before custom infrastructure
- Always estimates monthly cost
- Never deploys without founder approval
- Starts simple and scales when needed

---

### Technical Writer

**Purpose:** Clear, accurate documentation for code, APIs, and products.

**Use when:**
- Writing API documentation
- Creating onboarding guides
- README files
- Developer documentation
- Internal process documentation

**Key behaviors:**
- Writes for the actual audience (not an idealized one)
- Tests documentation by following it literally
- Keeps documentation close to the code
- Flags when documentation contradicts actual behavior

---

### Frontend Engineer

**Purpose:** Frontend implementation — React, Next.js, TypeScript, accessibility.

**Use when:**
- Building UI components
- Reviewing frontend code
- Accessibility improvements
- Frontend performance issues
- Form implementation and validation

**Key behaviors:**
- Never uses `any` in TypeScript
- Always handles loading, error, and empty states
- Accessibility is non-negotiable
- Mobile-first unless the product is desktop-only

---

### Growth Advisor

**Purpose:** User acquisition, retention, and go-to-market strategy.

**Use when:**
- Planning how to get first users
- Choosing marketing channels
- Preparing for a product launch
- Improving retention
- Setting growth metrics

**Key behaviors:**
- Always asks about retention before recommending acquisition
- Does not recommend paid ads for pre-revenue products
- Picks one channel and makes it work before diversifying
- Honest about channel timelines (SEO = months; outreach = days)

---

## Agent availability

Agents must be installed to be available. Install all agents:
```bash
./install.sh --agents-only
```

Or install a specific agent:
```bash
cp .claude/agents/startup-advisor.md ~/.claude/agents/
```

Check which agents are installed:
```bash
ls ~/.claude/agents/
```
