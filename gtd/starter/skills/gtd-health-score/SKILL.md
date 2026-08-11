---
name: gtd-health-score
description: >-
  Evaluate the effectiveness of a private GTD system with a transparent 0-100 score covering
  workflow control, perspective, system trust, and outcomes. Use for GTD rating, health check,
  effectiveness assessment, maturity assessment, or improvement guidance.
---

# GTD Health Score

Do not equate a clean repository or empty Inbox with complete GTD effectiveness.

## Evidence

Read the repository contract, current lists, latest Weekly Review, Areas of Focus, and higher
horizons. Run:

```powershell
pwsh -File .\scripts\Test-GtdIntegrity.ps1
pwsh -File .\scripts\Get-GtdHealthMetrics.ps1 -AsJson
```

Use counts and dates as evidence, not as the goal.

## Scoring Model

| Dimension | Points | Evidence |
|-----------|------:|----------|
| Workflow control | 40 | Capture, action clarity, ownership, review currency, Waiting For, Tickler hygiene |
| Perspective and alignment | 20 | Projects, Areas of Focus, goals, vision, purpose, upward alignment |
| Trust and engagement | 20 | User confidence that the system is complete, usable, trusted, and recoverable |
| Outcomes and well-being | 20 | Mental relief, manageable commitment stress, important progress, follow-through |

### Workflow Control

Score five criteria from 0 to 8:

- Capture completeness and inbox hygiene.
- Concrete, physical, single-step next actions.
- Correct ownership and organization.
- Current Weekly Review and list freshness.
- Waiting For follow-up plus calendar and Tickler hygiene.

### Perspective and Alignment

Score:

- Clear project outcomes: 5.
- Current Areas of Focus: 4.
- One-to-two-year goals: 4.
- Three-to-five-year vision: 3.
- Purpose and principles: 2.
- Projects demonstrably aligned upward: 2.

Do not award points merely because placeholder files exist.

### Trust and Engagement

Ask the user to rate each from 0 to 5:

1. Confidence that important commitments are captured.
2. Confidence that current lists make choosing work easy.
3. Degree to which GTD is trusted instead of memory or side lists.
4. Ability to regain control after interruption or a missed review.

### Outcomes and Well-Being

Ask the user to rate each from 0 to 5:

1. Relief from remembering commitments.
2. Manageability of commitment-related stress.
3. Progress on important outcomes.
4. Reliability of follow-through or timely renegotiation.

These pulse questions are a lightweight custom check-in, not a clinical instrument.

## Completeness

- Produce an overall score only when all four dimensions have current evidence.
- Mark missing self-report dimensions unmeasured.
- Never silently award neutral points.
- Show every deduction and distinguish direct evidence, judgment, and self-report.

## Rating Bands

| Score | Rating |
|------:|--------|
| 0-24 | Untrusted / disorganized |
| 25-49 | Fragile |
| 50-69 | Functional but leaky |
| 70-84 | Reliable |
| 85-94 | Strong |
| 95-100 | Firing on all cylinders |

## Output

Lead with:

```text
GTD Health: NN/100 - <rating>
Confidence: <high|medium|low>
Trend: <up|flat|down|baseline>
```

Then provide:

1. Dimension scorecard with evidence.
2. Current friction and deductions.
3. Three highest-leverage improvements.
4. Measurement gaps.
5. Comparison with the prior persisted assessment when available.

Persist reports only on the user's chosen cadence or explicit request. Reports are evidence and
must not own task checkboxes.

## Research Basis

- Official GTD Control/Perspective assessment: https://gettingthingsdone.com/gtd-q/
- Official Horizons of Focus: https://gettingthingsdone.com/insights/horizons-of-focus/
- Externalization and actionable clarity research: https://doi.org/10.1016/j.lrp.2008.09.004

Do not reproduce proprietary GTD-Q questions.
