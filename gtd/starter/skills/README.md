# GTD Skills

These skills are generalized from a working private GTD system:

| Skill | Purpose |
|-------|---------|
| `todo-list` | Aggregate registered commitments without changing them |
| `gtd-weekly-review` | Process and maintain the GTD system |
| `gtd-health-score` | Assess structural quality, trust, perspective, and outcomes |

Register the directory on each device:

```powershell
copilot skill add <repos>/gtd/skills
copilot skill list
```

The skill names must be unique across personal, project, plugin, and custom sources. Merge or rename
an existing same-name skill instead of keeping ambiguous duplicates.

Keep user-specific integrations in separate private skills or adapters. Do not add personal
repository paths, external capture contents, confidential source systems, or identity-specific
rules to these public skills.
