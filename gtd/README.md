# Copilot GTD Starter

Build a private, Git-backed Getting Things Done system that Copilot CLI can maintain consistently
across devices.

This starter provides:

- A preserve-first migration guide for existing task systems.
- A private-repository scaffold for Inbox, Next Actions, Waiting For, Projects, Someday/Maybe,
  Ticklers, Weekly Reviews, reference material, and higher horizons.
- Stable IDs and single ownership for durable commitments.
- A structural integrity validator and objective health metrics.
- Sanitized `todo-list`, `gtd-weekly-review`, and `gtd-health-score` Copilot CLI skills.
- A research primer connecting the implementation to official GTD guidance and relevant
  cognitive-science evidence.
- Privacy boundaries that keep raw email, calendar, meeting, and confidential source material in
  their authoritative systems.

The files in this public repository contain no personal task data. Your working GTD repository
should be private.

## Quick Start

Open Copilot CLI and paste:

```text
I want to create or improve a private, Git-backed GTD system that works across my devices.
Follow this guide:
https://github.com/denelon/setup/blob/main/gtd/SETUP-GUIDE.md

Before changing anything:
1. Read the starter's GTD research primer and explain the method, evidence, and limitations.
2. Inventory my existing task lists, GTD files, Copilot instructions, and GTD-related skills.
3. Back them up and identify which system currently owns each commitment.
4. Propose a migration that preserves stable context and avoids duplicate task ownership.
5. Show me what will be imported, merged, left in place, or retired.
6. Do not copy raw email, calendar bodies, meeting links, confidential documents, or secrets.

After I approve the plan, help me create or reuse a private repository, copy and personalize the
starter, migrate my commitments, validate the result, register the included skills, and verify the
multi-device workflow.
```

## Files

| Path | Purpose |
|------|---------|
| [SETUP-GUIDE.md](SETUP-GUIDE.md) | Preserve-first setup and migration guide |
| [starter/](starter/) | Copyable private GTD repository scaffold |
| [starter/skills/](starter/skills/) | Reusable Copilot CLI skills |
| [starter/scripts/](starter/scripts/) | Integrity and health tooling |
| [GTD research primer](starter/reference/gtd-research-primer.md) | Method, evidence, implementation implications, and limitations |
| [CHANGELOG.md](CHANGELOG.md) | Public starter history |

## Important Boundaries

- This is an implementation pattern, not a substitute for reading the GTD methodology.
- Keep appointments on an external calendar; GTD stores preparation and follow-up actions.
- Keep raw source content in email, calendar, messaging, and document systems.
- A structurally clean repository does not prove the system is trusted or effective.
- Never fabricate self-reported trust, relief, or outcome ratings.

## References

- [Getting Things Done](https://gettingthingsdone.com/)
- [GTD-Q assessment](https://gettingthingsdone.com/gtd-q/)
- [Horizons of Focus](https://gettingthingsdone.com/insights/horizons-of-focus/)

GTD and Getting Things Done are trademarks of the David Allen Company. This community starter is
not affiliated with or endorsed by the David Allen Company.
