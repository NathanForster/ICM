# Advanced Options

An optional overlay merged with a base template (`generic-agent-oriented-ICM/` or
`systems-engineering-ICM/`) when the user requests the advanced version of an ICM
project instance.

## What it adds

| Item | Purpose |
|------|---------|
| `ICM.md` | Stricter global constraints — output formatting, code standards, hallucination guardrails |
| `CONTEXT.md` | Project blueprint template with a stage-gated pipeline topology and human intervention gates |
| `CLAUDE.md` | Context proxy for Claude Code — enforces the mandatory implementation → validation sequence per requirement |
| `.claude/agents/icm-reviewer.md` | Instructions for the independent sub-agent that reviews stages 03 and 04. It runs on the session's own model and needs no API key. In a tool without sub-agents, give the file to a separate new session |
| `.icm-runner.py` | `--check` validates a review that is already saved, without an API call. Without it, runs a single isolated stage through an LLM API: the data pipeline uses this, and for stages 03/04 it is an optional backup. Assembles the LLM context by walking up from the stage folder to the **topmost** ancestor holding `ICM.md` (the project root — bounded by the repo's `.git`), loading root `ICM.md`/`CONTEXT.md` (Layers 0/1), any intermediate workspace `ICM.md`/`CONTEXT.md` (Layer 1a), and the stage `CONTEXT.md` (Layer 2). `--input <brief>` restricts Layer 4 to one brief; `--artifact <path>` adds e.g. the previous stage's output. Exits with code 1, leaving any earlier output file unchanged, if the stage has no contract or the reply is empty, refused, cut off, or missing a section the contract's `## Output Schema` lists |
| `run_data_pipeline.sh` | Full data pipeline (ingest → transform → validate → load) with review pauses between stages |
| `run_source_dev.sh` | Per-requirement source-development pipeline (implementation brief → review → code → validation brief → review); asks for the sub-agent review and checks it, or uses the API with `--api` |
| `check_requirements.py` | Consistency check — flags register rows missing ICM artifacts and orphan artifacts |

## How it merges with a base template

The overlay is additive; the base template stays authoritative for structure.

| Overlay file | Merge rule |
|--------------|-----------|
| `ICM.md` | Append to the base root `ICM.md` as *Part B — Pipeline execution constraints*; replace the illustrative stack line with the project's real stack |
| `CONTEXT.md` | Merge §1–4 (objective, topology, stage matrix, gate policy) into the base root `CONTEXT.md` as a *Pipeline blueprint* part with real stage names; **discard** §5–6 — the base file already has routing and version-control sections and its rows are the real ones |
| `CLAUDE.md` | Copy to the instance root; delete the `run_data_pipeline.sh` line if that script is not shipped; keep the `icm-reviewer` steps and the runner `--check` commands |
| `.claude/agents/icm-reviewer.md` | Copy to the same path in the instance; adjust the register path and the *Limits* to the project |
| Scripts | Copy to the instance root; edit `run_data_pipeline.sh`'s per-stage blocks to the project's real stage folders — or **delete it** if the project has no multi-stage data pipeline (the source-development pair is driven by `run_source_dev.sh`); edit `run_source_dev.sh`'s workspace/dir variables if they differ; adjust `check_requirements.py` default paths if the register/brief folders differ from the sys-eng layout |
| Stage folders | Live under the owning workspace (`<workspace>/workflows/0N-<stage>/CONTEXT.md`), never loose at the root |

Full instructions: `Templates/AI_PROJECT_CREATION_INSTRUCTIONS.md`, Step 1.

## When to choose the advanced version

Choose advanced when the project needs:
- enforced human review gates between workflow stages
- per-requirement implementation/validation artifacts with an auditable trail

For lighter projects, the base templates alone are simpler to operate.

## Formal deliverables

Deliverable definitions — DoD Data Item Description digests, manual templates, UAT
artifacts — live in the companion **SE-Deliverables** repository
(`.ai/SE-Deliverables/`, https://github.com/NathanForster/SE-Deliverables). It is
optional and independent of the advanced overlay: any ICM project (base or advanced)
with formal deliverable requirements can reference it. Project instances generate their
deliverables in their own `docs/` folder; the library is never copied into a project.

## Data transmission notice

Stage reviews by the sub-agent stay within the agent tool you already use for the
project; the same data rules apply to it. `.icm-runner.py --check` sends nothing.

Without `--check`, the pipeline runner (`.icm-runner.py`) sends stage content — ICM.md, CONTEXT.md,
stage contracts, reference files, and input briefs — to the configured cloud LLM
provider (Anthropic or OpenAI) for processing. Do not place credentials, export-
controlled data, or information barred from third-party processing in stage
folders. For such projects, do not run the runner without `--check`, or use an approved
provider endpoint.
