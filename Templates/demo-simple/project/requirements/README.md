# requirements

Requirements workspace: what the project builds, and in what order.

| File | Purpose |
|------|---------|
| `ICM.md` | Context loading rules and requirement-writing standards |
| `CONTEXT.md` | Mission, allowed and forbidden actions, cells shared with `source-development/` |
| `AGENT.md` | Procedures (add a requirement, audit), Definition of Done, escalation |
| `requirements-register.md` | The requirements list |
| `backlog.md` | Outstanding work in tackle order |

## Status lifecycle

```
Captured ─► Baselined ─► Implemented ─► Verified
   (operator      (code + impl     (validation
    approves)      brief)           brief PASS)
                                    or Superseded at any point
```
