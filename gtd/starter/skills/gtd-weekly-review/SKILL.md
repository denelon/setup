---
name: gtd-weekly-review
description: >-
  Perform or validate a private GTD Weekly Review across Inbox, Next Actions, Waiting For, Projects,
  Someday/Maybe, Ticklers, and the external calendar while preserving privacy and single ownership.
  Use for weekly review, GTD cleanup, inbox processing, next-action review, or getting GTD current.
---

# GTD Weekly Review

Use this skill for GTD maintenance. Use `todo-list` only to aggregate and display commitments.

## Preparation

1. Locate the private GTD repository.
2. Read `AGENTS.md`, `README.md`, `CONTRIBUTING.md`, and
   `.github/copilot-instructions.md`.
3. Start from a clean, current branch and preserve concurrent work.
4. Create or update `reviews/YYYY-Www.md` from `reviews/README.md`.

## Review Sequence

### Get Clear

1. Capture loose items in `inbox.md`.
2. Clarify every inbox item without losing user-authored context.
3. Assign or preserve one stable ID for each durable item.

### Get Current

1. Review `next-actions.md`.
2. Review `waiting-for.md` for pending results and follow-up triggers.
3. Confirm every active project has a canonical action in `next-actions.md`.
4. Review `someday-maybe.md`.
5. Surface due Ticklers and scan the next seven days.
6. Review the external calendar:
   - Past period for follow-up or capture.
   - Upcoming period for preparation actions.
7. Keep exact appointments and raw calendar content outside GTD.
8. Move verified completed project support to `reference/completed/`.

### Get Creative

1. Reconsider possibilities without silently turning them into commitments.
2. Capture new ideas.
3. Record wins and the next-period priority.

### Check Health

1. Run `gtd-health-score` for the objective workflow scan.
2. Ask for weekly system trust and mental-load relief, each from 0 to 5.
3. Save one trend snapshot.
4. Never fabricate self-report values.

## Non-Negotiable Boundaries

- Never copy secrets, raw email, message threads, meeting links, calendar bodies, attendee lists,
  recordings, attachments, or confidential source documents into GTD.
- Keep date- and time-specific appointments on the external calendar.
- Do not infer completion from age.
- Do not mark a future Tickler complete before it becomes due.
- Project support must not own a duplicate action checkbox.
- Health findings do not silently create commitments; clarify accepted improvements normally.

## Validation and Publishing

Run:

```powershell
pwsh -File .\scripts\Test-GtdIntegrity.ps1
```

Do not publish while validation fails. If the repository uses pull requests, follow its documented
branch, issue, review, and disclosure rules.
