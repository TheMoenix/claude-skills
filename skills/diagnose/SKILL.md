---
name: diagnose
description: Find the cause of a bug, error, failed build or slow path, and propose the minimal fix. Use when the user pastes logs, a stack trace or an error, says something is broken, failing, throwing or slow, or asks "why".
---

<!-- Fast path is local. The full upstream method (mattpocock/skills diagnosing-bugs) is
     FEEDBACK-LOOP.md, used for hard cases. See UPSTREAM.md. -->

Find the cause from evidence first; build a repro only when the evidence runs out.

## 1. Read the evidence

Start from what the user gave: pod logs, stack trace, build output, a screenshot. Find the first
real error (not the noise after it) and trace it to code: file, line, the input that reached it.
Check recent changes in that area (`git log -p` on the file). Quote only the lines that carry the
signal, with every secret replaced by `<REDACTED>`.

## 2. Name the cause

State the cause with its evidence: the log line and the code line that explain each other. When
two or three causes fit, rank them, say what would tell them apart, and check the cheap ones
yourself.

**Hard case** — the cause is still unclear after reading the evidence, the bug is intermittent,
the evidence contradicts itself, or it is a performance regression: read
[FEEDBACK-LOOP.md](FEEDBACK-LOOP.md) and follow it in full, from Phase 1 (a **tight**, **red**
loop) through Phase 6 (cleanup). For Phase 5, apply the regression-test rule from step 3 below.

## 3. Fix, or flag

Follow what the user asked:

- **"Flag it" / "don't fix"** — report and stop.
- **Production problem** — read only. Propose the fix as a change for the user to review and deploy.
- **Otherwise** — apply the smallest fix that removes the cause. Re-run what failed (the build,
  the loop, the request) and show it passing.

Add a regression test only when the broken rule is one someone could break again without noticing.

## Report

```
**Cause** — one or two sentences, plain words.
**Evidence** — the log line(s) and file:line.
**Fix** — what changed (or the proposed change), and how it was verified.
**Also noticed** — related problems, flagged, not fixed.
```
