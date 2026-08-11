# Contributing

Read `README.md`, `AGENTS.md`, and `.github/copilot-instructions.md` before editing.

## Common Formats

### Capture

```markdown
- [ ] A raw item that still needs clarification.
```

Assign a stable ID during clarification:

```markdown
- [ ] `example-id` - Define the concrete action or outcome.
```

### Next Action

```markdown
## @computer

- [ ] `example-action` - Draft the first version of the proposal.
  - Project: `example-project`
```

### Waiting For

```markdown
- [ ] `example-waiting` - Receive the reviewed proposal from Alex.
  - Requested: 2026-08-10
  - Follow up: 2026-08-17
```

### Project

Track the outcome in `projects/index.md` and keep the executable action in `next-actions.md`.

## Validate

```powershell
pwsh -File .\scripts\Test-GtdIntegrity.ps1
```

Do not publish with validation failures.
