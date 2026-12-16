# source-development ICM

## Purpose

Defines the interpretable structure of the `source-development` workspace.

## Context Loading Rules

Load:
- local `CONTEXT.md` and `AGENT.md`
- the stage contract for the step in progress:
  `workflows/03-implementation/CONTEXT.md` or `workflows/04-validation/CONTEXT.md`
- the one requirement row being implemented, from `../requirements/requirements-register.md`
- the `src/` files named in the implementation brief

Avoid:
- briefs for other requirements (unless the brief names them as related)
- unrelated `src/` files
- editing requirement wording, priorities, or backlog order (route to `requirements/`)

## Standards

{{STANDARDS}}

## Test Command

Run from the project root:

```
{{TEST_COMMAND}}
```

## Operational Scope

Operate only within this workspace and `src/`, plus the shared register and backlog
cells listed in `../requirements/CONTEXT.md`.
