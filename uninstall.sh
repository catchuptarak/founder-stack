#!/usr/bin/env bash
# Claude Founder Kit — Uninstall Script
# Removes globally installed skills and agents
#
# Usage:
#   ./uninstall.sh              # Remove everything
#   ./uninstall.sh --dry-run    # Preview what would be removed
#   ./uninstall.sh --skills-only
#   ./uninstall.sh --agents-only

set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"
DRY_RUN=false
SKILLS_ONLY=false
AGENTS_ONLY=false

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    --skills-only) SKILLS_ONLY=true ;;
    --agents-only) AGENTS_ONLY=true ;;
  esac
done

info()    { echo "  ✓ $*"; }
warn()    { echo "  ⚠ $*" >&2; }
heading() { echo; echo "━━ $*"; }
dryrun()  { echo "  [dry-run] Would remove: $*"; }

echo
echo "Claude Founder Kit — Uninstaller"
echo "================================="
[[ "$DRY_RUN" == "true" ]] && echo "  Mode: DRY RUN"
echo

SKILLS=(
  "founder-start" "idea-eval" "mvp-define" "product-spec"
  "stack-select" "arch-design" "feature-dev" "code-review"
  "bug-investigate" "security-audit" "ai-feature" "deploy-guide"
)

AGENTS=(
  "startup-advisor.md" "product-manager.md" "software-architect.md"
  "staff-engineer.md" "security-engineer.md" "ai-engineer.md"
  "devops-engineer.md" "technical-writer.md"
)

if [[ "$AGENTS_ONLY" == "false" ]]; then
  heading "Removing Skills"
  for skill in "${SKILLS[@]}"; do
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
  for agent in "${AGENTS[@]}"; do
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
  echo "  Remove those manually if needed."
fi
echo
