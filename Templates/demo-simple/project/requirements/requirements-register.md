# Requirements Register — {{PROJECT}}
# Baselined: {{DATE}} | Updated: {{DATE}} | Next free ID: {{NEXT_REQ_ID}}

The list of everything this project has committed to build. A requirement must be
`Baselined` before any code is written for it.

---

## Status Key

| Status | Meaning |
|--------|---------|
| Captured | Recorded, not yet approved. Not ready to implement |
| Baselined | Approved by the human operator. Ready to implement |
| Implemented | Code and tests in `src/`; implementation brief written |
| Verified | Validation brief written with result `PASS` |
| Superseded | Replaced by a newer requirement. Do not implement |

A row moves forward one step at a time: Captured → Baselined → Implemented → Verified.

---

## Functional Requirements

| ID | Requirement | Priority | Status | Trace |
|----|-------------|----------|--------|-------|
{{FUNCTIONAL_REQUIREMENTS}}

## Non-Functional Requirements

| ID | Requirement | Priority | Status | Trace |
|----|-------------|----------|--------|-------|
| REQ-NF-01 | {{NF_REQUIREMENT}} | Must Have | Baselined | — |

---

## Column Rules

- **ID** — `REQ-NN` (functional) or `REQ-NF-NN` (non-functional). Never renumbered,
  never reused.
- **Requirement** — one testable sentence: "The tool shall …".
- **Priority** — `Must Have`, `Should Have`, or `Nice to Have`.
- **Trace** — `—` until implemented, then the source and test files, e.g.
  `src/converter.py; src/tests/test_converter.py`. The briefs are found by name:
  `source-development/workflows/03-implementation/input_<ID>_implementation.md` and
  `source-development/workflows/04-validation/input_<ID>_validation.md`.

## Supersessions

| ID | Requirement | Superseded by | Date |
|----|-------------|---------------|------|
