# Project Status

Living status file for the ICM templates repository. Update when repo-level work
completes or new follow-up items emerge.

**Remote:** https://github.com/NathanForster/ICM.git
**Branch:** master
**Last updated:** 2026-08-16 (commit `56eddab` and this update)

---

## What this repository is

A templates library for the Interpretable Context Methodology (ICM) — orchestrating
AI agent workflows using folders, markdown files, and structure instead of code-heavy
frameworks. Generated project instances live in their own repositories, sibling to
this one under `.ai/`. See [README.md](README.md).

---

## Current state

- **Two base templates:** `generic-agent-oriented-ICM/` and `systems-engineering-ICM/`,
  plus the `advanced-options/` overlay (stage-gated pipeline runner, CLAUDE.md context
  proxy, stricter global constraints).
- **Demo template:** `Templates/demo-simple/` (2026-12) is a one-minute setup for
  presentations, with its own `SETUP.md` (at most four questions), five example projects,
  and a presenter run sheet in its README. It is the third option in the creation
  instructions' template question, which hands off to `SETUP.md` when chosen.
- **Companion repository:** the DoD DIDs library (18 pairs) was separated into
  [SE-Deliverables](https://github.com/NathanForster/SE-Deliverables) (`.ai/SE-Deliverables/`)
  in 2026-07 so ICM stays a pure orchestration methodology. ICM references it from both
  base templates' `## Deliverable library` sections but does not depend on it.
  SE-Deliverables now holds 19 DID pairs, 15 templates (manuals, UAT, trackers,
  summaries, runbook, docs-output, reference/), and the vendored docset PDF engine.
- **Project-creation flow:** `Templates/AI_PROJECT_CREATION_INSTRUCTIONS.md` — interview
  is one-question-at-a-time with options; deliverables are generated into the instance's
  `docs/` folder from SE-Deliverables definitions (never copied in); advanced overlay has
  explicit merge rules. Validated by nine fresh-agent dry runs (2026-08): all three
  paths (sys-eng, generic, advanced+PDF-set) converged on their third pass — every prior
  finding resolved, remaining items polish-level and applied. The advanced pass 3 caught
  broken shell continuations that pass 2's fix had introduced; the script is now proven
  end-to-end with a stub runner.
- **Runner:** `.icm-runner.py` assembles context by ancestor walk to the *topmost*
  `ICM.md` in a contiguous run, bounded by `.git` (root Layer 0/1 → workspace Layer 1a →
  stage Layer 2) and takes `--input`/`--artifact` for per-requirement runs; a named
  `--input` is always Layer 4. `run_source_dev.sh` matches briefs on the exact REQ ID
  (`_` after the ID). A pre-2026-08 instance that copied the runner should re-copy it
  (and `run_source_dev.sh`, `check_requirements.py`, `CLAUDE.md`) — the old version
  silently dropped Layers 0/1 in nested layouts. Since 2026-12 the runner also refuses a
  stage without a contract and rejects unusable replies (cut off, refused, empty, or
  missing a section from the contract's `## Output Schema`), keeping the earlier output;
  instances copied before then should re-copy it.
- **Stage reviewer:** since 2026-12-15 stages 03 and 04 are reviewed by an independent
  sub-agent (`advanced-options/.claude/agents/icm-reviewer.md`) on the session's own model,
  and `.icm-runner.py --check` accepts the saved output without an API call. The API run is
  an optional backup for those two stages and remains the mechanism for data pipelines.
  Staulks, FITCH, compressible-pipe-flow, Send_It and SQL-Tables use this setup.
- **`.gitignore` before the first commit:** the instructions, both templates' Version
  Control sections, the Templates and top-level READMEs, and the deck (Getting Started
  step 5; Organizational Memory code block) all give the same sequence — `git init` →
  review the generated `.gitignore` against the stack → `git status` → first commit —
  and the generated root README carries it as a "First commit" block.
- **Deck:** `Interpretable_Context_Methodology_(ICM).pptx` + PDF regenerated 2026-08-16;
  slides 6 and 12 no longer attribute the DID library to the advanced overlay (it is
  SE-Deliverables'), and slide 6's sys-eng column now matches the template (`requirements/`
  is an active workspace; `configuration-management/` listed among support directories).
  Regenerated
  (LibreOffice headless; edited via zipfile — the pptx skill's `soffice.py` wrapper is
  Unix-only and `markitdown`/`pdftoppm` are absent on this machine; use PyMuPDF to
  render pages for visual QA).

---

## Open items

- Methodology pilot in progress; templates not yet validated at organizational scale.
- Dry-run passes are done for all three paths. A future pass is warranted only after a
  substantive change to the instructions, a template, or the overlay scripts.
- `Examples/temp-logger/` was generated before the 2026-08 instruction changes; it is
  still valid but does not exercise the generic template, the overlay merge, or the
  `reference/` folder. A second worked example (generic template, or advanced with the
  PDF set) would close that gap.
