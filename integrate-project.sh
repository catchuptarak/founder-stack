#!/usr/bin/env bash
# Claude Founder Kit — Existing Project Integration
# Inspects an existing repository and integrates Claude Founder Kit
# Non-destructive: never overwrites existing files
#
# Usage:
#   ./integrate-project.sh [target-dir] [--dry-run] [--force]
#
#   --dry-run   Preview all changes without writing anything
#   --force     Allow overwriting existing context files (dangerous)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-.}"
DRY_RUN=false
FORCE=false

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    --force)   FORCE=true ;;
    --help|-h)
      echo "Usage: $0 [target-dir] [--dry-run] [--force]"
      exit 0
      ;;
  esac
done

CLAUDE_CTX="${TARGET_DIR}/.claude/context"
DATE=$(date +%Y-%m-%d)

info()     { echo "  ✓ $*"; }
warn()     { echo "  ⚠ $*" >&2; }
heading()  { echo; echo "━━ $*"; }
dryrun()   { echo "  [dry-run] $*"; }
conflict() { echo "  ↔ CONFLICT: $*" >&2; }

write_if_missing() {
  local path="$1"
  local content="$2"
  if [[ -f "$path" ]] && [[ "$FORCE" == "false" ]]; then
    conflict "Already exists (use --force to overwrite): $(basename "$path")"
    return
  fi
  if [[ "$DRY_RUN" == "true" ]]; then
    dryrun "Would write: $path"
    return
  fi
  mkdir -p "$(dirname "$path")"
  echo "$content" > "$path"
  info "Created: $path"
}

echo
echo "Claude Founder Kit — Project Integration"
echo "==========================================="
[[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN (nothing will change)"
[[ "$FORCE" == "true" ]] && echo "  Mode: FORCE (will overwrite existing files)"
echo "  Target: $TARGET_DIR"
echo

# ─── Validate target ───────────────────────────────────────────────────────

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "  ✗ Directory not found: $TARGET_DIR"
  exit 1
fi

# ─── Detect existing Claude configuration ─────────────────────────────────

heading "Detecting existing configuration"

EXISTING_CLAUDE_MD=false
EXISTING_CONTEXT=false
EXISTING_AGENTS=false
EXISTING_SKILLS=false

[[ -f "${TARGET_DIR}/CLAUDE.md" ]] && EXISTING_CLAUDE_MD=true && info "Found existing CLAUDE.md"
[[ -d "${TARGET_DIR}/.claude/context" ]] && EXISTING_CONTEXT=true && info "Found existing .claude/context/"
[[ -d "${TARGET_DIR}/.claude/agents" ]] && EXISTING_AGENTS=true && info "Found existing .claude/agents/"
[[ -d "${TARGET_DIR}/.claude/skills" ]] && EXISTING_SKILLS=true && info "Found existing .claude/skills/"

if [[ "$EXISTING_CLAUDE_MD" == "true" ]] || [[ "$EXISTING_CONTEXT" == "true" ]]; then
  echo
  echo "  Existing Claude Founder Kit configuration detected."
  echo "  Existing files will be preserved. Missing files will be created."
fi

# ─── Detect technology stack ───────────────────────────────────────────────

heading "Analyzing project"

DETECTED_STACK=""
DETECTED_FEATURES=()
LANG_PRIMARY=""
FRAMEWORK=""
HAS_AI=false
HAS_DB=false
HAS_AUTH=false
HAS_TESTS=false
HAS_DOCKER=false

cd "$TARGET_DIR"

# Language detection
if [[ -f "package.json" ]]; then
  LANG_PRIMARY="TypeScript/JavaScript"
  if grep -q '"next"' package.json 2>/dev/null; then
    FRAMEWORK="Next.js"
  elif grep -q '"remix"' package.json 2>/dev/null; then
    FRAMEWORK="Remix"
  elif grep -q '"express"' package.json 2>/dev/null; then
    FRAMEWORK="Express"
  elif grep -q '"fastify"' package.json 2>/dev/null; then
    FRAMEWORK="Fastify"
  elif grep -q '"react"' package.json 2>/dev/null; then
    FRAMEWORK="React"
  fi

  # AI detection
  if grep -qE '"@anthropic-ai|"openai|"langchain' package.json 2>/dev/null; then
    HAS_AI=true
    DETECTED_FEATURES+=("AI/LLM integration")
  fi

  # DB detection
  if grep -qE '"prisma|"@supabase|"mongoose|"sequelize|"drizzle' package.json 2>/dev/null; then
    HAS_DB=true
    DETECTED_FEATURES+=("Database ORM")
  fi

  # Auth detection
  if grep -qE '"@clerk|"next-auth|"@auth|"lucia' package.json 2>/dev/null; then
    HAS_AUTH=true
    DETECTED_FEATURES+=("Authentication library")
  fi

  # Test detection
  if grep -qE '"jest|"vitest|"@testing-library' package.json 2>/dev/null; then
    HAS_TESTS=true
    DETECTED_FEATURES+=("Test suite")
  fi
fi

if [[ -f "pyproject.toml" ]] || [[ -f "requirements.txt" ]]; then
  LANG_PRIMARY="Python"
  COMBINED_DEPS=""
  [[ -f "pyproject.toml" ]] && COMBINED_DEPS=$(cat pyproject.toml 2>/dev/null)
  [[ -f "requirements.txt" ]] && COMBINED_DEPS+=$(cat requirements.txt 2>/dev/null)

  if echo "$COMBINED_DEPS" | grep -qi "fastapi"; then
    FRAMEWORK="FastAPI"
  elif echo "$COMBINED_DEPS" | grep -qi "django"; then
    FRAMEWORK="Django"
  elif echo "$COMBINED_DEPS" | grep -qi "flask"; then
    FRAMEWORK="Flask"
  fi

  if echo "$COMBINED_DEPS" | grep -qi "anthropic\|openai\|langchain"; then
    HAS_AI=true
    DETECTED_FEATURES+=("AI/LLM integration")
  fi

  if echo "$COMBINED_DEPS" | grep -qi "sqlalchemy\|alembic\|tortoise"; then
    HAS_DB=true
    DETECTED_FEATURES+=("Database ORM")
  fi

  if find . -name "test_*.py" -o -name "*_test.py" 2>/dev/null | grep -v __pycache__ | grep -q .; then
    HAS_TESTS=true
    DETECTED_FEATURES+=("Test suite")
  fi
fi

[[ -f "Dockerfile" ]] || [[ -f "docker-compose.yml" ]] && HAS_DOCKER=true && DETECTED_FEATURES+=("Docker")

DETECTED_STACK="${LANG_PRIMARY}"
[[ -n "$FRAMEWORK" ]] && DETECTED_STACK="${LANG_PRIMARY} / ${FRAMEWORK}"

info "Language: ${LANG_PRIMARY:-unknown}"
[[ -n "$FRAMEWORK" ]] && info "Framework: $FRAMEWORK"
for feature in "${DETECTED_FEATURES[@]+"${DETECTED_FEATURES[@]}"}"; do
  info "Detected: $feature"
done

# ─── Count LOC and structure ───────────────────────────────────────────────

PY_FILES=$(find . -name "*.py" -not -path "./__pycache__/*" -not -path "./.git/*" 2>/dev/null | wc -l | tr -d ' ')
TS_FILES=$(find . \( -name "*.ts" -o -name "*.tsx" \) -not -path "./node_modules/*" -not -path "./.git/*" 2>/dev/null | wc -l | tr -d ' ')
HAS_GIT=false
[[ -d ".git" ]] && HAS_GIT=true

TOTAL_CODE_FILES=$((PY_FILES + TS_FILES))
info "Source files: $TOTAL_CODE_FILES (${PY_FILES} Python, ${TS_FILES} TypeScript)"
[[ "$HAS_GIT" == "true" ]] && info "Git repository: yes"

# ─── Detect existing conventions ──────────────────────────────────────────

EXISTING_CONVENTIONS=""

# Check commit style
if [[ "$HAS_GIT" == "true" ]]; then
  RECENT_COMMIT=$(git log --oneline -1 2>/dev/null | head -c 60 || echo "")
  if [[ -n "$RECENT_COMMIT" ]]; then
    info "Recent commit style: $RECENT_COMMIT"
  fi
fi

# Check for linting config
[[ -f ".eslintrc*" ]] || [[ -f "eslint.config.*" ]] && EXISTING_CONVENTIONS+="ESLint, "
[[ -f ".prettierrc*" ]] && EXISTING_CONVENTIONS+="Prettier, "
[[ -f "pyproject.toml" ]] && grep -q "ruff\|flake8\|pylint\|black" pyproject.toml 2>/dev/null && EXISTING_CONVENTIONS+="Python linter, "

[[ -n "$EXISTING_CONVENTIONS" ]] && info "Code conventions: ${EXISTING_CONVENTIONS%, }"

# ─── Build proposed changes list ──────────────────────────────────────────

heading "Proposed changes"

CHANGES=()
SKIPPED=()

# CLAUDE.md
if [[ ! -f "CLAUDE.md" ]]; then
  CHANGES+=("Create CLAUDE.md")
else
  SKIPPED+=("CLAUDE.md (already exists)")
fi

# Context files
for ctx_file in "founder-profile.md" "product-vision.md" "tech-decisions.md" "current-milestone.md" "known-issues.md"; do
  if [[ ! -f "${CLAUDE_CTX}/${ctx_file}" ]]; then
    CHANGES+=("Create .claude/context/${ctx_file}")
  else
    SKIPPED+=(".claude/context/${ctx_file} (already exists)")
  fi
done

# .env.example
[[ ! -f ".env.example" ]] && CHANGES+=("Create .env.example template")

# .gitignore entries
[[ ! -f ".gitignore" ]] || ! grep -q "\.env" .gitignore 2>/dev/null && CHANGES+=("Add .env to .gitignore")

echo
echo "  Will create:"
for change in "${CHANGES[@]}"; do
  echo "    + $change"
done

if [[ ${#SKIPPED[@]} -gt 0 ]]; then
  echo
  echo "  Will preserve (already exist):"
  for skip in "${SKIPPED[@]}"; do
    echo "    = $skip"
  done
fi

if [[ ${#CHANGES[@]} -eq 0 ]]; then
  echo
  echo "  Nothing to do — project already fully integrated."
  exit 0
fi

# ─── Create context files ─────────────────────────────────────────────────

heading "Integrating context"

write_if_missing "${CLAUDE_CTX}/founder-profile.md" "# Founder Profile

## Operating Mode
Engineering Mode

## Technical Background
Existing developer — integrated Claude Founder Kit into an existing project.

## Stack
${DETECTED_STACK}

## Preferred Communication Style
Technical depth — architecture trade-offs and code-level detail.

## Approval Required For
- Spending money or creating cloud resources
- Deploying to any environment
- Pushing code to remote repositories
- Deleting or overwriting important files
- Sending external communications

## Last Updated
${DATE}"

write_if_missing "${CLAUDE_CTX}/product-vision.md" "# Product Vision

## The Idea
[Describe what this product does and who it's for]

## Detected Stack
${DETECTED_STACK}$(if [[ "$HAS_AI" == "true" ]]; then echo "
Has AI integration"; fi)$(if [[ "$HAS_DB" == "true" ]]; then echo "
Has database ORM"; fi)$(if [[ "$HAS_AUTH" == "true" ]]; then echo "
Has authentication"; fi)

## Current Stage
[Existing project — fill in current stage]

## Next Step
[What is currently being worked on? Run /arch-design to analyze the architecture.]

## Last Updated
${DATE}"

write_if_missing "${CLAUDE_CTX}/tech-decisions.md" "# Technology Decisions

## Stack
${DETECTED_STACK}

## Detected Features
$(for f in "${DETECTED_FEATURES[@]+"${DETECTED_FEATURES[@]}"}"; do echo "- ${f}"; done)

## Rationale
[Document why the current stack was chosen — to be filled in]

## Constraints
[Any constraints relevant to tech decisions]

## Date Documented
${DATE}

## To Do
Run /arch-design for a full architectural assessment of this existing codebase."

write_if_missing "${CLAUDE_CTX}/current-milestone.md" "# Current Milestone

## Milestone Name
[What is currently being worked on?]

## Goal
[What outcome defines success for this milestone?]

## In Progress
- [ ] [Current task]

## Completed
- [x] Claude Founder Kit integrated (${DATE})

## Last Updated
${DATE}"

write_if_missing "${CLAUDE_CTX}/known-issues.md" "# Known Issues

## Open Bugs
[List known bugs — run /bug-investigate to diagnose them]

## Technical Debt
[List areas needing improvement — run /arch-design for a full assessment]

## Security Notes
[Run /security-audit for a complete security review]

## Last Updated
${DATE}"

# ─── CLAUDE.md ─────────────────────────────────────────────────────────────

PRODUCT_NAME=$(basename "$TARGET_DIR")

write_if_missing "CLAUDE.md" "# ${PRODUCT_NAME}

$(if [[ -n "$FRAMEWORK" ]]; then echo "${LANG_PRIMARY} / ${FRAMEWORK} project."; else echo "${LANG_PRIMARY} project."; fi)
$(if [[ "$HAS_AI" == "true" ]]; then echo "Uses AI/LLM integration."; fi)

**Mode:** Engineering Mode (Claude Founder Kit)

---

## Context Files

Read these before making changes:

| File | Contains |
|---|---|
| \`.claude/context/product-vision.md\` | What we're building and why |
| \`.claude/context/tech-decisions.md\` | Technology stack and decisions |
| \`.claude/context/current-milestone.md\` | What we're working on now |
| \`.claude/context/known-issues.md\` | Open bugs and technical debt |

---

## Quick Reference

**Run the app:**
\`\`\`bash
# Fill in after reviewing the project
\`\`\`

**Run tests:**
\`\`\`bash
$(if [[ "$LANG_PRIMARY" == "Python" ]]; then echo "python -m pytest"; else echo "npm test"; fi)
\`\`\`

---

## Security

**Human approval required before:**
- Deploying to any environment
- Pushing to remote repository
- Creating cloud resources
- Database migrations in production
- Deleting any files

**Never:**
- Hardcode API keys or credentials
- Commit \`.env\` files
- Log sensitive user data
"

# ─── .env.example ──────────────────────────────────────────────────────────

if [[ ! -f ".env.example" ]]; then
  if [[ "$DRY_RUN" == "false" ]]; then
    # Detect actual env vars used in the codebase
    ENV_VARS_USED=""
    if [[ "$LANG_PRIMARY" == "Python" ]]; then
      ENV_VARS_USED=$(grep -rn "os\.getenv\|os\.environ" . --include="*.py" 2>/dev/null | \
        grep -v "__pycache__\|test\|\.git" | \
        grep -oP "(?<=os\.getenv\(['\"])[A-Z_0-9]+" 2>/dev/null | sort -u | head -20 || true)
    else
      ENV_VARS_USED=$(grep -rn "process\.env\." . --include="*.ts" --include="*.js" 2>/dev/null | \
        grep -v "node_modules\|test\|\.git" | \
        grep -oP "(?<=process\.env\.)[A-Z_0-9]+" 2>/dev/null | sort -u | head -20 || true)
    fi

    {
      echo "# Environment Variables for ${PRODUCT_NAME}"
      echo "# Copy to .env and fill in values"
      echo "# NEVER commit .env to git"
      echo ""
      if [[ -n "$ENV_VARS_USED" ]]; then
        echo "# Detected from codebase:"
        while IFS= read -r var; do
          echo "${var}=your-value-here"
        done <<< "$ENV_VARS_USED"
        echo ""
      fi
      echo "# Common additions:"
      echo "# NODE_ENV=development"
      echo "# DATABASE_URL=postgresql://user:password@host:5432/dbname"
      [[ "$HAS_AI" == "true" ]] && echo "# ANTHROPIC_API_KEY=your-key-here"
      echo ""
    } > ".env.example"
    info "Created .env.example"
  else
    dryrun ".env.example"
  fi
fi

# ─── .gitignore ────────────────────────────────────────────────────────────

if [[ "$DRY_RUN" == "false" ]]; then
  for entry in ".env" ".env.local" ".env.production"; do
    if [[ -f ".gitignore" ]]; then
      if ! grep -qxF "$entry" ".gitignore" 2>/dev/null; then
        echo "$entry" >> ".gitignore"
        info "Added to .gitignore: $entry"
      fi
    else
      echo "$entry" >> ".gitignore"
    fi
  done
fi

# ─── Summary ───────────────────────────────────────────────────────────────

heading "Integration complete"

if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Dry run complete. Run without --dry-run to apply changes."
else
  echo "  Claude Founder Kit integrated into: $TARGET_DIR"
  echo
  echo "  Recommended next steps:"
  echo "    1. Open Claude Code: claude"
  echo "    2. Run /arch-design to analyze the existing architecture"
  echo "    3. Run /security-audit to check for security issues"
  echo "    4. Update .claude/context/product-vision.md with your product description"
fi
echo
