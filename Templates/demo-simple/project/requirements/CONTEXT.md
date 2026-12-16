# requirements CONTEXT

## Workspace Mission

This workspace owns **what** the project builds and **in what order**: the requirements
register and the backlog. It is the single source of truth for what has been committed
to, what has been built, and what has been verified.

## Files

| File | Purpose |
|------|---------|
| `requirements-register.md` | The requirements list: ID, requirement, priority, status, trace |
| `backlog.md` | Outstanding work in tackle order, each row linked to a REQ |

## Allowed

- add requirements as `Captured`, with the next free ID
- set a requirement to `Baselined` **only after the human operator approves it**
- add, reorder, and annotate backlog rows
- supersede a requirement (keep the row; record it under *Supersessions*)
- audit the register against the briefs and `src/` (see `AGENT.md`)

## Shared cells

`source-development/` may edit exactly these cells, and only for the requirement it is
implementing:

- register: **Status** (Baselined → Implemented → Verified) and **Trace**
- backlog: **Status** and **Next action**, and moving the row to *Closed*

Every other edit to these files belongs to this workspace.

## Never

- baseline a requirement without the operator's approval
- renumber, reuse, or delete an ID (supersede instead)
- mark a requirement `Implemented` or `Verified` without the briefs that prove it
- write or modify code (route to `source-development/`)
