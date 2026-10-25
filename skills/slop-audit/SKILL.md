---
name: slop-audit
description: Audit a repo or folder for slop, dead code, bugs, security and performance problems, and work earlier agents overdid, then report verified findings by severity. Use when the user asks to audit, scan or check a codebase for slop, quality or problems.
---

Produce a report the user can act on. This skill reports; it changes no code.

## 1. Scope

The repo, folder or branch the user named; otherwise the whole repo. Read `CLAUDE.md`, the
README and any plan or roadmap first: they say what the code is meant to do, and the gap between
that and the code is often the finding.

## 2. Look

For a large codebase, split the areas below across parallel sub-agents.

- **Slop** — code that does more than the task needed: abstractions with one caller, options and
  config nobody sets, speculative features, defensive checks for impossible states, long comments
  restating the code, copied blocks.
- **Dead code** — unused files, exports, routes, env vars, dependencies, feature flags.
- **Bugs** — wrong conditions, unhandled errors and empty results, race conditions, wrong
  time zones and dates, money rounding.
- **Security** — missing auth or permission checks, request data in SQL or HTML, secrets in code
  or logs, webhooks without signature checks, failing open.
- **Performance** — queries in loops, missing indexes for real queries, unbounded lists, repeated
  remote calls.
- **Docs drift** — docs and `CLAUDE.md` describing code that no longer exists or works differently.

## 3. Verify

Open the code behind every candidate and confirm it. Keep only findings you can point to; drop
the "might be" ones or list them separately as questions.

## 4. Report

One row per finding: severity (high / medium / low), area, file:line, what is wrong in plain
words, suggested fix and its size (S / M / L). Group by severity, high first, with a few lines of
summary at the top. Publish it as an Artifact page when that tool is available; otherwise write
`audit-<YYYY-MM-DD>.md` at the repo root.

Done when every finding is verified and placed. Offer to plan the high-severity items with
`write-plan` and to add the rest to the backlog as one-liners.
