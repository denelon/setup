# Setting Up a Private, Multi-Device GTD System

This guide creates a Git-backed Getting Things Done system that Copilot CLI can help maintain across
devices. It is designed for both new users and people who already have task lists, instructions,
skills, calendars, or project systems they do not want to lose.

Before designing the repository, read the
[GTD research primer](starter/reference/gtd-research-primer.md). It summarizes the official
framework, related cognitive-science evidence, implementation implications, and important limits on
what the research establishes.

## Design Principles

1. **Preserve before migrating.** Inventory and back up existing systems first.
2. **One durable owner per commitment.** Mirrors may link to an item but must not own a second
   independently editable copy.
3. **Capture is not clarification.** Fast capture may be rough; processing determines the correct
   destination and next action.
4. **Calendar is authoritative for appointments.** GTD stores preparation and follow-up, not
   duplicated event records.
5. **Stable IDs survive moves.** An item keeps its ID when moving from Inbox to Next Actions,
   Waiting For, Someday/Maybe, or a project.
6. **Agents validate before publishing.** Structural integrity is a prerequisite, not evidence that
   the system is personally trusted or effective.
7. **Private by default.** The working repository contains real commitments and should be private.

## Before You Start

Inventory every place that may own commitments:

- Task applications and text files.
- Notes, personal wikis, and project trackers.
- Existing GTD repositories.
- Copilot instructions that contain TODOs or recurring procedures.
- Existing GTD-related Copilot skills.
- Temporary agent or session task stores.
- External capture channels used by family, teams, or automation.

Also identify authoritative external systems:

- Calendar for date- and time-specific commitments.
- Email and messaging for source conversations.
- Document systems for source material.
- Issue trackers for implementation work owned by a code or product repository.

Do not bulk-copy raw content from these systems into GTD. Capture the minimum safe action, outcome,
waiting-for item, or reference pointer needed to manage the commitment.

## Migration Plan

Before creating files, make a table like:

| Existing source | Current owner | Destination | Migration action |
|-----------------|---------------|-------------|------------------|
| Task application | Application | `next-actions.md` | Import active actionable items |
| Project tracker | Tracker | `projects/index.md` | Link or summarize outcomes |
| Calendar | Calendar | External calendar | Keep appointments external |
| Copilot instructions | Instructions | Skill or GTD list | Extract conditional workflows and TODOs |

For every item, choose one:

- **Import** — GTD becomes the durable owner.
- **Link** — another system remains authoritative; GTD stores only the next action or pointer.
- **Merge** — duplicate entries become one stable-ID item.
- **Retire** — obsolete material is archived only after review.
- **Leave in place** — the source is already the correct owner.

Present the migration plan before deleting, moving, or marking anything complete.

## Create the Private Repository

Choose a clone location such as `<repos>` and create a private repository:

```powershell
gh repo create gtd --private --clone -- <repos>/gtd
```

Copy the contents of this public starter into that repository:

```powershell
Copy-Item `
    -Path "<setup-clone>\gtd\starter\*" `
    -Destination "<repos>\gtd" `
    -Recurse `
    -Force
```

Review every copied file before committing. Replace placeholders, choose useful action contexts,
and remove example entries that do not apply.

## Repository Map

| GTD concept | Path |
|-------------|------|
| Capture | `inbox.md` |
| Next Actions | `next-actions.md` |
| Waiting For | `waiting-for.md` |
| Someday/Maybe | `someday-maybe.md` |
| Projects | `projects/index.md` |
| Project support | `projects/<slug>.md` or `projects/<slug>/README.md` |
| Weekly Reviews | `reviews/YYYY-Www.md` |
| Health reports | `reviews/health/YYYY-MM.md` |
| Tickler | `tickler/YYYY-MM-DD.md` |
| Areas of Focus | `reference/areas-of-focus.md` |
| Higher Horizons | `reference/horizons/` |
| Method and research primer | `reference/gtd-research-primer.md` |
| Completed support | `reference/completed/` |
| Machine-readable sources | `todos/sources.yml` |

## Stable IDs and Ownership

Use open checkboxes in this form:

```markdown
- [ ] `stable-id` - Write the concrete action or outcome.
```

Stable IDs should be short, descriptive, lowercase, and unique. Preserve the ID when an item moves.

`next-actions.md` owns executable actions. Project support may reference a current action:

```markdown
Current action: `example-action`
```

Do not create a second checkbox for the same action inside project support.

## Personalize the System

### Contexts

Contexts describe a real execution constraint, not a product or project. Begin with only the
contexts you use, such as:

- `@computer`
- `@phone`
- `@home`
- `@office`
- `@errands`
- `@agenda`
- `@agent`

### Areas and Horizons

Edit:

- `reference/areas-of-focus.md`
- `reference/horizons/goals.md`
- `reference/horizons/vision.md`
- `reference/horizons/purpose-principles.md`

Do not infer higher-horizon statements from a project list. Leave placeholders explicitly
unclarified until the user confirms them.

### Existing Instructions and Skills

Keep GTD repository rules in the repository's `AGENTS.md` and
`.github/copilot-instructions.md`.

Register the included skills:

```powershell
copilot skill add <repos>/gtd/skills
copilot skill list
```

If a skill with the same name already exists, compare and merge it deliberately. Skill names must
be unique across personal, project, plugin, and custom sources.

Keep only short routing rules in global instructions:

```markdown
- Use the `todo-list` skill for TODOs, open loops, backlog, or status.
- Use the `gtd-weekly-review` skill for GTD processing and maintenance.
- Use the `gtd-health-score` skill for GTD effectiveness assessment.
```

Do not duplicate the full skill procedures in global instructions.

## Import Existing Commitments

1. Capture unprocessed material in `inbox.md`.
2. Assign stable IDs during clarification.
3. Move concrete single-step work to `next-actions.md`.
4. Move delegated or externally blocked items to `waiting-for.md`.
5. Create a project outcome for every commitment requiring more than one action.
6. Place uncommitted possibilities in `someday-maybe.md`.
7. Keep appointments in the external calendar.
8. Put date-triggered material, not appointments, in `tickler/`.
9. Link to external implementation trackers instead of duplicating their task inventories.
10. Run the integrity validator after each migration batch.

Never infer completion from age, absence, or an old due date.

## Validate

From the private repository:

```powershell
pwsh -File .\scripts\Test-GtdIntegrity.ps1
pwsh -File .\scripts\Get-GtdHealthMetrics.ps1 -AsJson
```

The integrity script checks required files, stable-ID ownership, project-to-action relationships,
support links, privacy-sensitive meeting/calendar data, and exact appointments in Next Actions.

Objective metrics describe repository state. They do not measure whether the user trusts the
system, feels relief, or achieves important outcomes.

## Weekly Review

Create `reviews/YYYY-Www.md` from `reviews/README.md`, then:

1. **Get Clear** — capture loose material and clarify the inbox.
2. **Get Current** — review Next Actions, Waiting For, projects, Someday/Maybe, Ticklers, and the
   external calendar.
3. **Get Creative** — reconsider possibilities and capture new ideas.
4. **Check health** — review objective exceptions and collect the user's weekly trust and
   mental-load-relief ratings.
5. **Validate** — run `scripts/Test-GtdIntegrity.ps1` before publishing.

The review file is evidence that the review occurred. A reminder is not a completed review.

## Multi-Device Workflow

Before every edit:

```powershell
git fetch origin
git log --oneline HEAD..origin/main
git pull --rebase
```

After a validated change:

```powershell
git add -A
git commit -m "Update GTD system"
git push
```

Use feature branches when multiple people or agents may write concurrently. Stop and ask the user
instead of automatically resolving a conflict involving commitments.

Skill registration is device-local. Run `copilot skill add <repos>/gtd/skills` on each device.
Use `/skills reload` after skill changes in an active session, and `/restart` if the catalog remains
stale.

## Optional Integrations

External systems should use explicit adapters with narrow privacy boundaries:

- Calendar adapter: identify preparation or follow-up actions without copying appointments.
- Meeting adapter: retain only a sanitized locator and derived actions.
- Task-app importer: migrate selected active commitments and record the old owner as retired.
- Family or team capture: isolate intake from the private GTD repository and import only accepted
  commitments.
- Session-task adapter: show temporary work separately until the user promotes it into GTD.

Do not grant an external-facing agent broad access to the private GTD repository.

## Privacy

Never store:

- Passwords, tokens, or credentials.
- Raw email or message threads.
- Meeting join URLs, attendee lists, calendar bodies, or recordings.
- Confidential or sensitivity-labeled source documents.
- Personal data not required to understand the commitment.

Prefer concise summaries and pointers to authoritative systems. Keep the public starter free of
real tasks and private repository URLs.

## Method and Trademark

This starter implements a file-based workflow inspired by Getting Things Done. Read the official
methodology and adapt the implementation carefully.

GTD and Getting Things Done are trademarks of the David Allen Company. This community starter is
not affiliated with or endorsed by the David Allen Company.
