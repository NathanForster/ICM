# requirements ICM

## Purpose

Defines the interpretable structure of the `requirements` workspace.

## Context Loading Rules

Load:
- local `CONTEXT.md` and `AGENT.md`
- `requirements-register.md`
- `backlog.md`

Load only when auditing (read-only):
- `../source-development/workflows/03-implementation/` and `04-validation/` (the briefs)
- the `src/` files named in the register's Trace column

Avoid:
- writing or changing code (route to `source-development/`)
- anything outside this project

## Standards

- One requirement per row, written as a single testable sentence: "The tool shall …".
- IDs are two-digit and zero-padded: `REQ-01`, `REQ-NF-01`.
- Dates are ISO format: `YYYY-MM-DD`.

## Operational Scope

Operate only within this workspace, except for the read-only audit inputs above.
