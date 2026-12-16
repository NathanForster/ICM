# AI Instructions — demo-simple Quick Setup

## Objective

Create a small, working ICM project in about a minute, for a live demonstration. The
project has a requirements list, a backlog, implementation and validation brief stages,
source and tests, and a session handoff.

**These instructions replace `../AI_PROJECT_CREATION_INSTRUCTIONS.md` for this template.**
You may arrive here directly, or from that file's template question. If you arrived from
it, the template is already chosen, so do not ask about it again.
Do not run the full interview. Do not offer the advanced overlay or the SE-Deliverables
library. Work quickly: no extra questions, and no commentary while generating.

Read `README.md` in this folder (§ *Example projects*) before asking anything.

---

## Step 1 — Ask (at most four questions)

Tell the operator, in one line, that setup takes four quick questions and that every
question has a default.

**Q1 — Project.** Offer the example projects from `README.md` § *Example projects* as
options (by name, default `demo-unit-converter`), plus "my own project".

- **An example was chosen:** show its purpose and features in one short message and ask
  **Q3** only (language). Its purpose and features are the answers to Q2 and Q4.
- **"My own project":** ask for a kebab-case name, then Q2, Q3, and Q4.

| # | Question | Default |
|---|----------|---------|
| Q2 | In one sentence, what does it do? | The chosen example's purpose |
| Q3 | Which language? Python / JavaScript (Node.js) / PowerShell / other | Python |
| Q4 | List two or three features, separated by semicolons | The chosen example's features |

Use a structured choice tool when one is available. Accept a default without comment.
The operator's answer to Q4 is their approval of the features, so they start as
`Baselined` requirements.

---

## Step 2 — Generate

1. **Target folder:** `<parent folder of the ICM repository>/<PROJECT>/`. With the
   recommended layout that is `.ai/<PROJECT>/`. Use another location only if the
   operator names one. If the target exists and is not empty, stop and ask.
2. **Copy** `Templates/demo-simple/project/` to the target. The target must not exist
   yet; the copy creates it, including `.gitignore`:
   - PowerShell: `Copy-Item -Recurse Templates\demo-simple\project "<target>"`
   - bash: `cp -R Templates/demo-simple/project "<target>"`
3. **Replace every placeholder** in the copied files, using the two tables below.
4. **Check the toolchain** for the chosen language (table below). If it is missing,
   finish the setup anyway and say so in the hand-over.
5. **Verify:** search the target for `{{`. There must be no hits.
6. Do **not** run `git init` or commit.

### Placeholders

| Placeholder | Value |
|-------------|-------|
| `{{PROJECT}}` | The project name (Q1) |
| `{{PURPOSE}}` | The Q2 sentence, ending with a full stop |
| `{{DATE}}` | Today, `YYYY-MM-DD` |
| `{{ICM_COMMIT}}` | `git -C <ICM repository> rev-parse --short HEAD` |
| `{{PROJECT_PATH}}` | The target folder's absolute path |
| `{{FUNCTIONAL_REQUIREMENTS}}` | One register row per Q4 feature, in order (format below) |
| `{{BACKLOG_ROWS}}` | One backlog row per feature, same order (format below) |
| `{{NEXT_REQ_ID}}` | The ID after the last feature, e.g. `REQ-04` after three |
| `{{REQ_SUMMARY}}` | e.g. `REQ-01 to REQ-03 and REQ-NF-01 Baselined; none implemented yet.` |
| `{{STACK}}`, `{{NF_REQUIREMENT}}`, `{{STANDARDS}}`, `{{TEST_COMMAND}}`, `{{STACK_GITIGNORE}}` | From the language table |

Row formats (one line per feature, numbered from 1):

```
register:  | REQ-01 | The tool shall <the feature as one testable sentence>. | Must Have | Baselined | — |
backlog:   | 1 | <the feature in a few words> | REQ-01 | ❌ | Write implementation brief |
```

### Language table

**Python**

- `{{STACK}}`: `Python 3`
- `{{NF_REQUIREMENT}}`: `The tool shall use only the Python 3 standard library.`
- `{{TEST_COMMAND}}`: `python -m unittest discover -s src/tests -v`
- `{{STACK_GITIGNORE}}`: `.venv/`, `__pycache__/` and `*.pyc`, one per line
- Toolchain check: `python --version`, then `py --version`. Use whichever works in the
  test command. If neither works, Python may still be installed off PATH (for example,
  bundled with Spyder or Anaconda). Ask the operator for the path to `python.exe` and
  put the full, quoted path in the test command (in PowerShell, prefix it with `&`).
- `{{STANDARDS}}`:
  ```
  - Python 3 standard library only (REQ-NF-01).
  - PEP 8 style: `snake_case` for functions, variables, and modules.
  - Source in `src/<module>.py`; tests in `src/tests/test_<module>.py`, using `unittest`.
  - Tests import code as `from src.<module> import <name>` (the test command runs from the project root).
  ```

**JavaScript (Node.js)**

- `{{STACK}}`: `JavaScript (Node.js)`
- `{{NF_REQUIREMENT}}`: `The tool shall use only built-in Node.js modules.`
- `{{TEST_COMMAND}}`: `node --test`
- `{{STACK_GITIGNORE}}`: `node_modules/`
- Toolchain check: `node --version` (18 or later)
- `{{STANDARDS}}`:
  ```
  - Built-in Node.js modules only (REQ-NF-01); CommonJS (`require` / `module.exports`).
  - `camelCase` for functions and variables; `kebab-case` file names.
  - Source in `src/<module>.js`; tests in `src/tests/<module>.test.js`, using `node:test` and `node:assert/strict`.
  ```

**PowerShell**

- `{{STACK}}`: `PowerShell`
- `{{NF_REQUIREMENT}}`: `The tool shall use only built-in PowerShell cmdlets; Pester is allowed for tests.`
- `{{TEST_COMMAND}}`: `Invoke-Pester -Path src/tests`
- `{{STACK_GITIGNORE}}`: `# none needed for PowerShell`
- Toolchain check: `Get-Module -ListAvailable Pester`, and `Get-ExecutionPolicy`. If the
  policy is `Restricted` or `AllSigned`, script files (and so Pester tests) will not run.
  Warn the operator in the hand-over and suggest choosing Python instead; do not change
  the execution policy yourself.
- `{{STANDARDS}}`:
  ```
  - Built-in cmdlets only (REQ-NF-01); Pester for tests.
  - Approved `Verb-Noun` function names (see `Get-Verb`); compatible with Windows PowerShell 5.1 and PowerShell 7.
  - Source in `src/<Module>.ps1`; tests in `src/tests/<Module>.Tests.ps1`, which dot-source the source file.
  - Write assertions for the installed Pester version (`Get-Module -ListAvailable Pester`).
  ```

**Other language:** fill the same five placeholders following the same pattern: standard
library only, the language's built-in or most common test runner, and one test command
run from the project root. Add a row to `state/HANDOFF.md` §6 *Decisions* recording the
choice.

---

## Step 3 — Hand over

Keep the hand-over to about ten lines:

- the absolute path of the new project
- the requirements created (ID and sentence)
- a toolchain warning, if step 2.4 found one
- next: open a **new** agent session in the project folder and try
  `Where does this project stand?`, then `Implement REQ-01.`
- before the first commit: review `.gitignore`, then `git status` (see the project's
  `README.md`, *First commit*)
