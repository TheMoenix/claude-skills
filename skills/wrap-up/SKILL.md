---
name: wrap-up
description: Close out a piece of work so a fresh session can pick up from the repo alone — update plans, roadmap, backlog and CLAUDE.md, archive what shipped, prune what is stale. Use when the user says "wrap it up", "update the docs", or that they will close the session or start fresh.
---

<!-- Local skill. Takes the hand-off rules of mattpocock/skills handoff, but writes the
     hand-off into the repo instead of $TMPDIR. See UPSTREAM.md. -->

Make the repo's docs tell the truth about the work just done, so the next session needs nothing
from this conversation.

## 1. List what this work touched

From the conversation and `git status` / `git diff` in each repo: the plan file, roadmap, backlog,
`CLAUDE.md` / `AGENTS.md`, glossary or `CONTEXT.md`, README, and any doc that names something that
changed. Done when every doc that mentions the changed area is on the list.

## 2. Update each one

- **Plan:** status (step reached, or shipped with date), deviations recorded where the plan keeps
  decisions.
- **Roadmap / backlog:** move the item's status; add follow-ups found during the work as one-line
  entries.
- **`CLAUDE.md`:** rules and gotchas a future agent must follow, learned this session. Remove lines
  this work made untrue.
- **Shipped plans:** move them where the repo archives (for example `archive/plans/` with a row in
  its README). Everything a future stage needs from them goes into the roadmap or `CLAUDE.md`
  first; the archive is history, not instructions.
- **Prune:** delete or shorten what is stale, duplicated, or only useful to this conversation.
  A shorter doc that is true beats a longer one that is partly true.

Match each file's existing style. Done when no doc on the list contradicts the code.

## 3. Hand-off

If work remains, the plan or roadmap states where it stops and what comes next, in a few lines.
That is the hand-off; no separate file. As in upstream `handoff`:

- Point to what already holds the detail (plan, commits, diffs, MRs) by path or link; don't
  copy it.
- Name the skills the next session should start with (for example `implement-plan` on step 4).
- Redact secrets, tokens and personal data.

## 4. Report

List the files changed, one line each, and a one-line commit message. If the work changes
something for non-technical people, offer a message for them with `stakeholder-message`.
