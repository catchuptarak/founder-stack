#!/usr/bin/env bash
# Claude Founder Kit — Validation Script
# Checks the installation and skill files for correctness
#
# Usage:
#   ./validate.sh               # Validate everything
#   ./validate.sh --installed   # Validate global installation
#   ./validate.sh --repo        # Validate repository files only

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
AGENTS_DIR="${CLAUDE_DIR}/agents"
ERRORS=0
WARNINGS=0
INSTALLED_ONLY=false
REPO_ONLY=false

for arg in "$@"; do
  case "$arg" in
    --installed) INSTALLED_ONLY=true ;;
    --repo) REPO_ONLY=true ;;
  esac
done

pass()  { echo "  ✓ $*"; }
fail()  { echo "  ✗ $*" >&2; ((ERRORS++)); }
warn()  { echo "  ⚠ $*" >&2; ((WARNINGS++)); }
heading() { echo; echo "━━ $*"; }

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

echo
echo "Claude Founder Kit — Validation"
echo "================================="

# ─── Repository checks ───────────────────────────────────────────────────────

if [[ "$INSTALLED_ONLY" == "false" ]]; then
  heading "Repository files"

  for skill in "${SKILLS[@]}"; do
    src="${SCRIPT_DIR}/skills/${skill}/SKILL.md"
    if [[ -f "$src" ]]; then
      # Check required YAML frontmatter fields
      if grep -q "^name:" "$src" && grep -q "^version:" "$src" && grep -q "^description:" "$src"; then
        pass "Skill has required frontmatter: $skill"
      else
        fail "Skill missing required frontmatter (name/version/description): $skill"
      fi

      # Check for triggers
      if grep -q "^triggers:" "$src"; then
        pass "Skill has triggers: $skill"
      else
        warn "Skill missing triggers: $skill"
      fi

      # Check for hardcoded company names
      if grep -qi "phablo\|anthropic internal\|<company>" "$src"; then
        fail "Skill contains proprietary references: $skill"
      fi

      # Check for placeholder credentials
      if grep -qE "sk-[a-zA-Z0-9]{20,}|AIza[a-zA-Z0-9_-]{35}" "$src"; then
        fail "Skill may contain hardcoded API key: $skill"
      fi
    else
      fail "Skill file not found: $skill/SKILL.md"
    fi
  done

  for agent in "${AGENTS[@]}"; do
    src="${SCRIPT_DIR}/.claude/agents/${agent}"
    if [[ -f "$src" ]]; then
      pass "Agent exists: $(basename "$agent" .md)"

      # Check for proprietary references
      if grep -qi "phablo\|<company>" "$src"; then
        fail "Agent contains proprietary references: $agent"
      fi
    else
      fail "Agent file not found: $agent"
    fi
  done

  # Check core files
  for required_file in "CLAUDE.md" "README.md" "CONTRIBUTING.md" "SECURITY.md" "install.sh" "uninstall.sh"; do
    if [[ -f "${SCRIPT_DIR}/${required_file}" ]]; then
      pass "Required file exists: $required_file"
    else
      fail "Required file missing: $required_file"
    fi
  done

  # Check template files
  for tmpl_file in "templates/new-project/CLAUDE.md" "templates/new-project/context/founder-profile.md"; do
    if [[ -f "${SCRIPT_DIR}/${tmpl_file}" ]]; then
      pass "Template exists: $tmpl_file"
    else
      warn "Template missing: $tmpl_file"
    fi
  done

  # Check scripts are executable
  for script in "install.sh" "uninstall.sh" "validate.sh"; do
    if [[ -x "${SCRIPT_DIR}/${script}" ]]; then
      pass "Script is executable: $script"
    else
      warn "Script not executable: $script (run: chmod +x $script)"
    fi
  done
fi

# ─── Installation checks ─────────────────────────────────────────────────────

if [[ "$REPO_ONLY" == "false" ]]; then
  heading "Global installation"

  if [[ -d "$CLAUDE_DIR" ]]; then
    pass "~/.claude directory exists"
  else
    warn "~/.claude not found — Claude Code may not be installed"
  fi

  installed_count=0
  for skill in "${SKILLS[@]}"; do
    dst="${SKILLS_DIR}/${skill}/SKILL.md"
    if [[ -f "$dst" ]]; then
      ((installed_count++))
    else
      warn "Skill not installed: $skill (run ./install.sh)"
    fi
  done
  [[ $installed_count -gt 0 ]] && pass "$installed_count/${#SKILLS[@]} skills installed"

  agent_count=0
  for agent in "${AGENTS[@]}"; do
    dst="${AGENTS_DIR}/${agent}"
    if [[ -f "$dst" ]]; then
      ((agent_count++))
    fi
  done
  [[ $agent_count -gt 0 ]] && pass "$agent_count/${#AGENTS[@]} agents installed"
fi

# ─── Summary ─────────────────────────────────────────────────────────────────

heading "Summary"
echo "  Errors:   $ERRORS"
echo "  Warnings: $WARNINGS"
echo

if [[ $ERRORS -gt 0 ]]; then
  echo "  ✗ Validation FAILED — fix errors above"
  exit 1
elif [[ $WARNINGS -gt 0 ]]; then
  echo "  ⚠ Validation passed with warnings"
  exit 0
else
  echo "  ✓ All checks passed"
  exit 0
fi
