# CLAUDE CONTEXT PROXY

## IMPORTANT: SYSTEM COMPLIANCE

This project standardizes architectural guardrails, constraints, and instructions
using the **Interpretable Context Methodology (ICM)**.

Do not define standalone guidelines inside this file. You must read, respect, and
strictly adopt the global parameters outlined in the companion configuration file.

## REQUIRED ACTION

Before executing any file modifications, code generations, or workflow routing steps,
you are explicitly ordered to read the following file:

- **`./ICM.md`** — Layer 0: Global Framework Constraints

Treat the rules inside `ICM.md` as hard operational boundaries for your active session.

---

## MANDATORY SOURCE-DEVELOPMENT PIPELINE

When implementing any **Baselined** requirement, you MUST follow this sequence.

> **Do not write code until step 2 is complete.**
> **Do not commit until step 5 (stage 04) is complete.**

1. **Write an implementation brief** in `source-development/workflows/03-implementation/`
   named `input_<REQ-ID>_implementation.md`.
   Include: design summary, files to be modified, key functions/classes, constraints.

2. **Stage 03 review** — start an independent sub-agent, `icm-reviewer`
   (`.claude/agents/icm-reviewer.md`), and give it only the stage and the brief's file name:
   `03-implementation`, `input_<REQ-ID>_implementation.md`.
   It writes `output_03-implementation.md`. Then check that file (no API call):
   ```
   python .icm-runner.py source-development/workflows 03-implementation \
       --input input_<REQ-ID>_implementation.md --check
   ```
   If it reports gaps, fix the brief and have it reviewed again before coding.

3. **Write the code** in `src/`.
   Run lint and a smoke test before proceeding.

4. **Write a validation brief** in `source-development/workflows/04-validation/`
   named `input_<REQ-ID>_validation.md`.
   Include: lint result, logic review, edge cases tested, test results, overall PASS/FAIL.

5. **Stage 04 review** — start `icm-reviewer` again, with `04-validation` and
   `input_<REQ-ID>_validation.md`. It also reads the stage 03 output and writes
   `output_04-validation.md`. Then check that file:
   ```
   python .icm-runner.py source-development/workflows 04-validation \
       --input input_<REQ-ID>_validation.md --check
   ```
   If the evidence is insufficient, close the gaps and have it reviewed again.

6. **Update the requirements register** — change Status from `Baselined` to `Implemented`.
   Update the Trace column with the source file(s).

7. **Commit** source code + ICM artifacts + register update together in a single commit.

**Shortcut:** Use `bash run_source_dev.sh <REQ-ID>` to be guided through steps 1–5
with automatic pauses for human review between each stage.

### Who reviews stages 03 and 04

An independent sub-agent on this session's own model. Do not give it your opinion of the
brief, and do not write a stage output yourself. In a tool without sub-agents, use a
separate new session with `.claude/agents/icm-reviewer.md` as its instructions.

Optional backup, only with a provider key: the same commands without `--check` send the
stage to an LLM API instead (for stage 04 also pass
`--artifact source-development/workflows/03-implementation/output_03-implementation.md`).
`bash run_source_dev.sh <REQ-ID> --api` does this for both stages.

### Backfill policy

If a requirement was implemented without following this sequence, **backfill** the
input briefs retroactively, re-run stages 03 and 04, then update the register.
Do not skip directly to Verified — the register must pass through Implemented first.

### Artifact naming convention

```
input_<REQ-ID>_implementation.md    e.g.  input_REQ-42_implementation.md
input_<REQ-ID>_validation.md        e.g.  input_REQ-42_validation.md

Grouped REQs:  input_REQ-<N>-<M>_implementation.md
```

---

## WORKSPACE COMMANDS

If executing terminal commands or pipeline runs via the CLI, refer to these primary
entry points (all relative to the project root):

- **Data pipeline (ingest → transform → validate → load):** `bash run_data_pipeline.sh`
- **Source-development pipeline (per requirement):**        `bash run_source_dev.sh <REQ-ID>`
- **Check a saved stage 03/04 review:**                     `python .icm-runner.py source-development/workflows <stage> --input <brief> --check`
- **Isolated single stage through an LLM API (optional):**  `python .icm-runner.py <workspace/workflows> <stage> [--input <brief>] [--artifact <path>]`
