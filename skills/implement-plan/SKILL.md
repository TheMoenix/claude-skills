---
name: implement-plan
description: Carry out a plan file one step at a time, stopping after each step for the user to test and commit. Use when the user points at a plan ("implement @plans/X.md", "start step 3") or says "continue" or "committed, continue" during a plan.
---

<!-- Local skill. Replaces mattpocock/skills implement / implement-spec. See UPSTREAM.md. -->

Carry out the plan the user points at, one step at a time. The user tests each step by hand and
makes the commit.

## Start

1. Read the plan in full, plus what it links to (roadmap, glossary, prior art).
2. Find the first step not marked done. Run `git status` in each repo the step touches: work left
   uncommitted from the previous step is the user's to commit, so mention it before starting.
3. Work on the plan's **feature branch**, named after the plan file (`plans/billing-export.md` →
   `billing-export`). In each repo the plan touches:
   - Branch exists: switch to it.
   - Branch missing: `git fetch origin`, then
     `git switch -c <branch> --no-track origin/<default branch>`, so it starts from the latest main.
     `--no-track` matters: without it the branch tracks `origin/main`, and a plain `git push` goes
     straight to `main`. The first push is `git push -u origin <branch>`; say so in the first
     report.
   - Branch exists but `git branch -vv` shows it tracking the default branch: tell the user, and
     suggest `git branch --unset-upstream <branch>` before they push.
   - Uncommitted work in the tree: stop and ask before switching.
4. Take the **cadence** from how the user asked:
   - Default: **stop after each step**.
   - "In one go", "don't stop": work through every step, then report once, step by step.
   A cadence holds for this plan only. A plan that splits work into deploy-gated MRs still gets all
   its code written; the deploy order goes in the report.

## Each step

- First, run `git branch --show-current` in each repo the step touches and confirm it is the
  plan's feature branch. On any other branch, switch back (Start, item 3) before changing a file.
  A repo new to this plan gets its branch the same way.
- Do exactly what the step says. Where the plan turns out wrong or incomplete, take the smallest
  reasonable choice, record it as a deviation, and keep going. Stop and ask only when the choice
  would change a decision in the plan's table.
- Run the checks the repo has (typecheck, build, lint, tests for the files touched) and fix what
  breaks.
- If the step changed anything the user sees in the browser, run the `browser-check` skill.
- Update the plan file: mark the step done, and record deviations where the plan keeps decisions
  (for example "revised mid-build" in the Decisions table).
- Data migrations: write the script, check it with a dry run, and give the user the exact command.

## Step report

End every step with this report, short:

```
**Done** — what changed, with file links.
**Flags / findings / deviations** — anything surprising, anything that differs from the plan.
**Verified** — the commands you ran and their real results, plus the browser check if it applied.
**How to test** — what to do in the running app (or the command to run when nothing is
clickable), in a few lines.
**Next** — the next step and what it covers.
**Commit message** — one line.
```

Then stop until the user says to continue.

## Done

Every step is marked done in the plan and the last report is given. Offer `wrap-up`.
