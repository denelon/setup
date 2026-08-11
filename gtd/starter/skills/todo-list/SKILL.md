---
name: todo-list
description: >-
  Aggregate the durable commitments registered in a private GTD repository. Use when asked for
  TODOs, open loops, backlog, outstanding work, or status. Report data-quality and duplicate-owner
  problems instead of silently choosing a source.
---

# TODO List

Use this skill to display current commitments. Do not use it for inbox processing, project
reconciliation, or a Weekly Review; use `gtd-weekly-review` for maintenance.

## Locate the Source of Truth

1. Locate the user's private GTD repository.
2. Read its `AGENTS.md`, `README.md`, and `todos/sources.yml`.
3. Do not create a second clone when an existing clone is available.
4. Treat sources not registered in `todos/sources.yml` as external until the user approves adding
   them.

## Aggregation Rules

1. Read each registered source.
2. For `markdown-checkboxes`, include unchecked items and exclude completed items.
3. For `dated-markdown-checkboxes`, include unchecked items whose filename date is today or
   earlier.
4. Group results by Inbox, Next Actions, Waiting For, Projects, Project Support, Someday/Maybe, and
   due Tickler.
5. Deduplicate by stable ID.
6. Report duplicate stable IDs as an ownership error.
7. Report clarified durable items without stable IDs as a data-quality problem.
8. Keep temporary session work or external capture separate until it is promoted into GTD.
9. Do not treat dates as proof of completion or as calendar appointments.

## Updates

- Update an item only on its owning GTD surface.
- Preserve its stable ID during moves.
- Keep executable actions in `next-actions.md`.
- Let project support reference action IDs instead of owning duplicate checkboxes.
- Do not persist temporary tasks unless the user explicitly promotes them.

## Output

Return a concise grouped view containing:

- Stable ID.
- Action or outcome.
- Context, blocker, target, or due date when present.
- Owning file.
- External or temporary label when applicable.

When asked for everything, include every registered GTD scope.
