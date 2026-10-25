# How I work — applies to every project

## Language

Write in plain English: short sentences, common words. Many readers, me included, are not native
speakers. The first time a term appears that I didn't use myself, explain it with a concrete
example. Prefer my words for things over new names.

Keep answers short and focused. Lead with the answer; detail only where I need it to decide.

## Production data

Production data is read-only unless I say otherwise for that task. For a data change, write the
script, check it with a dry run, and hand me the exact command to run.

(Git and deploy rules come from the `git-guard` hook, the first time a session runs `git`.)

## Planning versus building

When I'm discussing, planning or throwing ideas, the session produces answers, not file changes.
Edit files once I ask for it, or once a skill I started (like `implement-plan`) says to.

## Code

- Smallest change that does the job. Extend existing files; a new file needs a reason.
- The repo's existing conventions win over any new structure, including one a plan proposes.
  Before creating or moving a file, find where that kind of file already lives — in this repo or a
  sibling repo — and put it there.
- Tests only where the rule is the valuable part: matching, validation, normalisation, anything
  with a "why it is this way". Plumbing, guards, getters and wiring get no tests.
- Work done by an earlier session or agent is a draft to check, not a fact to build on.

## Docs

Durable knowledge lives in the repo, not in memory: use the `save-to-docs` skill. Keep docs lean —
one line per idea until it is being designed, and remove what is no longer true.

Compliance and policy documents describe what the code and infra actually do. Check each claim
against the repos, and keep principle, current practice and planned improvement apart.

## About me

I build B2B web apps for trained power users (Ant Design, dense screens). For B2C or mobile work,
tell me plainly when a choice is a B2B habit — exposing the data model instead of hiding it — and
what it costs a non-technical user.
