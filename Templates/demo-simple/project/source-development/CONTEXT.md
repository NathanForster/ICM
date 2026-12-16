# source-development CONTEXT

## Workspace Mission

This workspace owns **how** requirements are built: the implementation and validation
briefs, and the code and tests in `src/`. Every change it makes traces to one
`Baselined` requirement.

## Mandatory Sequence — per requirement

| Step | Action | Artifact |
|------|--------|----------|
| 1 | Confirm the requirement is `Baselined`. If it is not, stop and route to `requirements/` | register row |
| 2 | Write the implementation brief, following `workflows/03-implementation/CONTEXT.md` | `workflows/03-implementation/input_<REQ-ID>_implementation.md` |
| 3 | **Gate:** show the brief to the human operator and **wait for approval** | — |
| 4 | Write the code and tests in `src/`, following the Standards in `ICM.md` | `src/…`, `src/tests/…` |
| 5 | Run the test command from `ICM.md` and keep its real output | test output |
| 6 | Register: Status → `Implemented`, Trace → source and test files. Backlog row: Status → 🟡 | register, backlog |
| 7 | Write the validation brief, following `workflows/04-validation/CONTEXT.md` | `workflows/04-validation/input_<REQ-ID>_validation.md` |
| 8 | If `PASS`: register Status → `Verified`; move the backlog row to *Closed*. If `FAIL`: leave it `Implemented` and set the backlog Next action to the failure | register, backlog |
| 9 | Update `state/HANDOFF.md` | handoff |

> No code before step 3 is approved. No `Verified` without a `PASS` validation brief.

**Bug fixes** follow the same sequence under the requirement the bug violates. Append a
`## Revision <date>` section to that requirement's existing briefs rather than creating
new files.

## Artifact Naming

```
input_<REQ-ID>_implementation.md    e.g.  input_REQ-01_implementation.md
input_<REQ-ID>_validation.md        e.g.  input_REQ-01_validation.md
```

Use the ID exactly as the register writes it (`REQ-01`, not `REQ-1`).

## Allowed

- create and modify files in `workflows/` and `src/`
- run the test command
- edit the shared register and backlog cells listed in `../requirements/CONTEXT.md`
- update `state/HANDOFF.md`

## Never

- write code for a requirement that is not `Baselined`
- skip the step 3 approval gate
- fabricate or paraphrase test results
- add third-party dependencies (REQ-NF-01) without the operator's approval
- edit requirement wording, priorities, or backlog order
- commit without the operator's approval
