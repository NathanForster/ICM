# {{PROJECT}} — Session Handoff
# Last updated: {{DATE}} | Last REQ: none | Last commit: none — repository not yet initialised

> **Purpose:** carry context across AI session boundaries. Read this first in every
> session. Update it at the end of every session. Keep it committed with the code.

---

## 1. What This Project Is

{{PURPOSE}} Built in {{STACK}} with no third-party dependencies (REQ-NF-01). It is an
ICM demonstration project generated from the `demo-simple` template.

## 2. Key Paths

| What | Path |
|------|------|
| Project root | `{{PROJECT_PATH}}` |
| Requirements register | `requirements/requirements-register.md` |
| Backlog | `requirements/backlog.md` |
| Implementation briefs | `source-development/workflows/03-implementation/` |
| Validation briefs | `source-development/workflows/04-validation/` |
| Source / tests | `src/` / `src/tests/` |
| This handoff file | `state/HANDOFF.md` |

## 3. Commands

Run from the project root:

```
{{TEST_COMMAND}}
```

## 4. Requirements State

- **Next free ID:** {{NEXT_REQ_ID}}
- {{REQ_SUMMARY}}

Per-requirement sequence (detail in `source-development/CONTEXT.md`): implementation
brief → operator approves → code and tests → `Implemented` → validation brief → `PASS` →
`Verified`.

## 5. Current State

### Recent work

| Commit | Description |
|--------|-------------|
| none — repository not yet initialised | Project generated from the ICM `demo-simple` template ({{DATE}}) |

### In-progress work

None.

### Next steps

- Implement the top row of `requirements/backlog.md`.
- Initialise version control (see the root `README.md`, *First commit*).

---

## 6. Decisions

Newest first.

| Date | Decision | Why | Revisit when |
|------|----------|-----|--------------|
| {{DATE}} | Generated from the ICM `demo-simple` template; stack {{STACK}} | Live demonstration of ICM | The project outgrows two workspaces: regenerate from `systems-engineering-ICM/` |

---

## 7. Updating This Document

At the end of every session, update:

- the header line (*Last updated*, *Last REQ*, *Last commit*)
- §4 *Requirements State*
- §5 *Current State*
- §6 *Decisions*, if anything was decided
