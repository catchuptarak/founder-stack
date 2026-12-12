# Engineering Mode Guide

Engineering Mode is for developers and technical founders. This guide covers advanced usage, architecture patterns, and how to get the most from Claude Founder Kit with technical depth.

---

## What Engineering Mode provides

- Full architectural analysis with trade-offs documented
- Code-level recommendations with specific file/line references
- Security analysis with CVE-level detail where relevant
- Performance analysis with profiling guidance
- Advanced configuration and customization options
- Direct technical depth — no analogies or jargon-translation overhead

---

## Getting started

```bash
cd my-project
claude
/founder-start
```

Choose "Engineering Mode" (or "I'm a developer or engineer") in the onboarding questions.

Or set it directly in `.claude/context/founder-profile.md`:
```markdown
## Operating Mode
Engineering Mode
```

---

## Workflow patterns

### Starting a new project

```bash
mkdir my-product && cd my-product
claude

/founder-start                # Set up context and mode
/idea-eval                    # Validate the idea (optional but useful)
/mvp-define                   # Scope the MVP
/stack-select                 # Choose the stack
/arch-design                  # Design the architecture
/database-design              # Design the schema
/api-design                   # Define the API contract
/feature-dev [feature]        # Implement each feature
/test-write                   # Write tests
/security-audit               # Pre-launch security check
/deploy-guide                 # Deployment
```

### Integrating into an existing project

```bash
cd existing-project
./integrate-project.sh .      # From the toolkit directory
claude
/arch-design                  # Understand existing architecture
/security-audit               # Find security issues
/code-review                  # Review recent changes
```

### Daily workflow

```bash
claude
/feature-dev [feature]        # Build a feature
/test-write                   # Write tests for it
/code-review                  # Review the changes
/bug-investigate [bug]        # Debug an issue
```

---

## Skills in Engineering Mode

All skills produce additional technical depth in Engineering Mode:

### `/arch-design`
- Full ADR (Architecture Decision Records)
- Component dependency diagrams
- Scalability analysis with bottleneck identification
- Migration path from current to target state

### `/feature-dev`
- Pre-implementation design document
- File/line specificity in recommendations
- Performance and security considerations per feature
- Integration test coverage

### `/security-audit`
- OWASP Top 10 coverage
- Dependency vulnerability scanning
- Authentication and authorization model analysis
- Configuration security assessment

### `/ai-feature`
- Prompt engineering with token count estimates
- Multi-model fallback architecture
- Output validation patterns
- Cost projections at multiple usage tiers

---

## Extending the toolkit

### Creating custom skills

Skills are Markdown files with YAML frontmatter. Create one for your team's specific workflow:

```markdown
---
name: my-feature-review
version: 1.0.0
description: "Review features against our team's specific standards"
allowed-tools:
  - Read
  - Bash
triggers:
  - my-feature-review
  - team review
---

## Purpose
[What this skill does]

## Step 1
[First step]
```

Place it at:
- `~/.claude/skills/my-feature-review/SKILL.md` (global)
- `.claude/skills/my-feature-review/SKILL.md` (project-specific)

See [Creating Skills](creating-skills.md) for the full guide.

### Custom agents

```markdown
---
name: my-agent
description: "Brief description for automatic matching"
---

# My Agent

## Purpose
[What this agent specializes in]

## Responsibilities
[What it does]
```

Place at `~/.claude/agents/my-agent.md` or `.claude/agents/my-agent.md`.

---

## Project context in Engineering Mode

The context files are more detailed in Engineering Mode. Add technical specifics:

**`.claude/context/tech-decisions.md`** — document ADRs:
```markdown
## ADR-001: PostgreSQL over MongoDB
**Date:** 2024-01-15
**Status:** Accepted
**Context:** Need relational integrity for financial data
**Decision:** PostgreSQL
**Consequences:** Strong consistency, SQL required, no document flexibility
```

**`.claude/context/architecture.md`** — full system diagram, component dependencies, data flows.

**`.claude/context/known-issues.md`** — technical debt with estimated fix effort.

---

## Multi-project management

Engineers often work across multiple products. Each project maintains isolated context.

**Recommended setup:**
```
~/projects/
  product-a/
    .claude/context/    # Product A context
  product-b/
    .claude/context/    # Product B context
~/.claude/
  skills/               # Shared globally
  agents/               # Shared globally
```

---

## CI/CD integration

Add toolkit validation to CI:

```yaml
# .github/workflows/validate.yml
name: Validate Toolkit
on: [push, pull_request]
jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Validate skill files
        run: ./validate.sh --repo
```

---

## Performance tips

- Use skill invocation with specific context: `/security-audit focus on the API routes`
- Pre-populate context files before complex sessions to reduce discovery time
- Use agents directly for domain-specific depth: "Let the security engineer review this"
- Run `/arch-design` after significant changes to keep architecture docs current

---

## Switching to Founder Mode

When working with non-technical stakeholders:

> "Switch to Founder Mode"

Claude will adjust communication style. All skills still work — they just produce less technical output.
