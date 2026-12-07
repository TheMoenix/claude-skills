# Upstream sources

Several skills here are built on [mattpocock/skills](https://github.com/mattpocock/skills),
as installed on 2026-10-12 (versions from `~/.agents/.skill-lock.json`). The rule: **upstream text
is kept word for word** in its own section or file, and local changes sit in a separate,
labelled section, so the original behaviour is preserved and each change is visible.

When upstream changes, compare the new text with the files marked *verbatim* below and copy it
over; the local sections stay as they are. Upstream is MIT-licensed; its notice is in [LICENSE](LICENSE).

## grill

| Upstream | Path | Version | Kept |
|---|---|---|---|
| grilling | `skills/productivity/grilling/SKILL.md` | `28aceb4c95` | Verbatim, as the "Grilling" section of `SKILL.md` |
| domain-modeling | `skills/engineering/domain-modeling/SKILL.md` | `ea30ee454b` | Verbatim as `DOMAIN-MODELING.md`, plus one note at the top |
| domain-modeling formats | `GLOSSARY-FORMAT.md`, `ADR-FORMAT.md` | `ea30ee454b` | Verbatim, plus one note in GLOSSARY-FORMAT |
| grill-with-docs | `skills/engineering/grill-with-docs/SKILL.md` | `eedaf2562c` | Its whole job ("run grilling and domain-modeling together") is the first paragraph of `SKILL.md` |
| grill-me | `skills/productivity/grill-me/SKILL.md` | `3df14e2d3a` | Alias of grilling; covered by the description |

Differences, all in "How this user works" or the notes:

| Change | Why (evidence from past sessions) |
|---|---|
| One skill instead of three, model-invoked | `/grill-with-docs` typed at the end of a message didn't run: it was user-invoked only, so the model fell back to grilling without domain-modeling (sessions on 2026-10-07 and 2026-10-08) |
| Domain modeling always runs | grill-with-docs was the most-used way in; grilling alone was rare |
| `CONTEXT.md` accepted as the glossary | The older upstream version used `CONTEXT.md`; some repos have one, others have `GLOSSARY.md` |
| Plain words, an example per option | "I don't understand" in about 8 grill sessions; "please use easier terms" (2026-09-17) |
| `Q1: a, Q2: as suggested` answer format; "I don't understand" → ask again simpler | How the user actually answers |
| **Assumed** list for low-stakes defaults | Long runs of "as suggested" (Q5–Q21 in one session); still listed, so nothing is silently assumed |
| Prior art and design defaults | Repeated decisions: delete old attempts first, one automated path, flag legacy data |
| Ends by calling `write-plan` | Nearly every grill ended with "write this into the plans folder in the same style" |

## diagnose

| Upstream | Path | Version | Kept |
|---|---|---|---|
| diagnosing-bugs | `skills/engineering/diagnosing-bugs/SKILL.md` | `5fdd6cc533` | Verbatim as `FEEDBACK-LOOP.md`; `scripts/hitl-loop.template.sh` verbatim |

Local: a fast path first (read the pasted logs → cause → minimal fix or flag only), and the full
upstream method for hard cases. Why: the upstream skill never fired, even on pasted pod logs and
failed builds, and its "no hypothesis without a loop" rule clashed with "quick + minimal fix" and
"flag the error but don't fix it".

## questionnaire

| Upstream | Path | Version | Kept |
|---|---|---|---|
| to-questionnaire | `skills/productivity/to-questionnaire/SKILL.md` | `46dfbeeba1` | Body verbatim in `SKILL.md` |

Local, in "How this user works": plain words, an example and options per question, file next to
the plan. Model-invoked. Why: "list the questions for sales / accountants… clear and simple and
expanded with examples".

## wrap-up

From handoff (`skills/productivity/handoff/SKILL.md`, `ce24892bd2`): point instead of copying,
name the skills for the next session, redact secrets. Changed: the hand-off goes into the repo's
plan or roadmap, not `$TMPDIR`. Why: "update all related docs… I will close this session and start
fresh".

## write-plan

From to-spec (`skills/engineering/to-spec/SKILL.md`, `136b965174`): no second interview, use the
glossary's terms, respect ADRs, Goal from the user's view, test behaviour at existing seams with
prior-art tests. Changed: a plan file in the repo's own style instead of an issue tracker; file
paths are allowed (the user's plans use them); steps are vertical slices.

## implement-plan

Replaces implement (`4804b466ab`) and implement-spec (`0cfefc751d`). Kept: run the repo's checks
regularly. Dropped by choice: committing (the user commits), the `tdd` and `code-review` calls,
issue trackers and integration branches.

## writing-for-agents, research, wizard

Copied so nothing depends on `~/.agents`. A source note was added under the frontmatter of each.

| Upstream | Path | Version | Kept |
|---|---|---|---|
| writing-for-agents | `skills/productivity/writing-for-agents/` | `ad2925850e` | Verbatim (`SKILL.md`, `SKILL-MECHANICS.md`) |
| research | `skills/engineering/research/` | `0a6796c566` | Verbatim |
| wizard | `skills/engineering/wizard/` | `e396d3ba97` | Verbatim (`SKILL.md`, `template.sh`) |

wizard, local: a "How this user works" section and `gitlab-helpers.sh`
(`set_gitlab_var`), because the user's repos are on GitLab and the template only writes GitHub
secrets. `template.sh` itself is unchanged; the helpers go below its STAGES marker, where the
upstream skill allows edits.

## Not taken from upstream

`browser-check`, `implement-in-one-go`, `slop-audit`, `stakeholder-message`, `save-to-docs` and `disk-cleanup` are local.
