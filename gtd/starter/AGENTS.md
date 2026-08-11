# GTD Repository Operating Contract

This private repository is a shared system of record. Multiple agents or devices may update it, so
correctness, privacy, and collision-safe Git practices matter.

## Operating Rules

- Capture first and clarify later.
- A project is a committed outcome requiring more than one action.
- Every active project must have a concrete next action.
- Use contexts that represent a real tool, place, person, or environment constraint.
- Keep date- and time-specific commitments on the external calendar.
- Date Waiting For entries and include a follow-up trigger.
- Do not infer completion from age.
- Keep executable actions in `next-actions.md`.
- Let project support reference the canonical action's stable ID.
- Preserve user-authored context unless the user approves cleanup.

## Privacy

- Never copy secrets, credentials, raw email, message threads, meeting links, attendee lists,
  calendar bodies, attachments, recordings, or confidential source documents into GTD.
- Store only the minimum safe summary or pointer needed to manage the commitment.
- Do not grant an external-facing agent broad access to this repository.

## Collaboration

1. Start from a clean, current `main`.
2. Use a feature branch when concurrent writes are possible.
3. Make targeted edits; do not rewrite shared lists wholesale.
4. Fetch and rebase before pushing.
5. Stop and ask the user when a conflict involves commitments.
6. Never force-push the default branch.

## Validation

Before concluding maintenance or a Weekly Review:

```powershell
pwsh -File .\scripts\Test-GtdIntegrity.ps1
```

Treat failures as repository defects. A passing result proves structural integrity, not personal
trust, alignment, or real-world outcomes.
