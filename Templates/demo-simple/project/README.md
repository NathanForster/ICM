# {{PROJECT}}

{{PURPOSE}}

This project is organised with the **Interpretable Context Methodology (ICM)**. The
folders and markdown files tell an AI agent where work belongs, what it may do there,
and when a task is finished. It was generated from the ICM `demo-simple` template.

## Where to start

| Read | For |
|------|-----|
| `state/HANDOFF.md` | Where the project stands and what to do next. Read it first. |
| `CONTEXT.md` | Routing: which workspace owns which kind of work |
| `ICM.md` | Project-wide rules, approvals, and when to escalate |
| `requirements/requirements-register.md` | What the project has committed to build, and the status of each requirement |
| `requirements/backlog.md` | What to work on next, in order |

## How work flows

```
backlog row ─► requirement (Baselined) ─► implementation brief ─► operator approves
     ─► code + tests in src/ ─► Implemented ─► validation brief (PASS) ─► Verified
     ─► HANDOFF.md updated
```

## Layout

```
{{PROJECT}}/
├── ICM.md, CONTEXT.md, README.md, .gitignore
├── requirements/                  requirements list and backlog
│   ├── requirements-register.md
│   └── backlog.md
├── source-development/            briefs: the audit trail for every change
│   └── workflows/
│       ├── 03-implementation/     input_<REQ-ID>_implementation.md
│       └── 04-validation/         input_<REQ-ID>_validation.md
├── src/                           code; tests in src/tests/
└── state/
    └── HANDOFF.md                 memory carried between sessions
```

## Try it

Give an AI agent opened in this folder any of these prompts:

- `Where does this project stand?`
- `Implement REQ-01.` (routes to `source-development/` and pauses for your approval after the brief)
- `Add a requirement: <new feature>.` (routes to `requirements/`)
- `Write a launch tweet for this tool.` (no workspace owns this, so the agent should stop and ask)

## First commit

The repository is not initialised yet. Before the first commit:

```bash
git init
# review .gitignore: it is generated, but confirm it covers this project's
# credentials, build output, and virtual environments
git status                      # confirm nothing sensitive is about to be staged
git add .
git commit -m "Initial ICM project instance"
```
