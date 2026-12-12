#!/usr/bin/env bash
# Claude Founder Kit — Uninstall Script
# Removes globally installed skills and agents
#
# Usage:
#   ./uninstall.sh              # Remove everything
#   ./uninstall.sh --dry-run    # Preview what would be removed
#   ./uninstall.sh --skills-only
#   ./uninstall.sh --agents-only
#   ./uninstall.sh --pack=<name>  # Remove a specific pack only

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"
PACKS_DIR="${SCRIPT_DIR}/packs"
DRY_RUN=false
SKILLS_ONLY=false
AGENTS_ONLY=false
PACK_NAME=""

for arg in "$@"; do
  case "$arg" in
    --dry-run)       DRY_RUN=true ;;
    --skills-only)   SKILLS_ONLY=true ;;
    --agents-only)   AGENTS_ONLY=true ;;
    --pack=*)        PACK_NAME="${arg#--pack=}" ;;
    --help|-h)
      echo "Usage: $0 [options]"
      echo "  --dry-run      Preview without changing anything"
      echo "  --skills-only  Remove skills only"
      echo "  --agents-only  Remove agents only"
      echo "  --pack=<name>  Remove a specific capability pack only"
      exit 0
      ;;
  esac
done

info()    { echo "  ✓ $*"; }
warn()    { echo "  ⚠ $*" >&2; }
heading() { echo; echo "━━ $*"; }
dryrun()  { echo "  [dry-run] Would remove: $*"; }

ALL_SKILLS=(
  "founder-start" "idea-eval" "mvp-define" "product-spec" "product-roadmap"
  "stack-select" "arch-design" "database-design" "api-design"
  "feature-dev" "code-review" "bug-investigate" "test-write" "refactor"
  "security-audit" "ai-feature" "deploy-guide"
  "growth-plan" "ux-review" "performance-audit"
)

ALL_AGENTS=(
  "startup-advisor.md" "product-manager.md" "software-architect.md"
  "staff-engineer.md" "security-engineer.md" "ai-engineer.md"
  "devops-engineer.md" "technical-writer.md"
  "frontend-engineer.md" "growth-advisor.md"
)

echo
echo "Claude Founder Kit — Uninstaller"
echo "================================="
[[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN"
echo

# ─── Pack-specific uninstall ──────────────────────────────────────────────────

if [[ -n "$PACK_NAME" ]]; then
  PACK_FILE="${PACKS_DIR}/${PACK_NAME}.sh"
  if [[ ! -f "$PACK_FILE" ]]; then
    echo "  ✗ Pack not found: $PACK_NAME"
    exit 1
  fi

  PACK_SKILLS=()
  PACK_AGENTS=()
  # shellcheck disable=SC1090
  source "$PACK_FILE"

  heading "Removing Pack: ${PACK_NAME}"

  for skill in "${PACK_SKILLS[@]}"; do
    target="${SKILLS_DIR}/${skill}"
    if [[ -d "$target" ]]; then
      if [[ "$DRY_RUN" == "true" ]]; then
        dryrun "$target"
      else
        rm -rf "$target"
        info "Removed skill: $skill"
      fi
    fi
  done

  for agent in "${PACK_AGENTS[@]}"; do
    target="${AGENTS_DIR}/${agent}"
    if [[ -f "$target" ]]; then
      if [[ "$DRY_RUN" == "true" ]]; then
        dryrun "$target"
      else
        rm -f "$target"
        info "Removed agent: $(basename "$agent" .md)"
      fi
    fi
  done

  echo
  [[ "$DRY_RUN" == "true" ]] && echo "  Dry run complete." || echo "  Pack '${PACK_NAME}' removed."
  echo
  exit 0
fi

# ─── Full uninstall ────────────────────────────────────────────────────────────

if [[ "$AGENTS_ONLY" == "false" ]]; then
  heading "Removing Skills"
  for skill in "${ALL_SKILLS[@]}"; do
    target="${SKILLS_DIR}/${skill}"
    if [[ -d "$target" ]]; then
      if [[ "$DRY_RUN" == "true" ]]; then
        dryrun "$target"
      else
        rm -rf "$target"
        info "Removed skill: $skill"
      fi
    fi
  done
fi

if [[ "$SKILLS_ONLY" == "false" ]]; then
  heading "Removing Agents"
  for agent in "${ALL_AGENTS[@]}"; do
    target="${AGENTS_DIR}/${agent}"
    if [[ -f "$target" ]]; then
      if [[ "$DRY_RUN" == "true" ]]; then
        dryrun "$target"
      else
        rm -f "$target"
        info "Removed agent: $(basename "$agent" .md)"
      fi
    fi
  done
fi

echo
if [[ "$DRY_RUN" == "true" ]]; then
  echo "  Dry run complete. Run without --dry-run to apply."
else
  echo "  Uninstall complete."
  echo "  Note: Project-level .claude/ directories are not removed."
  echo "  Remove those manually if needed: rm -rf /path/to/project/.claude"
fi
echo
