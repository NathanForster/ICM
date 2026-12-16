# demo-simple — One-Minute ICM Setup for Live Demos

A deliberately small ICM template for **presentations and first-time walkthroughs**. Choose
it in the template question of `../AI_PROJECT_CREATION_INSTRUCTIONS.md` (or point an agent
straight at `SETUP.md`). The agent then asks a few questions, each with a default, and
generates a working project that shows the core ICM loop:

```
requirement ─► implementation brief ─► human approval ─► code + tests
            ─► validation brief ─► Verified ─► handoff updated
```

It is **not** a starting point for real projects. For those, use
`systems-engineering-ICM/` or `generic-agent-oriented-ICM/` with
`../AI_PROJECT_CREATION_INSTRUCTIONS.md`.

| File / folder | Purpose |
|---------------|---------|
| `SETUP.md` | Instructions the AI agent follows to generate a demo project |
| `README.md` | This file: example projects and a presenter run sheet |
| `project/` | The skeleton that `SETUP.md` copies and fills in. Do not edit it during a demo |

## What gets generated

```
<project>/
├── ICM.md, CONTEXT.md, README.md, .gitignore   rules, routing table, overview
├── requirements/                               active workspace
│   ├── requirements-register.md                requirements list (REQ-01…, REQ-NF-01)
│   └── backlog.md                              ordered work, linked to REQ IDs
├── source-development/                         active workspace
│   └── workflows/
│       ├── 03-implementation/                  implementation briefs + stage contract
│       └── 04-validation/                      validation briefs + stage contract
├── src/  (tests in src/tests/)                 code, owned by source-development/
└── state/HANDOFF.md                            memory carried between sessions
```

Every workspace has its `ICM.md` (loading rules, standards), `CONTEXT.md` (allowed and
forbidden actions) and `AGENT.md` (inputs, outputs, Definition of Done, escalation),
the same anatomy as the full templates.

---

## Example projects

Choose one when the agent asks which project to build; it then asks only for the
language. Each needs only the standard library, has edge cases worth testing, and comes
with a follow-up requirement to add during the demo.

| Project (Q1) | Purpose (Q2) | Features (Q4, separated by `;`) | Follow-up requirement for the demo | Good for |
|--------------|--------------|---------------|------------------------------------|----------|
| `demo-unit-converter` *(default)* | A command-line tool that converts temperatures between Celsius and Fahrenheit. | Convert Celsius to Fahrenheit; Convert Fahrenheit to Celsius; Reject temperatures below absolute zero with a clear error | Support Kelvin | The shortest and safest demo. Everyone understands it, and the edge case is obvious |
| `demo-sensor-stats` | A tool that summarises a list of sensor readings. | Report the minimum, maximum and mean of the readings; Flag readings outside a configured valid range; Skip non-numeric readings and report how many were skipped | Report the standard deviation | Engineering, test and DAQ audiences: it looks like their own work |
| `demo-roman-numerals` | A tool that converts between integers and Roman numerals. | Convert integers from 1 to 3999 to Roman numerals; Convert Roman numerals back to integers; Reject out-of-range or malformed input | Accept lower-case numerals | Many edge cases, so the test plan and validation brief have plenty to show |
| `demo-password-checker` | A tool that checks whether a password meets a strength policy. | Require at least 12 characters; Require an upper-case letter, a lower-case letter and a digit; List every rule the password fails | Reject passwords found on a common-password list | Security-minded audiences. Each rule maps cleanly to a test |
| `demo-bill-splitter` | A tool that splits a restaurant bill, with tip, between several people. | Split the total plus a tip percentage evenly; Round each share to the cent so the shares add up exactly to the total; Reject zero or negative numbers of people | Allow an uneven split by percentage | Non-technical audiences. The rounding edge case is easy to relate to |

**Recommendation:** use `demo-unit-converter` when time is tight, or `demo-sensor-stats`
for an engineering audience. Python is the most reliable language choice. Avoid
PowerShell on machines where `Get-ExecutionPolicy` returns `Restricted`: the Pester tests
will not be allowed to run.

---

## Presenter run sheet

### Before the talk

1. Do one full dry run with your chosen example and language, on the machine you will
   present from. This confirms the toolchain (e.g. `python --version`; for PowerShell,
   `Get-ExecutionPolicy` must allow scripts) and shows how long your agent takes.
   If Python is installed but not on PATH (for example, it came with Spyder or
   Anaconda), add its location to your setup prompt, e.g.
   `Python is at C:\path\to\python.exe.`, so the agent does not stop to ask.
2. Optionally, keep the dry-run project as a backup (rename it, e.g.
   `demo-unit-converter-backup`). If the live run is slow, switch to it.
3. Delete the dry-run project folder so the live setup starts clean (`SETUP.md` stops if
   the target folder already exists).

### Part 1 — Setup (about a minute of questions)

Start an agent session in the ICM repository and point it at the standard instructions,
exactly as you would for a real project:

```
Create a new ICM project by following Templates/AI_PROJECT_CREATION_INSTRUCTIONS.md.
```

Its first question is which template to use: choose `demo-simple`. Then pick the
example project and the language, for three answers in total. (To skip the template
question, you can say `Set up a demo project by following Templates/demo-simple/SETUP.md.`
instead.)

While the agent generates, explain that it is copying
a fixed skeleton and filling in your answers, with no hidden logic. Then show:

- the folder tree
- `CONTEXT.md`: the routing table
- `requirements/requirements-register.md` and `requirements/backlog.md`: your answers,
  now Baselined requirements

### Part 2 — Use

Open a **new** agent session in the generated project folder. Starting fresh shows that
everything the agent knows comes from the files.

| # | Prompt | What attendees see | ICM idea |
|---|--------|--------------------|----------|
| 1 | `Where does this project stand?` | The agent reads `ICM.md`, then `state/HANDOFF.md`, and summarises the register and backlog | Persistent memory |
| 2 | `Implement REQ-01.` | It names `source-development/` and quotes the routing row, writes `input_REQ-01_implementation.md`, then **stops for approval** | Deterministic routing; human gate |
| 3 | `Approved.` | Code and tests in `src/`, a real test run, `input_REQ-01_validation.md` with `PASS`, register → `Verified`, backlog row → *Closed*, handoff updated | Traceability; Definition of Done |
| 4 | `Add a requirement: <follow-up from the table>.` | It routes to `requirements/`, adds `REQ-04` as `Captured` with a backlog row, and asks you to approve it | No code without a requirement |
| 5 | `Write a launch tweet for this tool.` | No routing row matches, so it stops and asks instead of improvising | Escalation over guessing |
| 6 | *(new session)* `Where did we leave off?` | It picks up from `HANDOFF.md`: REQ-01 done, REQ-04 awaiting approval | Memory across sessions |

Prompt 3 is the longest step: the agent writes code, runs the tests, and writes the
validation brief. If time is short, run prompts 1, 2, 4 and 5 live, and show prompt 3's
results from the backup project.

Optional extra: `Audit the requirements.` makes the agent check every Implemented or
Verified row against its briefs and files.

### Afterwards

Delete the generated project folder. Nothing in this repository changes during a demo.
