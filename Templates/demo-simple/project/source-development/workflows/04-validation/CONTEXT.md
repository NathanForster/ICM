# Stage Contract — 04-validation

## Stage Purpose

Prove that the code meets the requirement, using real test output, and record the
verdict that moves the requirement to `Verified`.

## Input

- The requirement's implementation brief in `../03-implementation/`
- The output of the test command (from `source-development/ICM.md`), run in this session

## Output Schema

Write `input_<REQ-ID>_validation.md` in this folder with exactly these sections:

```
# Validation Brief — <REQ-ID>
# Author: session <YYYY-MM-DD> | Requirement: <REQ-ID> (Implemented)
## Requirement         (the register row's requirement sentence, quoted verbatim)
## Test Command        (the exact command that was run)
## Test Results        (from the real output: tests run, passed, failed)
## Test Plan Coverage  (table: Test Plan line from the brief | test name | pass/fail)
## Edge Cases          (each edge case from the brief -> the test that covers it)
## Overall Result      (PASS | FAIL)
```

## Rules

- Copy numbers from the actual test output. Never estimate or paraphrase them.
- `PASS` only when every test passed **and** every Test Plan line and edge case from the
  implementation brief is covered. Otherwise `FAIL`, with the gap stated.
- A missing section means the brief is incomplete. Do not report `PASS`.
