---
name: browser-check
description: Test a frontend change end to end in a real browser with a fresh agent, against the original request and the project's rules. Use when a change touches what users see, or the user asks for a browser test.
---

<!-- Local skill. See UPSTREAM.md. -->

Run this in the main session, because the fresh agent knows only what you gather here.

## Steps

1. Once the repo's checks pass, start the app against a local or dev environment.
2. Start one fresh agent (`general-purpose`, not a fork). Give it this brief:
   - **Goal:** use the Playwright plugin to test the change as a user would, and find bugs and
     breaks of the project's rules. It reports findings and leaves the code unchanged.
   - **Original context:** the user's request in their own words, the changed files, and the plan
     path and step number if there is a plan.
   - **Rules:** the path of everything that governs the frontend: `CLAUDE.md` / `AGENTS.md` at the
     repo root and in frontend folders, the docs they point to, and any matching skill such as
     `react-antd-standards`. It reads these itself and checks every rule against what it sees.
   - **Access:** the URL and how to log in.
   - **Report:** for each finding, what is wrong, where, the rule it breaks (if any), and the steps
     to reproduce it.

   Leave your own view of the work out of the brief, so its eyes stay fresh.
3. Check each finding against the code. Fix the real ones and re-run the repo's checks.

## Done

Every finding is fixed or reported to the user, along with what you did not fix and why. If the app
cannot run or log in, the check did not run: say so and why.
