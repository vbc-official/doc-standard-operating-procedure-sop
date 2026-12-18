#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="406"
SKILL_SLUG="doc-standard-operating-procedure-sop"
REPO_URL="https://github.com/vbc-official/doc-standard-operating-procedure-sop.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Process Name & Owner" "Official procedure title, owning role/team, review cadence, and effective date."
  printf '  - %s: %s\n' "Trigger & Scope" "What event initiates this SOP, what systems it covers, and what is explicitly out of scope."
  printf '  - %s: %s\n' "Roles & Permissions" "Required access levels, approvals, and RACI/owner mapping."
  printf '  - %s: %s\n' "Step Sequence & Edge Cases" "Exact sequence of actions, commands/UI paths, expected outputs, and failure recovery steps."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History."
  printf '%s\n' "2. [ ] Every step uses imperative mood and names explicit tools/roles."
  printf '%s\n' "3. [ ] Stop conditions and escalation contacts clearly defined."
  printf '%s\n' "4. [ ] Dry-run walkthrough verified by someone other than the primary author."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
