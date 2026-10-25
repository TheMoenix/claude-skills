---
name: save-to-docs
description: Save a durable fact, decision, rule or correction into the right file in the repo instead of memory. Use when the user says "remember", "note this", "keep in mind", "from now on", corrects how something should be done, or when you learn a gotcha the next session would otherwise rediscover.
---

The repo is the memory: whoever opens it next, a teammate or a fresh session, gets the knowledge.

## What is worth saving

Something a future session would get wrong without it: a convention, a decision and its reason, a
gotcha, a correction from the user, where something lives. Skip what the code, config or git
history already shows, and state that only matters to this conversation.

## Where it goes

| Kind | File |
|---|---|
| A rule an agent must follow in this repo | the repo's `CLAUDE.md` (or `AGENTS.md`) |
| What a domain term means | the repo's glossary (`GLOSSARY.md`, `CONTEXT.md`) |
| A design decision and its why | the plan's Decisions table, or the roadmap |
| Status, next steps, a follow-up | the plan, roadmap or backlog |
| A raw idea | the backlog or ideas file, one line |
| How the user works in every project | `~/.claude/CLAUDE.md` — propose the line; write it only when the user agrees |
| A fact about another repo | that repo's file, by the same table |

Use the file the repo already has for that kind of thing; create a new file only when none fits,
and say so.

## How to write it

One or two lines, in the file's style, next to related content. Add the **why** when the rule
would look arbitrary without it. If an existing line says the opposite, replace it rather than
adding a second one.

During a discussion-only session, propose the line and the file instead of writing.

Say in one line what you saved and where.
