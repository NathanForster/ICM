# {{PROJECT}} — ICM

## Purpose

{{PURPOSE}}

This project uses the Interpretable Context Methodology (ICM). The folders and markdown
files make up the workflow. An agent finds out what to do by reading them; it does not
guess.

## Instructions for AI Agents

Do these steps in order at the start of every session:

1. Read this file.
2. Read `state/HANDOFF.md` to see where the last session left off.
3. Read `CONTEXT.md` and choose the **one** workspace whose row matches the request.
   Before starting, state the workspace and quote the row that matched. If no row
   matches, stop and ask. Do not guess.
4. Load that workspace's `ICM.md`, `CONTEXT.md` and `AGENT.md`. Load another
   workspace's files only when that `AGENT.md` lists them as an input.
5. Work only inside that workspace. Before reporting the task done, check every item
   in its `AGENT.md` Definition of Done.
6. Update `state/HANDOFF.md` before the session ends.

## Project-wide Constraints

- **Traceability:** no code without a requirement. Every change in `src/` traces to a
  `Baselined` row in `requirements/requirements-register.md`, through an implementation
  brief and a validation brief.
- **Stack:** {{STACK}}. No third-party dependencies (REQ-NF-01) without the human
  operator's approval, recorded in `state/HANDOFF.md` §6 *Decisions*.
- Never fabricate test results, program output, quotes, or citations.
- Never commit credentials. `.gitignore` lists what stays out of version control.

## Approvals and Escalation

- The **human operator** (the person running the session) baselines requirements,
  approves each implementation brief before coding starts, and approves every commit.
- **Escalate** (stop and ask the operator) when:
  - the request matches no workspace in `CONTEXT.md`
  - a task would edit files that its workspace's `CONTEXT.md` does not allow
  - a requirement is unclear, or two requirements contradict each other
  - a Definition of Done item cannot be met

## Workspace Philosophy

- Local authority: the nearest `CONTEXT.md` is authoritative
- Explicit ownership: every file has exactly one owning workspace
- Deterministic routing: the same request always goes to the same workspace
- Persistent memory: `state/HANDOFF.md` carries context between sessions
