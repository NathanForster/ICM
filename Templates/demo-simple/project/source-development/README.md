# source-development

Implementation workspace: the briefs that plan and prove each change. The code itself
lives in the project's `src/`.

| File / folder | Purpose |
|---------------|---------|
| `ICM.md` | Context loading rules, coding standards, test command |
| `CONTEXT.md` | Mission, the mandatory per-requirement sequence, naming, allowed and forbidden actions |
| `AGENT.md` | Inputs, outputs, Definition of Done, escalation |
| `workflows/03-implementation/` | Implementation briefs (`input_<REQ-ID>_implementation.md`) and their stage contract |
| `workflows/04-validation/` | Validation briefs (`input_<REQ-ID>_validation.md`) and their stage contract |

Stage numbers match the full `systems-engineering-ICM` template's lifecycle: stages 01
(capture) and 02 (triage) happen directly in `requirements/requirements-register.md`,
so they have no folders here. Completed briefs stay in their stage folder as the audit
trail.
