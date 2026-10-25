---
name: grill
description: Grill the user relentlessly about a plan, decision, or idea, sharpening the domain language and docs as you go. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases ("grill me", "grill-with-docs").
---

<!-- Merge of mattpocock/skills grilling + domain-modeling, as grill-with-docs ran them.
     "Grilling" and DOMAIN-MODELING.md are upstream, verbatim. Local changes are only under
     "How this user works". Sources and differences: UPSTREAM.md at the repo root. -->

Before the first round, read [DOMAIN-MODELING.md](DOMAIN-MODELING.md) and run it alongside the
grilling for the whole session: challenge terms against the glossary, sharpen fuzzy language,
cross-check claims against the code, update the glossary inline, offer ADRs sparingly.

## Grilling

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), dispatch a sub-agent to find it; don't ask the user for anything you could look up yourself. Don't block on it: a running exploration is an unsettled prerequisite, so only the questions downstream of it wait for the sub-agent to report; ask the rest of the frontier now. The _decisions_ are the user's: put each to them and wait.

The session is done when the frontier is empty: every branch of the design tree visited, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.

## How this user works

Additions on top of the upstream text above. Where they touch the same thing, these refine it.

**Plain words.** Many readers, the user included, are not native English speakers. Short
sentences. Define every term the user didn't introduce, the first time it appears. Give each
multiple choice a concrete example from this app or its data:

```
❓ **Q3** - **When is an invoice late?**: …
  a) The day after the due date — e.g. due 30 Sep, late on 1 Oct
  b) After a grace period — e.g. due 30 Sep, late on 7 Oct

➡️ a, because …
```

**Answers.** The user replies like `Q1: a, Q2: as suggested, Q3: <free text>`; "as suggested"
accepts the recommendation. "I don't understand" means: ask that question again next round,
simpler, with a different example.

**Assumed.** A low-stakes decision with an obvious default is not asked. List it at the end of
the round under **Assumed (say if any is wrong)**, so the user can still override it. Nothing goes
unlisted: that keeps "nothing left silently assumed".

**Prior art first.** Before the first round, read the repo's `CLAUDE.md`, roadmap, backlog and
earlier plans for this area, and look for the same feature already built in a sibling repo. Ask
what to copy, not how to invent it.

**Design defaults.** Recommend in line with these unless the user says otherwise for this plan:

- Replanning after a failed attempt: the first step deletes the old attempt (code, records,
  collections). Planning beside it bends the new design toward the old one.
- Automation: one automated path; each record shows the result of its last run (done / failed /
  skipped and why), with a filter on it; a manual button runs the same rules for one record. No
  dry-run mode, no separate manual path people would come to rely on.
- Bad existing data: validate new input strictly; flag old data for a person to fix. Only
  clean-ups that change no meaning run automatically.
- Scope: the minimal version that works, in existing files and conventions.

**Decisions.** The settled decisions go into the plan's Decisions table (with the why) through
`write-plan`. An ADR is still offered on the three-part test in DOMAIN-MODELING.md.

**Edits during the grill.** Glossary and ADR files only (per DOMAIN-MODELING.md). No code, no plan.

**After.** Once the user confirms the shared understanding, use the `write-plan` skill unless they
asked for something else.
