---
name: write-plan
description: Write a settled design into a plan file in the repo's own plan style, with steps the user can test and commit one at a time. Use at the end of a grill session, or when the user asks to write, save or update a plan.
---

<!-- Local skill. Replaces mattpocock/skills to-spec / to-tickets: a plan file in the repo
     instead of an issue tracker. See UPSTREAM.md. -->

Turn the decisions settled in this conversation into one plan file that a fresh session can carry
out step by step.

## 1. Find where plans live and how they look

Look for the repo's plan home: `plans/`, `docs/`, `spec/`, `archive/plans/`, or a sibling repo of
the same product. Read the newest plan there; it is the style to copy (title, ID scheme like `B2-`
or `SPEC-16-`, headings, tables). If the repo has none, use `plans/<ID>-<slug>.md` and the shape in
[PLAN-TEMPLATE.md](PLAN-TEMPLATE.md). A backlog or roadmap stays as it is; the plan gets its own
file and the roadmap gets one line pointing at it.

Done when you know the path, the ID and the plan you are matching.

## 2. Write the plan

Don't interview again: write what the conversation already settled (as upstream `to-spec` does).
Use the glossary's terms throughout and respect ADRs in the area. Write the Goal from the user's
point of view, the way they will see it working.

Follow [PLAN-TEMPLATE.md](PLAN-TEMPLATE.md) unless the repo's own style differs. The parts that
matter most:

- **Decisions table**, one row per settled question, each with its **Why**. The why stops the
  decision being argued again later.
- **Steps are vertical slices.** Each step is one use case working end to end (backend and
  frontend), can be committed on its own, and leaves something the user can click or run. A layer
  ("add the models", "annotate the resolvers") is not a step. When a change is only safe as one
  cutover (a guard going global, an enum being deleted), keep earlier slices inert and make the
  cutover its own last step, and say plainly that it is not a use case. Deploy order goes in the
  step notes, not in the step boundaries.
- **Done when**, per step, written as what a person does to see it working.
- **Replanning a failed attempt:** step 1 is the teardown, with a file and collection checklist.
- **Tests** only for rules someone could break without noticing. Test behaviour, not
  implementation, at the highest seam that already exists, and name similar tests in the repo
  to copy.
- **New files** listed with the reason an existing file won't do.
- **Prior art** with paths, and what to copy versus where this plan departs from it.

## 3. Record the terms

Add the terms resolved in the grill to the repo's existing glossary (`GLOSSARY.md`, `CONTEXT.md`)
in its own format. If the repo has no glossary, keep them in the plan.

## Done

The file exists; every decision from the conversation is in the table; every step has a Done
when; the roadmap or backlog links to it. Report the path in one line and offer `implement-plan`.
