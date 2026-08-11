# GTD Research Primer

This primer explains the Getting Things Done framework, the research that supports related
cognitive mechanisms, and the limits of that evidence. It is intended to help someone understand
the design of this starter before personalizing it.

## The Short Version

Getting Things Done is a personal workflow built around five activities:

1. **Capture** everything that has attention.
2. **Clarify** what each item means and whether it is actionable.
3. **Organize** reminders into trusted lists and systems.
4. **Reflect** regularly so the system stays current.
5. **Engage** by choosing appropriate actions from the trusted system.

The official overview is available from the
[David Allen Company](https://gettingthingsdone.com/what-is-gtd/).

Several parts of GTD align with established cognitive-science findings:

- External systems can reduce the need to hold intentions in working memory.
- Creating a specific plan can reduce intrusive thoughts about unfinished goals.
- Concrete when/where/how plans improve follow-through.
- Reliable environmental cues support prospective memory.
- Switching between unfinished tasks can leave attention on the prior task.

That does **not** prove that GTD as a complete branded system works equally well for everyone. The
evidence is strongest for individual mechanisms, not for this exact collection of lists, review
cadences, Markdown files, or Git workflows.

## The GTD Framework

### Capture

Capture creates a trusted external collection point. The goal is low-friction collection, not
immediate categorization.

In this starter:

- `inbox.md` holds unclarified material.
- Formatting requirements are intentionally minimal during capture.
- Stable IDs may be assigned later during clarification.

### Clarify

Clarification determines:

- Is the item actionable?
- What outcome would constitute completion?
- What is the immediate observable action?
- Is it delegated, deferred, incubated, reference, or no longer needed?
- Does achieving the outcome require more than one action?

An outcome requiring multiple actions belongs on the Projects list and must also have a current
Next Action.

### Organize

The starter separates:

| Surface | Purpose |
|---------|---------|
| Inbox | Unclarified capture |
| Next Actions | Concrete actions available for execution |
| Projects | Committed multi-action outcomes |
| Waiting For | Results expected from another person or external dependency |
| Someday/Maybe | Possibilities without a current commitment |
| Tickler | Material that should reappear on or after a date |
| Calendar | Date- or time-specific commitments, kept in an external calendar |
| Reference | Non-actionable material worth retaining |

This taxonomy comes from GTD practice. Research does not establish that it is the only or universally
optimal taxonomy.

### Reflect

The official Weekly Review uses three broad phases:

- **Get Clear**
- **Get Current**
- **Get Creative**

See the official
[GTD Weekly Review checklist](https://gettingthingsdone.com/wp-content/uploads/2016/04/GTD-WeeklyReview.pdf).

The review restores trust by reconciling every operational list and confirming that each active
project has a current action. Weekly is the official practice recommendation; research has not
established that seven days is an optimal interval for every person.

### Engage

Engagement means using the current system to choose work instead of repeatedly reconstructing
commitments from memory.

Contexts such as `@computer`, `@phone`, or `@errands` should represent real execution constraints.
Modern work can make many contexts simultaneously available, so keep only contexts that improve
selection rather than adding administrative friction.

## Control and Perspective

GTD distinguishes:

- **Control** — keeping commitments captured, clarified, organized, and current.
- **Perspective** — evaluating projects and actions against responsibilities, goals, vision,
  purpose, and principles.

The official [Horizons of Focus](https://gettingthingsdone.com/insights/horizons-of-focus/)
describes:

1. Current actions and calendar.
2. Projects.
3. Areas of Focus and Accountability.
4. One-to-two-year goals.
5. Three-to-five-year vision.
6. Purpose and principles.

This starter keeps higher-horizon files explicitly unclarified until the user confirms them. Agents
must not infer personal purpose, goals, or vision from the current project list.

The GTD-Q assessment explores Control and Perspective. The instrument is proprietary; do not copy
or reconstruct its questions. Use the
[official GTD-Q](https://gettingthingsdone.com/gtd-q/) when desired.

## Related Cognitive-Science Evidence

### Externalization and Cognitive Offloading

External artifacts can participate in cognition and reduce reliance on internal memory. Research on
cognitive offloading shows that people deliberately use the environment to store information and
reduce internal demand.

**Implementation implication:** Capture must be fast, and the resulting system must be reliably
available when decisions are made. An external system that is difficult to access or untrusted does
not provide the intended benefit.

Sources:

- Clark, A., and Chalmers, D. J. (1998), "The Extended Mind,"
  [Analysis](https://doi.org/10.1093/analys/58.1.7).
- Risko, E. F., and Dunn, T. L. (2015), "Storing information in-the-world: Metacognition and
  cognitive offloading in a short-term memory task,"
  [Consciousness and Cognition](https://doi.org/10.1016/j.concog.2015.05.014).

### Planning Unfinished Goals

Unfinished goals can remain cognitively active. Experiments by Masicampo and Baumeister found that
forming a specific plan reduced intrusive thoughts and cognitive interference associated with an
unfulfilled goal.

**Implementation implication:** Merely capturing "budget" may not be enough. Clarifying the desired
outcome and immediate action creates a more useful plan. Every project should have a current Next
Action.

Source:

- Masicampo, E. J., and Baumeister, R. F. (2011), "Consider it done! Plan making can eliminate the
  cognitive effects of unfulfilled goals,"
  [Journal of Personality and Social Psychology](https://doi.org/10.1037/a0024192).

### Implementation Intentions

Implementation-intention research shows that specifying when, where, and how to act can improve
goal initiation and follow-through. A meta-analysis found a meaningful overall benefit across many
studies.

**Implementation implication:** Next Actions should use concrete verbs and enough context to be
executed without another planning session. Context lists can act as when/where cues when they
represent genuine constraints.

Sources:

- Gollwitzer, P. M. (1999), "Implementation intentions: Strong effects of simple plans,"
  [American Psychologist](https://doi.org/10.1037/0003-066X.54.7.493).
- Gollwitzer, P. M., and Sheeran, P. (2006), "Implementation intentions and goal achievement: A
  meta-analysis of effects and processes,"
  [Advances in Experimental Social Psychology](https://doi.org/10.1016/S0065-2601(06)38002-1).

Complex projects still require planning, coordination, judgment, and revision. A concrete Next
Action does not replace project management.

### Prospective Memory and Cues

Prospective memory concerns remembering to act in the future. Research indicates that cues closely
connected to the intended action can improve retrieval.

**Implementation implication:** A context list is useful when it appears where the action can be
performed. Ticklers convert a date that would otherwise need active monitoring into a surfaced cue.
The calendar remains the reliable cueing system for appointments.

Source:

- Scullin, M. K., et al. (2018), "Context Cue Focality Influences Strategic Prospective Memory
  Monitoring," [Frontiers in Psychology](https://pmc.ncbi.nlm.nih.gov/articles/PMC6070398/).

### Attention Residue and Task Switching

Research on task switching shows that attention can remain partly attached to the previous task,
especially when it was unfinished. Switching carries measurable costs even when people have time to
prepare.

**Implementation implication:** Before switching, record the current state and next action. Clear
handoffs and trustworthy project support make resumption easier. This does not mean all context
switching can or should be eliminated.

Sources:

- Leroy, S. (2009), "Why Is It So Hard to Do My Work? The Challenge of Attention Residue When
  Switching Between Work Tasks,"
  [Organizational Behavior and Human Decision Processes](https://doi.org/10.1016/j.obhdp.2009.04.002).
- Monsell, S. (2003), "Task switching,"
  [Trends in Cognitive Sciences](https://doi.org/10.1016/S1364-6613(03)00028-7).

### Direct Analysis of GTD

Heylighen and Vidal analyzed GTD through cognitive-science and self-organization concepts. It is a
theoretical analysis rather than a controlled outcome study.

Source:

- Heylighen, F., and Vidal, C. (2008), "Getting Things Done: The Science behind Stress-Free
  Productivity,"
  [Long Range Planning](https://doi.org/10.1016/j.lrp.2008.09.004).

## What the Evidence Does Not Establish

Be cautious with claims that:

- GTD as a complete system has been proven to reduce stress or increase productivity for everyone.
- A Weekly Review must occur every seven days to be effective.
- The two-minute rule has been independently validated.
- The GTD list taxonomy is better than every alternative.
- Traditional contexts are useful when every tool is always available.
- A Git repository is more effective than a dedicated task application.
- An empty Inbox or passing validator proves that the system is trusted.
- "Decision fatigue" or ego depletion provides a settled scientific explanation for GTD.

There is no large randomized controlled trial comparing the complete GTD system with alternative
personal-productivity systems. There is also no direct evidence comparing file-based and app-based
implementations.

## Why This Starter Uses Git, Markdown, and Stable IDs

These are engineering choices, not claims from GTD research:

- **Markdown** is portable, inspectable, and easy for people and agents to edit.
- **Git** provides synchronization, history, review, and recovery.
- **Stable IDs** preserve identity as commitments move between lists and files.
- **Single ownership** prevents two editable copies from drifting.
- **Validation scripts** catch structural defects before they undermine trust.
- **Skills** keep conditional procedures out of always-loaded instructions.

These choices introduce costs: merge conflicts, command-line complexity, repository maintenance,
and possible overengineering. Use a simpler tool when it better fits the user.

## Recommended Onboarding Sequence

1. Read the official GTD overview and this primer.
2. Inventory existing commitments and authoritative systems.
3. Establish a low-friction Inbox.
4. Clarify a small migration batch into concrete actions and outcomes.
5. Build a complete Projects inventory.
6. Confirm each active project has a Next Action.
7. Establish Waiting For, Someday/Maybe, Tickler, and calendar boundaries.
8. Run the first full Weekly Review.
9. Add higher horizons only with explicit user confirmation.
10. Measure structural quality separately from trust and outcomes.

The goal is not a perfect repository. The goal is a system the user will reliably capture into,
review, and consult.

## Additional Official Sources

- David Allen Company,
  [The 6 Horizons of Focus](https://gettingthingsdone.com/2011/01/the-6-horizons-of-focus/).
- David Allen Company,
  [The Natural Planning Model](https://gettingthingsdone.com/2024/11/the-natural-planning-model/).
- David Allen Company,
  [The Power of the GTD Weekly Review](https://gettingthingsdone.com/2018/08/episode-43-the-power-of-the-gtd-weekly-review/).

GTD, Getting Things Done, Weekly Review, and Horizons of Focus are trademarks of the David Allen
Company. This community starter is not affiliated with or endorsed by the David Allen Company.
