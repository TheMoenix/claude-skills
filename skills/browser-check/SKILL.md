---
name: browser-check
description: Test a frontend change end to end in a real browser with a fresh agent, against the original request and the project's rules. Use when a change touches what users see, or the user asks for a browser test.
---

<!-- Local skill. See UPSTREAM.md. -->

Run this in the main session, because the fresh agent knows only what you gather here.

## Steps

1. Once the repo's checks pass, start the app against a local or dev environment, and confirm it
   answers before going on. Never use prod. Use the real environment when the change is there, and
   fake only what can't be reached, plus failure cases. A repo's own `CLAUDE.md` says where the app
   runs, how to log in and what is safe to press.
2. Start one fresh agent (`general-purpose`, not a fork). Give it this brief:
   - **Goal:** use the Playwright plugin to test the change as a user would, and find bugs and
     breaks of the project's rules. It reports findings and leaves the code unchanged.
   - **Original context:** the user's request in their own words, the changed files, and the plan
     path and step number if there is a plan.
   - **Rules:** the path of everything that governs the frontend: `CLAUDE.md` / `AGENTS.md` at the
     repo root and in frontend folders, the docs they point to, and any matching skill such as
     `react-antd-standards`. Name the sections that apply, not whole long documents. It reads these
     itself and checks every rule against what it sees.
   - **Access:** the URL and how to log in.
   - **Limits:** what it may press, and what it must not. It stops and asks if it would need to
     create or change data the brief doesn't cover.
   - **Time:** a limit, 6 minutes for one screen unless the brief says otherwise. It stops and
     reports if blocked for 1 minute, and does not work around the block.
   - **Progress:** a one-line message to `main` after each stage. Pass these on to the user.
   - **Report:** for each finding, what is wrong, where, the rule it breaks (if any), and the steps
     to reproduce it.

   Leave your own view of the work out of the brief, so its eyes stay fresh.
3. Check each finding against the code. Fix the real ones and re-run the repo's checks. Check each
   fix in the browser too, or say it wasn't re-tested.

## Done

Every finding is fixed or reported to the user, along with what you did not fix and why. If the app
cannot run or log in, the check did not run: say so and why.
