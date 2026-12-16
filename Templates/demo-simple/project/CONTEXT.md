# Global Routing Context

This file is the **single source of truth** for which folders exist in this project and
when work is routed to each. Every folder in these tables exists, and every workspace
folder has a row. Always load a workspace's local `CONTEXT.md` before working inside it.

---

## Active workspaces

Work is routed here. Each has its own `ICM.md` (loading rules and standards),
`CONTEXT.md` (mission, allowed and forbidden actions) and `AGENT.md` (inputs, outputs,
Definition of Done, escalation).

| Workspace | Route When |
|-----------|-----------|
| `requirements/` | Adding, changing, baselining, prioritising, or auditing requirements; editing the backlog; "what is left to do?" |
| `source-development/` | Implementing a requirement or fixing a bug: implementation brief, code, tests, validation brief |

**No matching row?** Stop and ask the human operator. This project has no workspace for
documentation, marketing, social media, or deployment, so those requests are escalated
rather than improvised. A new feature request that has no requirement yet goes to
`requirements/` first, never straight to `source-development/`.

## Registry workspaces

These hold project memory. They are **not** routed for execution: an agent reads or
writes them as directed, but never "works inside" them.

| Folder | Purpose | Owned by |
|--------|---------|----------|
| `state/` | Persistent operational memory. Read `state/HANDOFF.md` at the start of every session; update it at the end. Decisions go in its **Decisions** section. | Whoever ends the session |

## Non-workspace folders and files

Not workspaces and not routed. They are listed so that every top-level item has an owner.

| Item | What it is | Owner |
|------|-----------|-------|
| `src/` (and `src/tests/`) | Source code and tests | `source-development/` |
| Root `ICM.md`, `CONTEXT.md`, `README.md`, `.gitignore` | Project-level framework files | Human operator. Edited only when the project's shape changes |

---

## Version Control

`.gitignore` keeps credentials (`.env`, `*.key`, `*.pem`, `secrets.*`), build output,
virtual environments or dependency folders, and IDE/editor files out of the repository.
**Review it before the first commit**: a file committed once stays in the history even
after it is ignored. Implementation and validation briefs are committed on purpose;
they are the audit trail.

---

## Template provenance

Generated from the ICM templates repository, `Templates/demo-simple/`, at commit
`{{ICM_COMMIT}}` on {{DATE}}. This is a demonstration-sized layout. For a real project,
start from `systems-engineering-ICM/` or `generic-agent-oriented-ICM/`.
