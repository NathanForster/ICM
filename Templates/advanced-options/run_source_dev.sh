#!/bin/bash
# run_source_dev.sh — Source-development ICM pipeline runner
#
# Guides you through the mandatory source-development pipeline sequence for a
# single requirement.  Each step pauses so you can review, edit, or write
# the required artifact before the next stage runs.
#
# Usage:
#   bash run_source_dev.sh <REQ-ID> [--api]
#
# Stages 03 and 04 are reviewed by an independent agent, and this script checks
# the result. --api has the runner send them to an LLM API instead (needs a key).
#
# Example:
#   bash run_source_dev.sh REQ-42
#
# Give the ID exactly as it appears in the requirements register (REQ-01, not
# REQ-1, if the register zero-pads) — briefs are matched on it.
#
# Steps guided by this script:
#   1. Check / create the implementation brief  (03-implementation)
#   2. Stage 03-implementation: independent review of the brief
#   3. Pause — write the code in src/
#   4. Check / create the validation brief      (04-validation)
#   5. Stage 04-validation: independent review of the evidence
#   6. Remind you to update the register and commit
#
# See CLAUDE.md § MANDATORY SOURCE-DEVELOPMENT PIPELINE for the full process.

set -e

REQ_ID="${1:-}"
MODE="${2:-}"

if [ -z "$REQ_ID" ] || { [ -n "$MODE" ] && [ "$MODE" != "--api" ]; }; then
    echo "Usage: bash run_source_dev.sh <REQ-ID> [--api]"
    echo "  e.g. bash run_source_dev.sh REQ-42"
    exit 1
fi

# Normalised forms for file matching (canonical REQ-42, plus legacy variants)
REQ_HYPH=$(echo "$REQ_ID" | tr '[:upper:]' '[:lower:]')   # req-42
REQ_UNDER=$(echo "$REQ_HYPH" | tr '-' '_')                # req_42
REQ_NOSEP=$(echo "$REQ_HYPH" | tr -d '-')                 # req42

WORKSPACE_ROOT="."
RUNNER_SCRIPT="./.icm-runner.py"
IMPL_DIR="source-development/workflows/03-implementation"
VAL_DIR="source-development/workflows/04-validation"

# ---------------------------------------------------------------------------
# Locate the project venv Python (cross-platform)
# ---------------------------------------------------------------------------
VENV_PY="./src/.venv/Scripts/python.exe"          # Windows
if [ ! -f "$VENV_PY" ]; then
    VENV_PY="./src/.venv/bin/python"               # Linux / macOS
fi
if [ ! -f "$VENV_PY" ]; then
    VENV_PY="python3"                              # system fallback
fi
PYTHON="$VENV_PY"

# ---------------------------------------------------------------------------
# Colour codes
# ---------------------------------------------------------------------------
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
NC='\033[0m'

pause() {
    echo ""
    echo -e "${YELLOW}[PAUSED] $1${NC}"
    read -p "  Press [Enter] to continue..."
}

fail() {
    echo -e "${RED}[ERROR] $1${NC}"
    exit 1
}

review_stage() {
    # review_stage <stage> <brief> [extra runner arguments for --api]
    # Default: an independent agent writes the output, then the runner checks it
    # without an API call. With --api the runner has an LLM API write it instead.
    local stage="$1" brief="$2"
    shift 2
    if [ "$MODE" = "--api" ]; then
        "$PYTHON" "$RUNNER_SCRIPT" "source-development/workflows" "$stage" \
            --input "$brief" "$@"
        return
    fi
    echo "  Have an independent agent review the brief. Ask your coding agent:"
    echo ""
    echo "    Use the icm-reviewer agent for stage ${stage}, brief ${brief}."
    echo ""
    echo "  Its instructions are in .claude/agents/icm-reviewer.md. It writes"
    echo "  source-development/workflows/${stage}/output_${stage}.md."
    pause "Wait for the review to finish."
    "$PYTHON" "$RUNNER_SCRIPT" "source-development/workflows" "$stage" \
        --input "$brief" --check
}

echo ""
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${CYAN}  Source-Development Pipeline — ${REQ_ID}${NC}"
echo -e "${CYAN}  Python: ${PYTHON}${NC}"
echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# ── Step 1: Implementation brief ─────────────────────────────────────────────
echo ""
echo -e "${GREEN}[1/5] Checking for implementation brief...${NC}"

find_brief() {
    # find_brief <dir> <kind> — match canonical and legacy artifact name forms,
    # case-insensitively: REQ-42 / req-42 / req_42 / req42. The ID must be
    # followed by "_" (input_REQ-42_implementation.md) so that REQ-4 does not
    # match REQ-42, and REQ-1 does not match REQ-10…REQ-19.
    local matches
    matches=$(find "$1" -maxdepth 1 \
        \( -iname "*${REQ_HYPH}_*$2*" \
        -o -iname "*${REQ_UNDER}_*$2*" \
        -o -iname "*${REQ_NOSEP}_*$2*" \) \
        2>/dev/null | sort)
    if [ "$(echo "$matches" | grep -c .)" -gt 1 ]; then
        echo -e "${YELLOW}  [WARN] More than one $2 brief matches ${REQ_ID}; using the first:${NC}" >&2
        echo "$matches" | sed 's/^/         /' >&2
    fi
    echo "$matches" | head -1
}

IMPL_INPUT=$(find_brief "$IMPL_DIR" "implementation")

if [ -z "$IMPL_INPUT" ]; then
    echo -e "${YELLOW}  No implementation brief found for ${REQ_ID}.${NC}"
    echo ""
    echo "  Create the file:"
    echo "    ${IMPL_DIR}/input_${REQ_ID}_implementation.md"
    echo ""
    echo "  Required content:"
    echo "    - Design summary (what will be built)"
    echo "    - Files to be modified"
    echo "    - Key functions / classes / constants"
    echo "    - Constraints or edge cases"
    pause "Create the brief, then press [Enter]."

    IMPL_INPUT=$(find_brief "$IMPL_DIR" "implementation")
    [ -z "$IMPL_INPUT" ] && fail "Still no implementation brief found. Aborting."
fi

echo -e "  Found: ${IMPL_INPUT}"

# ── Step 2: Stage 03-implementation review ───────────────────────────────────
echo ""
echo -e "${GREEN}[2/5] Stage 03-implementation review${NC}"
review_stage "03-implementation" "$(basename "$IMPL_INPUT")"

pause "Stage 03 complete. Read output_03-implementation.md and resolve any gaps before coding."

# ── Step 3: Write the code ───────────────────────────────────────────────────
echo ""
echo -e "${GREEN}[3/5] Code phase${NC}"
echo ""
echo "  Write (or confirm) the implementation in src/ now."
echo ""
echo "  Checklist:"
echo "    [ ] Code written in src/"
echo "    [ ] Lint passes (ruff check . or equivalent)"
echo "    [ ] Manual smoke test done"
pause "Code is ready. Press [Enter] to proceed to validation."

# ── Step 4: Validation brief ─────────────────────────────────────────────────
echo ""
echo -e "${GREEN}[4/5] Checking for validation brief...${NC}"

VAL_INPUT=$(find_brief "$VAL_DIR" "validation")

if [ -z "$VAL_INPUT" ]; then
    echo -e "${YELLOW}  No validation brief found for ${REQ_ID}.${NC}"
    echo ""
    echo "  Create the file:"
    echo "    ${VAL_DIR}/input_${REQ_ID}_validation.md"
    echo ""
    echo "  Required content:"
    echo "    - Lint result (pass/fail)"
    echo "    - Logic review (key conditions verified)"
    echo "    - Edge cases tested"
    echo "    - Test results (file, count, pass/fail)"
    echo "    - Overall result: PASS or FAIL"
    pause "Create the brief, then press [Enter]."

    VAL_INPUT=$(find_brief "$VAL_DIR" "validation")
    [ -z "$VAL_INPUT" ] && fail "Still no validation brief found. Aborting."
fi

echo -e "  Found: ${VAL_INPUT}"

# ── Step 5: Stage 04-validation review ───────────────────────────────────────
echo ""
echo -e "${GREEN}[5/5] Stage 04-validation review${NC}"
review_stage "04-validation" "$(basename "$VAL_INPUT")" \
    --artifact "${IMPL_DIR}/output_03-implementation.md"

pause "Stage 04 complete. Read output_04-validation.md and resolve any gaps before committing."

# ── Done ─────────────────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  Pipeline complete for ${REQ_ID}${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "  Next steps:"
echo ""
echo "    1. Update the requirements register:"
echo "         Status: Baselined → Implemented"
echo "         Trace: add source file(s)"
echo ""
echo "    2. Commit everything together:"
echo "         git add src/ source-development/workflows/ requirements/"
echo "         git commit -m \"feat(${REQ_ID}): <description>\""
echo ""
echo "    3. Run check_requirements.py to verify register consistency:"
echo "         python check_requirements.py"
echo ""
