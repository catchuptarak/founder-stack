---
name: security-audit
version: 1.0.0
description: "Perform a security audit of a codebase or specific component. Use for: security review, security audit, find vulnerabilities, check for security issues, is my app secure, secrets check, auth review."
allowed-tools:
  - Read
  - Bash
  - Write
triggers:
  - security-audit
  - security review
  - find vulnerabilities
  - is my app secure
  - check for security issues
  - secrets check
---

## Purpose

Identify security vulnerabilities and risks in a codebase, produce a prioritized findings report and provide actionable remediation steps.

**This skill does not modify code.** It produces a report only. Use `/feature-dev` to implement fixes.

---

## Step 1 — Read context

```bash
cat .claude/context/founder-profile.md 2>/dev/null
cat .claude/context/tech-decisions.md 2>/dev/null
cat .claude/context/architecture.md 2>/dev/null
```

---

## Step 2 — Discover the codebase

```bash
# Entry points
find . -name "main.py" -o -name "app.py" -o -name "index.ts" -o -name "server.ts" 2>/dev/null | grep -v node_modules

# Route definitions
grep -rn "app\.get\|app\.post\|@router\|@app\.route\|router\.get\|router\.post" . --include="*.py" --include="*.ts" --include="*.js" 2>/dev/null | grep -v node_modules | head -30

# Auth middleware
grep -rn "auth\|middleware\|Depends\|Bearer\|jwt\|session" . --include="*.py" --include="*.ts" --include="*.js" 2>/dev/null | grep -v node_modules | grep -vi "test" | head -20
```

---

## Step 3 — Run security checks

### A. Secret detection (critical)

```bash
# Look for hardcoded secrets (never print values)
grep -rn "api_key\s*=\s*['\"][^'\"]\|password\s*=\s*['\"][^'\"]\|secret\s*=\s*['\"][^'\"]\|token\s*=\s*['\"][^'\"]" . \
  --include="*.py" --include="*.ts" --include="*.js" --include="*.env" \
  2>/dev/null | grep -v "node_modules\|\.git\|test\|spec\|\.example\|YOUR_\|CHANGE_ME\|<\|>" | head -20

# Check if .env is tracked in git
git ls-files .env .env.local .env.production 2>/dev/null && echo "WARNING: .env tracked in git"

# Check .gitignore
grep -c "\.env" .gitignore 2>/dev/null || echo ".gitignore missing or .env not excluded"
```

### B. Authentication check

```bash
# Find routes without auth
grep -rn "def \|async def \|router\.\|app\." . --include="*.py" --include="*.ts" 2>/dev/null | \
  grep -v node_modules | grep -i "route\|endpoint\|controller" | head -20

# Find auth bypasses
grep -rn "if debug\|if dev\|skip_auth\|no_auth\|bypass" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -10
```

### C. Input validation

```bash
# Check for direct SQL construction
grep -rn "f\"SELECT\|f'SELECT\|f\"INSERT\|f'INSERT\|\.format.*SELECT\|% SELECT" . \
  --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -10

# Check for path traversal risks
grep -rn "open(\|Path(\|os\.path\." . --include="*.py" 2>/dev/null | \
  grep -v "node_modules\|__pycache__\|test" | head -20

# Check for eval/exec
grep -rn "\beval\b\|\bexec\b" . --include="*.py" --include="*.ts" --include="*.js" 2>/dev/null | \
  grep -v node_modules | grep -v comment | head -10
```

### D. Dependency vulnerabilities

```bash
# Python
pip-audit 2>/dev/null || safety check 2>/dev/null || \
  ([ -f "pyproject.toml" ] && echo "Run: pip-audit or safety check to scan dependencies")

# Node
npm audit --json 2>/dev/null | head -30 || \
  ([ -f "package.json" ] && echo "Run: npm audit to scan dependencies")
```

### E. Configuration security

```bash
# CORS configuration
grep -rn "CORS\|allow_origins\|cors" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -10

# Debug mode
grep -rn "DEBUG\s*=\s*True\|debug\s*=\s*true\|NODE_ENV.*development" . \
  --include="*.py" --include="*.ts" --include="*.env*" 2>/dev/null | grep -v node_modules | head -10

# HTTPS enforcement
grep -rn "http://\|SECURE\|HSTS\|ssl" . --include="*.py" --include="*.ts" 2>/dev/null | grep -v node_modules | head -10
```

---

## Step 4 — Read key files

Read the main application entry point, auth middleware, and any file flagged by the checks above. Look for:

- Unvalidated user input reaching the filesystem or database
- Missing authentication on sensitive endpoints
- Hardcoded credentials
- Insecure default configurations
- Error messages that reveal internal details

---

## Step 5 — Produce findings report

```markdown
## Security Audit Report

### Scope
[What was reviewed]

### Overall Risk Level: [CRITICAL / HIGH / MEDIUM / LOW]

---

### Critical Findings
*Require immediate action — could allow data breach or service compromise*

| # | Finding | Location | Impact | Fix |
|---|---|---|---|---|
| C1 | [Description] | [File:line] | [What could happen] | [How to fix] |

### High Findings
*Should be fixed before launch*

| # | Finding | Location | Impact | Fix |
|---|---|---|---|---|
| H1 | ... | ... | ... | ... |

### Medium Findings
*Should be fixed but are not launch blockers*

| # | Finding | Location | Impact | Fix |
|---|---|---|---|---|
| M1 | ... | ... | ... | ... |

### Low Findings
*Good practice improvements*

| # | Finding | Location | Impact | Fix |
|---|---|---|---|---|
| L1 | ... | ... | ... | ... |

---

### Positive Findings
*Security controls that are working well*

1. [What's already good]

---

### Recommended Fix Order
1. [Most critical fix first]
2. ...

### Estimated Fix Effort
[Total rough estimate]
```

---

## Step 6 — Save report

Write to `.claude/context/security-findings.md` with date.

---

## Founder Mode guidance

Add a plain-English summary section:

```markdown
### What This Means in Plain English

[For non-technical founders — explain the most important findings in terms of:
- What bad thing could happen if not fixed
- How likely it is to actually happen
- How hard it is to fix]
```

---

## Constraints

- **This skill reads only — it does not modify code.** Use `/feature-dev` to implement fixes.
- **Never print credential values, even partial ones.** Only note that a credential was found and its file/line location.
- **Do not claim the app is secure** — only report what was checked and what was found. Static analysis has limits.
- **Mark unverified findings clearly.** If you found a potential issue but could not confirm it, say so.
