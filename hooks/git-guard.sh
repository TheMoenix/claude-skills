#!/usr/bin/env bash
# PreToolUse hook on Bash.
# - Any git command: add git-rules.md to the context, once per session.
# - git add / commit / push: blocked on main, dev and prod; allowed with no prompt on other branches.
# - Other commands that rewrite or discard work, force pushes, and deploys: ask the user to confirm.
# Register in ~/.claude/settings.json (see README.md, Install). Needs jq.
set -u

input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$cmd" ] && exit 0
session=$(printf '%s' "$input" | jq -r '.session_id // "none"' 2>/dev/null)

dir="$(cd "$(dirname "$0")" && pwd)"
start='(^|[;&|({`]|\$\(|[[:space:]])'
git="${start}git([[:space:]]+-[Cc][[:space:]]+[^[:space:]]+)*[[:space:]]+"

git_write="${git}(tag|merge|rebase|cherry-pick|revert|am|restore|reset|clean[[:space:]]+-[a-zA-Z]*f|stash[[:space:]]+(drop|clear)|branch[[:space:]]+-D|checkout[[:space:]]+(--|\.))([[:space:]]|$)"
git_save="${git}(add|commit|push)([[:space:]]|$)"
force_push="${git}push([[:space:]].*)?[[:space:]](-f|--force[a-z-]*)([[:space:]]|$)"
protected='main|dev|prod'

# The branch the command runs on: the folder of `git -C <dir>`, else of a leading `cd <dir>`,
# else the session's folder. Prints nothing when it can't tell (detached HEAD, not a repo).
branch_of() {
  local d n
  # Two folders in one command (cd a && … && cd b): don't guess, let the user confirm.
  n=$(printf '%s' "$cmd" | grep -Eo '(^|[;&|[:space:]])cd[[:space:]]|git[[:space:]]+-C[[:space:]]' | wc -l)
  [ "$n" -gt 1 ] && return
  d=$(printf '%s' "$cmd" | sed -nE 's/.*git[[:space:]]+-C[[:space:]]+([^[:space:];&|]+).*/\1/p' | head -1)
  [ -z "$d" ] && d=$(printf '%s' "$cmd" | sed -nE 's/^[[:space:]]*cd[[:space:]]+([^[:space:];&|]+).*/\1/p')
  [ -z "$d" ] && d=$(printf '%s' "$input" | jq -r '.cwd // empty' 2>/dev/null)
  d="${d/#\~/$HOME}"; d="${d%\"}"; d="${d#\"}"; d="${d%\'}"; d="${d#\'}"
  case "$d" in /*) ;; *) d="$(printf '%s' "$input" | jq -r '.cwd // "."' 2>/dev/null)/$d" ;; esac
  git -C "$d" branch --show-current 2>/dev/null
}

deploy="${start}(\./)?(publish_[a-z_]+|npm[[:space:]]+publish|kubectl[[:space:]]+(apply|create|delete|scale|rollout|patch|edit|set|replace)|helm[[:space:]]+(install|upgrade|uninstall|rollback)|glab[[:space:]]+mr[[:space:]]+merge|gh[[:space:]]+pr[[:space:]]+merge)([[:space:]]|$)"

reason=""
decision="ask"
if printf '%s' "$cmd" | grep -Eq "$deploy"; then
  reason="Deploy or release command. Deploying is the user's call."
elif printf '%s' "$cmd" | grep -Eq "$git_write"; then
  reason="Git command that rewrites or discards work."
elif printf '%s' "$cmd" | grep -Eq "$force_push"; then
  reason="Force push."
elif printf '%s' "$cmd" | grep -Eq "$git_save"; then
  branch=$(branch_of)
  if printf '%s' "$cmd" | grep -Eq "${git}push([[:space:]].*)?[[:space:]:/]($protected)([[:space:]]|$)"; then
    decision="deny"; reason="Push to main, dev or prod. Only the user does that."
  elif [ -z "$branch" ]; then
    reason="Git command that commits or pushes, on a branch the guard can't tell."
  elif printf '%s' "$branch" | grep -Eqx "$protected"; then
    if printf '%s' "$cmd" | grep -Eq "${git}(commit|push)([[:space:]]|$)"; then
      decision="deny"; reason="Commit or push on $branch. Only the user does that: leave the change in the working tree."
    else
      decision="allow"; reason="Staging only."
    fi
  else
    decision="allow"; reason="Commit or push on feature branch $branch."
  fi
fi

context=""
marker="${TMPDIR:-/tmp}/claude-git-rules-${session}"
if [ -n "$reason" ] || printf '%s' "$cmd" | grep -Eq "$git"; then
  if [ ! -e "$marker" ]; then
    context=$(cat "$dir/git-rules.md")
    : > "$marker"
  fi
fi

if [ -n "$reason" ]; then
  jq -n --arg r "$reason" --arg c "$context" --arg d "$decision" '{hookSpecificOutput:
    ({hookEventName:"PreToolUse", permissionDecision:$d, permissionDecisionReason:$r}
     + (if $c == "" then {} else {additionalContext:$c} end))}'
  exit 0
fi

[ -z "$context" ] && exit 0
jq -n --arg c "$context" '{hookSpecificOutput:{hookEventName:"PreToolUse",additionalContext:$c},suppressOutput:true}'
