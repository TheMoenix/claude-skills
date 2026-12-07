# claude-skills

Claude Code skills for a plan-first way of working: settle a design by interview, write it into a
plan file, build it one testable step at a time, and keep what was learned in the repo instead of
in memory. Several skills build on [mattpocock/skills](https://github.com/mattpocock/skills); see
[UPSTREAM.md](UPSTREAM.md).

## Install

```sh
git clone <this-repo-url> claude-skills
cd claude-skills
./install.sh                     # every skill, for all projects (~/.claude/skills)
./install.sh grill write-plan    # only some skills
./install.sh -p ~/code/my-app    # for one project (my-app/.claude/skills)
```

The script copies skills and touches nothing else: no `CLAUDE.md`, hooks or settings. It skips a
skill that is already installed; `--force` replaces it. `--link` symlinks instead of copying, so a
`git pull` here updates the installed skills. `./install.sh --help` lists every option.

Check in a new session: `/skills` lists the installed skills.

## Skills

| Skill | What | Loads |
|---|---|---|
| `grill` | Round-by-round interview to settle a design | "grill", stress-test a plan |
| `grill-with-docs` | Alias: `/grill-with-docs` runs `grill` | Only when typed |
| `write-plan` | Settled design → plan file in the repo's style | End of a grill, "write the plan" |
| `implement-plan` | Plan → one step at a time, stop, report, user commits | "implement @plans/X", "continue" |
| `implement-in-one-go` | Plan → a parent session runs each step in a fresh agent, commits it, checks once at the end | "implement @plans/X in one go", "don't stop" |
| `browser-check` | Fresh agent tests a frontend change in a real browser against the project's rules | Called by `implement-plan`, "test it in the browser" |
| `wrap-up` | Update and prune docs so a fresh session can continue | "wrap it up", closing a session |
| `diagnose` | Logs or error → cause → minimal fix or flag | Pasted logs, "broken", "why" |
| `slop-audit` | Verified findings report on a codebase | "audit", "check for slop" |
| `stakeholder-message` | Short plain message for non-technical readers | "message for Sales", "too long" |
| `questionnaire` | Questions for someone else to answer | "questions to ask Finance" |
| `save-to-docs` | Durable facts go into the repo, not memory | "remember", corrections, gotchas |
| `disk-cleanup` | Confirm-first Mac cleanup | Only when typed: `/disk-cleanup` |
| `writing-for-agents` | How to write skills and CLAUDE.md files | Creating or editing a skill |
| `research` | Background research against primary sources, saved as a file | "research this" |
| `wizard` | Bash wizard that walks you through manual setup steps (GitHub or GitLab) | Credentials, CI variables, dashboards |

The normal flow: `grill` → `write-plan` → `implement-plan` (step, test, commit, "continue") →
`wrap-up` → `stakeholder-message`.

## Not installed: my rules and the git guard

These are here as examples; copy what you like by hand.

- `global/CLAUDE.md` — my personal rules for every session (language, discussion vs building,
  production data, code and docs habits). I link it to `~/.claude/CLAUDE.md`.
- `hooks/git-guard.sh` + `git-rules.md` — a `PreToolUse` hook on Bash. On the first `git` command
  of a session it adds the git rules to the context. Commits and pushes go through with no prompt on
  feature branches and are blocked on `main`, `dev` and `prod`; it asks you before any command that
  rewrites or discards work, force pushes, or deploys. Needs `jq`. To use it, add this to the
  `PreToolUse` list in `~/.claude/settings.json`:

  ```json
  {
    "matcher": "Bash",
    "hooks": [
      { "type": "command", "command": "<path-to-repo>/hooks/git-guard.sh", "timeout": 10 }
    ]
  }
  ```

## Where a rule lives

| Home | Loads | Use for |
|---|---|---|
| A **skill** | When its description matches what is happening | Procedures with a clear start, and rules that only matter during one activity (design defaults in `grill`, step size in `write-plan`) |
| A **hook** | When a tool is about to run a matching command | Rules tied to a command, like the git guard |
| `CLAUDE.md` | Every session, always | Rules with no command or task to hang on |

A hook can't start a skill; it can add text to the context (what loading a skill does) or stop
a command and ask. For git, the second part matters most: a rule in context can still be missed,
but the hook's question can't.

## Writing a skill

Follow the `writing-for-agents` skill. Keep descriptions short and trigger-first, bodies under
about 80 lines, and push reference material into a sibling file.

## Licence

MIT, see [LICENSE](LICENSE). Files copied from mattpocock/skills keep their original MIT notice,
which is included in the same file.
