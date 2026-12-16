# Agent Contract — source-development

## Inputs

- One `Baselined` requirement row from `../requirements/requirements-register.md`
- Its backlog row from `../requirements/backlog.md`
- The Standards and Test Command in this workspace's `ICM.md`
- The stage contracts in `workflows/03-implementation/` and `workflows/04-validation/`
- The operator's approval of the implementation brief (step 3)

## Outputs

- `workflows/03-implementation/input_<REQ-ID>_implementation.md`
- Source code in `src/` and tests in `src/tests/`
- `workflows/04-validation/input_<REQ-ID>_validation.md`
- Updated Status and Trace cells in the register, and the requirement's backlog row
- Updated `state/HANDOFF.md`

---

## Definition of Done — per requirement

A requirement is Done when ALL of the following are true:

- [ ] Implementation brief written with every section its stage contract requires
- [ ] The operator approved the brief before any code was written
- [ ] Code and tests in `src/` follow the Standards in `ICM.md`
- [ ] Every Test Plan line in the brief has a test, and the test command was run
- [ ] Validation brief written from the real test output, with an Overall Result
- [ ] Register Status is `Verified` (on `PASS`) or `Implemented` (on `FAIL`), and Trace
      names the source and test files
- [ ] Backlog row updated (moved to *Closed* on `PASS`)
- [ ] `state/HANDOFF.md` updated

## Escalate When

- The requirement is ambiguous, or the brief would need behaviour the requirement does
  not state
- A test failure cannot be explained or reproduced
- The work needs a third-party dependency, or a change to another requirement
- The request is a new feature with no requirement (route to `requirements/` instead)
