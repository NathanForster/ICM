# Stage Contract — 03-implementation

## Stage Purpose

Plan the change **before** any code is written. The implementation brief is what the
human operator reviews and approves at the gate (step 3 of the sequence in
`../../CONTEXT.md`).

## Input

- One `Baselined` requirement row from `requirements/requirements-register.md`
- The Standards in `source-development/ICM.md`

## Output Schema

Write `input_<REQ-ID>_implementation.md` in this folder with exactly these sections:

```
# Implementation Brief — <REQ-ID>
# Author: session <YYYY-MM-DD> | Requirement: <REQ-ID> (Baselined)
## Requirement     (the register row's requirement sentence, quoted verbatim)
## Design Summary  (2-5 bullets: what will be built and why this approach)
## Files           (exact paths to create or modify under src/)
## Key Functions   (names and signatures)
## Edge Cases      (bulleted; every edge case also appears in the Test Plan)
## Test Plan       (one line per test: test name -> what it proves)
```

## Rules

- Plan only what the requirement states. Do not add features.
- If the requirement can be read two ways, escalate. Do not pick one.
- Present the finished brief to the operator and **stop until it is approved**. If the
  operator asks for changes, revise the brief and ask again.
