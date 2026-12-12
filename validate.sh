#!/usr/bin/env bash
# Claude Founder Kit — Validation Script
# Checks the installation and skill files for correctness
#
# Usage:
#   ./validate.sh               # Validate everything
#   ./validate.sh --installed   # Validate global installation only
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
    --repo)      REPO_ONLY=true ;;
  esac
done

pass()    { echo "  ✓ $*"; }
fail()    { echo "  ✗ $*" >&2; ERRORS=$((ERRORS + 1)); }
warn()    { echo "  ⚠ $*" >&2; WARNINGS=$((WARNINGS + 1)); }
heading() { echo; echo "━━ $*"; }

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
echo "Claude Founder Kit — Validation"
echo "================================="

# ─── Repository checks ────────────────────────────────────────────────────────

if [[ "$INSTALLED_ONLY" == "false" ]]; then
  heading "Repository: Skills (${#ALL_SKILLS[@]} expected)"

  for skill in "${ALL_SKILLS[@]}"; do
    src="${SCRIPT_DIR}/skills/${skill}/SKILL.md"
    if [[ -f "$src" ]]; then
      # Check required YAML frontmatter fields
      if grep -q "^name:" "$src" && grep -q "^version:" "$src" && grep -q "^description:" "$src"; then
        pass "Frontmatter OK: $skill"
      else
        fail "Missing frontmatter (name/version/description): $skill"
      fi

      # Check for triggers
      if grep -q "^triggers:" "$src"; then
        pass "Has triggers: $skill"
      else
        warn "Missing triggers: $skill"
      fi

      # Check for hardcoded company names or proprietary references
      if grep -qi "phablo\|anthropic internal\|<company>" "$src"; then
        fail "Contains proprietary references: $skill"
      fi

      # Check for placeholder credentials
      if grep -qE "sk-[a-zA-Z0-9]{20,}|AIza[a-zA-Z0-9_-]{35}" "$src"; then
        fail "May contain hardcoded API key: $skill"
      fi
    else
      fail "Skill file not found: skills/${skill}/SKILL.md"
    fi
  done

  heading "Repository: Agents (${#ALL_AGENTS[@]} expected)"

  for agent in "${ALL_AGENTS[@]}"; do
    src="${SCRIPT_DIR}/.claude/agents/${agent}"
    if [[ -f "$src" ]]; then
      pass "Agent exists: $(basename "$agent" .md)"

      if grep -qi "phablo\|<company>" "$src"; then
        fail "Agent contains proprietary references: $agent"
      fi
    else
      fail "Agent file not found: .claude/agents/${agent}"
    fi
  done

  heading "Repository: Core files"

  for required_file in "CLAUDE.md" "README.md" "CONTRIBUTING.md" "SECURITY.md" "install.sh" "uninstall.sh" "validate.sh" "init-project.sh" "integrate-project.sh"; do
    if [[ -f "${SCRIPT_DIR}/${required_file}" ]]; then
      pass "Required file exists: $required_file"
    else
      fail "Required file missing: $required_file"
    fi
  done

  heading "Repository: Templates"

  for tmpl_file in \
    "templates/new-project/CLAUDE.md" \
    "templates/new-project/context/founder-profile.md" \
    "templates/new-project/context/product-vision.md" \
    "templates/new-project/context/tech-decisions.md" \
    "templates/new-project/context/current-milestone.md" \
    "templates/new-project/context/known-issues.md"
  do
    if [[ -f "${SCRIPT_DIR}/${tmpl_file}" ]]; then
      pass "Template exists: $tmpl_file"
    else
      warn "Template missing: $tmpl_file"
    fi
  done

  heading "Repository: Capability packs"

  EXPECTED_PACKS=(
    "founder-essentials" "product-management" "software-engineering"
    "backend-engineering" "frontend-engineering" "ai-engineering"
    "security" "devops-deployment" "growth-business" "design-ux"
  )

  for pack in "${EXPECTED_PACKS[@]}"; do
    if [[ -f "${SCRIPT_DIR}/packs/${pack}.sh" ]]; then
      pass "Pack exists: $pack"
    else
      warn "Pack missing: $pack"
    fi
  done

  heading "Repository: Scripts executable"

  for script in "install.sh" "uninstall.sh" "validate.sh" "init-project.sh" "integrate-project.sh"; do
    if [[ -x "${SCRIPT_DIR}/${script}" ]]; then
      pass "Executable: $script"
    else
      warn "Not executable: $script (run: chmod +x $script)"
    fi
  done
fi

# ─── Installation checks ──────────────────────────────────────────────────────

if [[ "$REPO_ONLY" == "false" ]]; then
  heading "Global installation"

  if [[ -d "$CLAUDE_DIR" ]]; then
    pass "~/.claude directory exists"
  else
    warn "~/.claude not found — Claude Code may not be installed"
  fi

  installed_skills=0
  missing_skills=()
  for skill in "${ALL_SKILLS[@]}"; do
    dst="${SKILLS_DIR}/${skill}/SKILL.md"
    if [[ -f "$dst" ]]; then
      installed_skills=$((installed_skills + 1))
    else
      missing_skills+=("$skill")
    fi
  done

  if [[ $installed_skills -eq ${#ALL_SKILLS[@]} ]]; then
    pass "All ${#ALL_SKILLS[@]} skills installed"
  elif [[ $installed_skills -gt 0 ]]; then
    pass "$installed_skills/${#ALL_SKILLS[@]} skills installed"
    for s in "${missing_skills[@]}"; do
      warn "Not installed: $s (run ./install.sh)"
    done
  else
    warn "No skills installed (run ./install.sh)"
  fi

  installed_agents=0
  for agent in "${ALL_AGENTS[@]}"; do
    dst="${AGENTS_DIR}/${agent}"
    if [[ -f "$dst" ]]; then
      installed_agents=$((installed_agents + 1))
    fi
  done

  if [[ $installed_agents -eq ${#ALL_AGENTS[@]} ]]; then
    pass "All ${#ALL_AGENTS[@]} agents installed"
  elif [[ $installed_agents -gt 0 ]]; then
    pass "$installed_agents/${#ALL_AGENTS[@]} agents installed"
  else
    warn "No agents installed (run ./install.sh)"
  fi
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
