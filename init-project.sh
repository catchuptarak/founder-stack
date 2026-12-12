#!/usr/bin/env bash
# Claude Founder Kit — New Project Initialization
# Creates project structure, context files, and CLAUDE.md for a new project
#
# Usage:
#   ./init-project.sh /path/to/project [--dry-run] [--mode=founder|engineering]
#   ./init-project.sh . --dry-run

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${1:-$(pwd)}"
DRY_RUN=false
MODE=""

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    --mode=founder) MODE="Founder Mode" ;;
    --mode=engineering) MODE="Engineering Mode" ;;
    --help|-h)
      echo "Usage: $0 [target-dir] [--dry-run] [--mode=founder|engineering]"
      echo "  target-dir: Directory to initialize (default: current directory)"
      echo "  --dry-run:  Preview what would be created"
      echo "  --mode:     Pre-select operating mode (skips prompt)"
      exit 0
      ;;
  esac
done

CLAUDE_CTX="${TARGET_DIR}/.claude/context"
DATE=$(date +%Y-%m-%d)

info()    { echo "  ✓ $*"; }
warn()    { echo "  ⚠ $*" >&2; }
heading() { echo; echo "━━ $*"; }
dryrun()  { echo "  [dry-run] Would create: $*"; }

write_file() {
  local path="$1"
  local content="$2"
  if [[ "$DRY_RUN" == "true" ]]; then
    dryrun "$path"
    return
  fi
  if [[ -f "$path" ]]; then
    warn "Already exists (skipping): $path"
    return
  fi
  mkdir -p "$(dirname "$path")"
  echo "$content" > "$path"
  info "Created: $path"
}

echo
echo "Claude Founder Kit — Project Initializer"
echo "==========================================="
[[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN"
echo "  Target: $TARGET_DIR"
echo

# ─── Detect existing project ───────────────────────────────────────────────

EXISTING_PROJECT=false
DETECTED_STACK=""

if [[ -f "${TARGET_DIR}/package.json" ]]; then
  EXISTING_PROJECT=true
  if grep -q '"next"' "${TARGET_DIR}/package.json" 2>/dev/null; then
    DETECTED_STACK="Next.js"
  elif grep -q '"react"' "${TARGET_DIR}/package.json" 2>/dev/null; then
    DETECTED_STACK="React"
  elif grep -q '"express"' "${TARGET_DIR}/package.json" 2>/dev/null; then
    DETECTED_STACK="Express/Node"
  else
    DETECTED_STACK="Node.js"
  fi
fi

if [[ -f "${TARGET_DIR}/pyproject.toml" ]] || [[ -f "${TARGET_DIR}/requirements.txt" ]]; then
  EXISTING_PROJECT=true
  if grep -q "fastapi\|FastAPI" "${TARGET_DIR}/pyproject.toml" "${TARGET_DIR}/requirements.txt" 2>/dev/null; then
    DETECTED_STACK="Python/FastAPI"
  elif grep -q "django\|Django" "${TARGET_DIR}/pyproject.toml" "${TARGET_DIR}/requirements.txt" 2>/dev/null; then
    DETECTED_STACK="Python/Django"
  else
    DETECTED_STACK="Python"
  fi
fi

if [[ "$EXISTING_PROJECT" == "true" ]]; then
  echo "  Detected existing project: ${DETECTED_STACK}"
  echo "  Integrating Claude Founder Kit context (existing files will not be overwritten)"
  echo
fi

# ─── Determine operating mode ──────────────────────────────────────────────

if [[ -z "$MODE" ]]; then
  if [[ "$DRY_RUN" == "false" ]]; then
    echo "  Operating mode:"
    echo "  1) Founder Mode  — plain English, guided decisions, no code experience needed"
    echo "  2) Engineering Mode — technical depth, architecture trade-offs"
    echo
    read -rp "  Choose [1/2, default 1]: " mode_choice
    case "${mode_choice:-1}" in
      2) MODE="Engineering Mode" ;;
      *) MODE="Founder Mode" ;;
    esac
  else
    MODE="Founder Mode"
  fi
fi

echo "  Mode: $MODE"

# ─── Check for existing Claude config ─────────────────────────────────────

if [[ -f "${TARGET_DIR}/.claude/context/founder-profile.md" ]]; then
  echo
  echo "  ⚠  Found existing .claude/context/founder-profile.md"
  echo "     Existing context files will not be overwritten."
  echo "     Delete them manually to reinitialize."
fi

# ─── Create .claude/context/ files ────────────────────────────────────────

heading "Creating project context"

write_file "${CLAUDE_CTX}/founder-profile.md" "# Founder Profile

## Operating Mode
${MODE}

## Technical Background
To be filled in during /founder-start onboarding.

## Preferred Communication Style
$(if [[ "$MODE" == "Founder Mode" ]]; then echo "Plain English — explain everything before doing it"; else echo "Technical depth — architecture trade-offs and code-level detail"; fi)

## Approval Required For
- Spending money or creating cloud resources
- Deploying to any environment
- Pushing code to remote repositories
- Deleting or overwriting important files
- Sending external communications

## Last Updated
${DATE}"

write_file "${CLAUDE_CTX}/product-vision.md" "# Product Vision

## The Idea
[Describe what you are building — 2-3 sentences]

## Problem Being Solved
[What painful problem does this address?]

## Target User
[Who specifically is this for? Be specific — not 'small businesses', but 'freelance designers who invoice 5+ clients per month']

## Current Stage
[Just starting / Validating idea / Building MVP / Live and growing]

## Why Now
[Why is this the right time to build this?]

## Next Step
[What should happen next — to be filled by /founder-start]

## Last Updated
${DATE}"

write_file "${CLAUDE_CTX}/tech-decisions.md" "# Technology Decisions

## Stack
[To be filled in by /stack-select]

## Rationale
[Why this stack was chosen]

## Constraints
[Any constraints that influenced the decision — budget, existing skills, etc.]

## AI / LLM Providers
[If using AI: which providers, which models, why]

## Date Decided
[Date]

## Revisit Triggers
[Conditions under which to reconsider — e.g., 'If we need mobile apps' or 'If monthly costs exceed \$500']"

write_file "${CLAUDE_CTX}/current-milestone.md" "# Current Milestone

## Milestone Name
[What is this phase called? e.g., 'MVP Launch', 'Public Beta', 'First 100 Customers']

## Goal
[What outcome defines success for this milestone?]

## Target Date
[When should this be done?]

## In Progress
- [ ] [Task 1]
- [ ] [Task 2]

## Completed
- [x] Project initialized

## Blockers
[What is preventing progress?]

## Next Milestone
[What comes after this?]

## Last Updated
${DATE}"

write_file "${CLAUDE_CTX}/known-issues.md" "# Known Issues

## Open Bugs
[List bugs found but not yet fixed]

## Technical Debt
[List areas of the codebase that need improvement]

## Deferred Decisions
[Architecture or product decisions postponed — with reason and when to revisit]

## Last Updated
${DATE}"

# ─── Create CLAUDE.md ──────────────────────────────────────────────────────

heading "Creating CLAUDE.md"

PRODUCT_NAME=$(basename "$TARGET_DIR")
TEMPLATE="${SCRIPT_DIR}/templates/new-project/CLAUDE.md"

if [[ -f "${TARGET_DIR}/CLAUDE.md" ]]; then
  warn "CLAUDE.md already exists — skipping (not overwriting)"
elif [[ "$DRY_RUN" == "true" ]]; then
  dryrun "${TARGET_DIR}/CLAUDE.md"
elif [[ -f "$TEMPLATE" ]]; then
  cp "$TEMPLATE" "${TARGET_DIR}/CLAUDE.md"
  # Replace placeholder with actual product name
  if command -v sed &>/dev/null; then
    sed -i.bak "s/\[Product Name\]/${PRODUCT_NAME}/g" "${TARGET_DIR}/CLAUDE.md" 2>/dev/null && \
    rm -f "${TARGET_DIR}/CLAUDE.md.bak"
  fi
  info "Created CLAUDE.md from template"
else
  warn "Template not found: $TEMPLATE — creating minimal CLAUDE.md"
  cat > "${TARGET_DIR}/CLAUDE.md" << EOF
# ${PRODUCT_NAME}

This project uses Claude Founder Kit. Mode: ${MODE}

## Context Files

Read these before making changes:

| File | Contains |
|---|---|
| \`.claude/context/product-vision.md\` | What we're building and why |
| \`.claude/context/tech-decisions.md\` | Technology choices |
| \`.claude/context/architecture.md\` | System design |
| \`.claude/context/current-milestone.md\` | What we're working on |
| \`.claude/context/known-issues.md\` | Open bugs and limitations |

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
EOF
  info "Created minimal CLAUDE.md"
fi

# ─── Create .gitignore additions ───────────────────────────────────────────

heading "Checking .gitignore"

GITIGNORE="${TARGET_DIR}/.gitignore"

REQUIRED_IGNORES=(
  ".env"
  ".env.local"
  ".env.production"
  ".env.*.local"
)

if [[ "$DRY_RUN" == "false" ]]; then
  for entry in "${REQUIRED_IGNORES[@]}"; do
    if [[ -f "$GITIGNORE" ]]; then
      if ! grep -qxF "$entry" "$GITIGNORE" 2>/dev/null; then
        echo "$entry" >> "$GITIGNORE"
        info "Added to .gitignore: $entry"
      fi
    else
      echo "$entry" >> "$GITIGNORE"
    fi
  done
  [[ -f "$GITIGNORE" ]] && info ".gitignore updated"
else
  dryrun "Would ensure .gitignore contains: ${REQUIRED_IGNORES[*]}"
fi

# ─── Create .env.example ──────────────────────────────────────────────────

heading "Environment template"

if [[ ! -f "${TARGET_DIR}/.env.example" ]]; then
  write_file "${TARGET_DIR}/.env.example" "# Environment Variables
# Copy to .env and fill in values
# NEVER commit .env to git

# App
NODE_ENV=development
PORT=3000

# Database (example — replace with your actual variables)
# DATABASE_URL=postgresql://user:password@host:5432/dbname

# Authentication (example)
# NEXTAUTH_SECRET=generate-with-openssl-rand-base64-32
# NEXTAUTH_URL=http://localhost:3000

# AI APIs (if using AI features)
# ANTHROPIC_API_KEY=your-key-here
# OPENAI_API_KEY=your-key-here

# External services (add as needed)
"
fi

# ─── Existing project: stack-specific additions ───────────────────────────

if [[ "$EXISTING_PROJECT" == "true" && "$DRY_RUN" == "false" ]]; then
  heading "Stack-specific integration (${DETECTED_STACK})"

  # Detect and document current stack
  if [[ -n "$DETECTED_STACK" ]]; then
    # Update tech-decisions.md with detected stack if still empty
    TECH_FILE="${CLAUDE_CTX}/tech-decisions.md"
    if grep -q "\[To be filled" "$TECH_FILE" 2>/dev/null; then
      sed -i.bak "s/\[To be filled in by \/stack-select\]/${DETECTED_STACK} (auto-detected)/g" "$TECH_FILE" && rm -f "${TECH_FILE}.bak"
      info "Updated tech-decisions.md with detected stack: $DETECTED_STACK"
    fi
  fi
fi

# ─── Summary ──────────────────────────────────────────────────────────────

heading "Done"

if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Dry run complete. Run without --dry-run to apply changes."
else
  echo "  Project initialized at: $TARGET_DIR"
  echo
  echo "  Next steps:"
  echo "    1. Open Claude Code in this directory: claude"
  echo "    2. Run /founder-start to complete setup"
  echo "    3. Fill in .claude/context/product-vision.md with your idea"
  echo
  echo "  Tip: Run /idea-eval to validate your idea before writing code."
fi
echo
