# GTD Health

Structural integrity and effectiveness are different:

- **Integrity** asks whether files, ownership, IDs, and relationships are valid.
- **Effectiveness** asks whether the system is current, trusted, aligned, and producing useful
  outcomes.

## Score

Use four dimensions:

| Dimension | Points |
|-----------|------:|
| Workflow control | 40 |
| Perspective and alignment | 20 |
| Trust and engagement | 20 |
| Outcomes and well-being | 20 |

Never award points for unmeasured self-report dimensions.

### Weekly Pulse

During each Weekly Review, ask:

1. System trust this week, from 0 to 5.
2. Relief from commitment-related mental load this week, from 0 to 5.

Save a snapshot:

```powershell
pwsh -File .\scripts\Save-GtdHealthSnapshot.ps1 `
    -WeeklyTrust 4 `
    -WeeklyMentalRelief 3
```

### Monthly Assessment

During the first Weekly Review of each month, assess:

- Capture and inbox hygiene.
- Next-action clarity.
- Correct ownership and organization.
- Weekly Review currency.
- Waiting For and calendar/Tickler hygiene.
- Project outcomes and higher-horizon alignment.
- User-reported trust and engagement.
- User-reported outcomes and well-being.

Write `reviews/health/YYYY-MM.md`. Show deductions, evidence, unmeasured dimensions, and the three
highest-leverage improvements.

### Quarterly Perspective

Review the official [GTD-Q](https://gettingthingsdone.com/gtd-q/) and
[Horizons of Focus](https://gettingthingsdone.com/insights/horizons-of-focus/). Record only results,
interpretation, and improvements. Do not reproduce proprietary assessment questions.
