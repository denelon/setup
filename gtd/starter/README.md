# Private GTD System

This private repository is a file-based Getting Things Done system of record for durable personal
and professional commitments.

## Workflow

1. **Capture** into `inbox.md`.
2. **Clarify** whether each item is actionable and define the next physical action.
3. **Organize** it into Next Actions, Waiting For, Projects, Someday/Maybe, Tickler, reference, or
   the external calendar.
4. **Reflect** through regular Weekly Reviews.
5. **Engage** from the current context lists.

## Repository Map

| Concept | Path |
|---------|------|
| Inbox | `inbox.md` |
| Next Actions | `next-actions.md` |
| Waiting For | `waiting-for.md` |
| Someday/Maybe | `someday-maybe.md` |
| Projects | `projects/index.md` |
| Weekly Reviews | `reviews/` |
| GTD health | `reviews/health/` |
| Tickler | `tickler/` |
| Reference | `reference/` |
| Method and research primer | `reference/gtd-research-primer.md` |
| Areas of Focus | `reference/areas-of-focus.md` |
| Higher Horizons | `reference/horizons/` |
| Source registry | `todos/sources.yml` |
| Copilot skills | `skills/` |

## Core Rules

- Open durable items use `- [ ] \`stable-id\` - description`.
- Preserve stable IDs when moving items.
- Every active project has a concrete action in `next-actions.md`.
- Project support references the action ID instead of duplicating its checkbox.
- Contexts describe execution constraints, not products or projects.
- Keep appointments on the external calendar.
- Never infer completion from age.
- Run `pwsh -File .\scripts\Test-GtdIntegrity.ps1` before publishing changes.

Read `AGENTS.md`, `CONTRIBUTING.md`, and `.github/copilot-instructions.md` before editing.
