---
name: disk-cleanup
description: Free disk space on a Mac, confirm-first, with keep rules.
disable-model-invocation: true
---

List everything you plan to remove, with sizes, in numbered batches. Delete nothing until the user
confirms a batch by number.

## Keep rules

- **Keep** developer tooling: Xcode, Android Studio, simulators, emulators, SDKs.
- **Browser caches** may be wiped entirely. Logins and cookies live outside `~/Library/Caches` and
  must stay.
- **Unused repo** = no commit by the user (author matching `git config user.email`) in the last
  90 days; repos they only pull count as unused. From those, remove only `node_modules`.
- **VS Code `workspaceStorage`:** keep entries for folders that still exist and were touched in the
  last 3 months; drop the rest.
- **Docker:** named volumes often hold local databases and can show 0 links when their containers
  are removed. Prune with plain `docker system prune` / `docker image prune`; volumes stay.

## Report

Free space before and after, and what was removed per batch.
