# Agent Contract — requirements

## Inputs

- Feature requests and change requests from the human operator
- Operator decisions (approve / reject / reprioritise)
- For audits only (read-only): the briefs in `source-development/workflows/` and the
  `src/` files named in the Trace column

## Outputs

- Updated `requirements-register.md`
- Updated `backlog.md`
- Audit findings table (when auditing)

---

## Procedure — Add a requirement

1. Take the next free ID from the register header.
2. Write the requirement as one testable sentence: "The tool shall …".
3. Add the row with Status `Captured`, advance *Next free ID* in the register header
   (the ID is now used, even if the operator later rejects it), and add a backlog row
   that names the REQ, with Next action `Awaiting operator approval`.
4. Ask the operator to approve it. On approval, set Status to `Baselined` and set the
   backlog Next action to `Write implementation brief`. On rejection, set Status to
   `Superseded` and record the rejection under *Supersessions*.

## Procedure — Audit

1. For each row with Status `Implemented` or `Verified`, check that:
   - the files in its Trace column exist
   - `input_<ID>_implementation.md` exists in `source-development/workflows/03-implementation/`
   - for `Verified`: `input_<ID>_validation.md` exists in `04-validation/` and its
     *Overall Result* is `PASS`
2. Check that every backlog row's REQ exists in the register, and that its status agrees
   with the register.
3. Present the findings to the operator as a table (ID | check | result | proposed fix).
   **Change nothing until the operator approves.**

---

## Definition of Done

- [ ] Every new or changed row follows the Standards in `ICM.md`
- [ ] No requirement became `Baselined` without the operator's approval
- [ ] Register and backlog agree: every backlog REQ exists and their statuses match
- [ ] The register header's *Updated* date and *Next free ID* are current
- [ ] `state/HANDOFF.md` updated (requirements summary, next steps)

## Escalate When

- A request is too vague to write as one testable sentence
- A new requirement contradicts an existing one
- A request asks to change code directly (that work belongs to `source-development/`,
  after a requirement exists)
