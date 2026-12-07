---
name: implement-in-one-go
description: Carry out a whole plan file from a parent session that gives each step its own fresh agent, commits each step, and reports once. Use when the user asks to implement a plan "in one go", "all steps", or "don't stop".
---

<!-- Local skill. The batch cadence of implement-plan, with one fresh context per step. See UPSTREAM.md. -->

This session is the **parent**: it coordinates and commits, and writes no code itself. Each step
runs in its own fresh agent that follows [implement-plan](../implement-plan/SKILL.md) for that one
step, so every step starts with a clean context. The parent keeps its own context small: the plan,
the step reports, `git diff --stat`. Starting this skill is the user's go-ahead to commit and push
on the plan's feature branch.

## Start

1. Read the plan in full, plus what it links to.
2. Do implement-plan's **Start**, item 3: the plan's feature branch in each repo the plan touches.
   Uncommitted work in the tree stops the run before it begins.
3. Make the **run order**: the open steps in plan order, grouped into **waves**. Steps go in one wave
   when neither needs the other's result and they touch different files. Most plans are one step
   per wave; steps in different repos are the usual parallel case. Show the waves in one line each
   and go on.

## Each wave

1. Start one fresh agent per step (`general-purpose`, not a fork), all steps of the wave in one
   message so they run in parallel. Two steps in the same repo run with `isolation: "worktree"`.
   Brief each one:
   - **Goal:** carry out step N of `<plan path>`, following `implement-plan` (read
     `~/.claude/skills/implement-plan/SKILL.md`) for this step only.
   - **Branch:** the repos and branch it works on. A worktree agent commits its step on its own
     worktree branch; any other agent leaves its work uncommitted.
   - **Browser:** skip `browser-check`; list the screens the step changed instead.
   - **Plan file:** leave it to the parent; report the deviations instead.
   - **Stop points:** at one (below), stop and report it. Never wait for an answer.
   - **Report:** implement-plan's step report, plus the screens changed and the deviations.
2. When each agent returns, read its report and `git diff --stat`. Check the changed files fit the
   step and its checks passed.
3. Mark each step done in the plan, with its deviations, and commit it with its commit message (merge
   a worktree branch into the plan branch first), one commit per step.
4. A stop point in any report ends the run after this wave is committed: ask the user, then start a
   fresh agent for that step with the answer.

## Stop points

Steps take the smallest reasonable choice for small surprises and record it as a deviation. They
stop only at:

- A choice that would change a decision in the plan's Decisions table.
- A check that still fails after a real attempt to fix it.
- Something only the user can do: a deploy, a merged MR in another repo, a device, a login, a
  production command.
- A step the plan marks as a stop (for example "🛑 test on the phone").

## Finish

1. One fresh agent runs every check the repo has (typecheck, build, lint, all tests), fixes what
   breaks, and reports. Commit its fixes.
2. If any step changed what users see, run the `browser-check` skill from this session, once, for
   every changed screen. Fixes go to a fresh agent; commit them.
3. Push the plan branch in each repo (`git push -u origin <branch>` the first time).

The run is done when every step is committed and marked done in the plan, the full checks pass, the
browser check ran or the report says why not, and the branches are pushed.

## Report

```
**Done** — one line per step: step number, commit, what changed.
**Flags / findings / deviations** — anything surprising, anything that differs from the plan.
**Verified** — the full checks and their real results, plus the browser check.
**How to test** — one script for the whole plan, in the order a user would click through it.
**Next** — the stop point that ended the run, or "plan done" and an offer to run `wrap-up`.
```
