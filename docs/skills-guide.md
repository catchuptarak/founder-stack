# Skills Reference Guide

Skills are commands you invoke in Claude Code to perform specific workflows. They adapt to your operating mode (Founder Mode or Engineering Mode) and use project context to give relevant, specific advice.

## How to invoke a skill

Type the skill name preceded by `/` in Claude Code:

```
/founder-start
/idea-eval
/security-audit
```

Or describe your intent in natural language:

```
"I want to validate my business idea"
"Can you review my code for security issues?"
"Help me define what to build first"
```

---

## Skill Reference

### `/founder-start`
**Onboard a new founder and initialize project context.**

Use this skill at the beginning of every new project, or when joining an existing one. It sets your operating mode, creates context files and recommends the next step.

**Works best when:** Starting fresh, or the first time you use Claude Founder Kit on a project.

**Outputs:** `.claude/context/founder-profile.md`, `.claude/context/product-vision.md`

---

### `/idea-eval`
**Evaluate a business idea for viability and market opportunity.**

Helps you think critically about your idea before investing time in it. Covers the problem, target customer, competition, business model and key risks. Honest rather than optimistic.

**Works best when:** You have a rough idea and want to know if it's worth building.

**Requires:** An idea to evaluate. Web search recommended for competitor research.

**Outputs:** `.claude/context/idea-evaluation.md`

---

### `/mvp-define`
**Define the minimum viable product — the smallest thing worth building.**

Takes a validated idea and scopes it to the fewest features that test whether the product works. The hardest skill to use well: it requires saying no to features.

**Works best when:** You've validated the idea and need to decide what to build first.

**Outputs:** `.claude/context/mvp-scope.md`

---

### `/product-spec`
**Write a clear, actionable feature specification.**

Translates a feature idea into user stories, acceptance criteria and functional requirements. Useful before development to avoid building the wrong thing.

**Works best when:** You know what you want to build but need to write it down clearly.

**Outputs:** `.claude/context/specs/[feature-name].md`

---

### `/stack-select`
**Recommend and confirm a technology stack.**

Evaluates your product requirements, budget and technical background and recommends the right technologies. Explains trade-offs and costs.

**Works best when:** You have a defined MVP and need to choose what to build it with.

**Outputs:** `.claude/context/tech-decisions.md`

---

### `/arch-design`
**Design or review system architecture.**

For new projects: designs the blueprint before implementation. For existing projects: assesses the current state and recommends improvements.

**Works best when:** Before writing significant code, or when evaluating an existing codebase.

**Outputs:** `.claude/context/architecture.md`

---

### `/feature-dev`
**Plan and implement a software feature.**

Designs the feature first (shows you the plan), then implements it following established patterns. Includes security checklist and testing.

**Works best when:** You have a spec or feature description and want to implement it.

**Requires:** Existing codebase with established patterns, or a stack decision.

---

### `/code-review`
**Review code changes for quality, correctness and security.**

Reviews recent git changes or specific files. Produces prioritized findings. Does not modify code — produces a report only.

**Works best when:** Before merging changes, or as a regular quality check.

---

### `/bug-investigate`
**Diagnose and fix a bug.**

Systematic diagnosis: understand the symptoms, locate the code path, identify the root cause, implement a targeted fix.

**Works best when:** Something is broken and you need to find out why.

---

### `/security-audit`
**Comprehensive security review.**

Scans for credential exposure, authentication gaps, injection vulnerabilities and misconfiguration. Produces a prioritized findings report.

**Works best when:** Before launching, or any time you want to know the security state of your app.

**Note:** This skill reads only — it does not modify code.

---

### `/ai-feature`
**Design and implement an AI-powered feature.**

Covers LLM integration, RAG pipelines, prompt design, error handling, cost estimation and output validation. Uses latest Claude models.

**Works best when:** You want to add AI capabilities to your product.

---

### `/deploy-guide`
**Plan and guide application deployment.**

Pre-deployment checklist, deployment plan, environment setup, provider-specific instructions, monitoring setup. Always shows plan before acting.

**Works best when:** Ready to put the app on the internet, or setting up CI/CD.

**Note:** Requires explicit approval before any production deployment.

---

## Skill invocation patterns

Skills can be called with additional context:

```
/feature-dev Add a user authentication system using Clerk
/security-audit Focus on the API routes
/bug-investigate The login form returns a 500 error when the email contains a +
/deploy-guide Deploy to Railway
```

---

## Creating your own skills

See [Creating Skills](creating-skills.md) for a guide to building custom skills for your team or project.
