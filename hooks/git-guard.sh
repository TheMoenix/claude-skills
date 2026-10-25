#!/usr/bin/env bash
# PreToolUse hook on Bash.
# - Any git command: add git-rules.md to the context, once per session.
# - Commands that commit, push, rewrite or discard work, or deploy: ask the user to confirm.
# Register in ~/.claude/settings.json (see README.md, Install). Needs jq.
set -u

input=$(cat)
cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$cmd" ] && exit 0
session=$(printf '%s' "$input" | jq -r '.session_id // "none"' 2>/dev/null)

dir="$(cd "$(dirname "$0")" && pwd)"
start='(^|[;&|({`]|\$\(|[[:space:]])'
git="${start}git([[:space:]]+-[Cc][[:space:]]+[^[:space:]]+)*[[:space:]]+"

git_write="${git}(add|commit|push|tag|merge|rebase|cherry-pick|revert|am|restore|reset|clean[[:space:]]+-[a-zA-Z]*f|stash[[:space:]]+(drop|clear)|branch[[:space:]]+-D|checkout[[:space:]]+(--|\.))([[:space:]]|$)"
deploy="${start}(\./)?(publish_[a-z_]+|npm[[:space:]]+publish|kubectl[[:space:]]+(apply|create|delete|scale|rollout|patch|edit|set|replace)|helm[[:space:]]+(install|upgrade|uninstall|rollback)|glab[[:space:]]+mr[[:space:]]+merge|gh[[:space:]]+pr[[:space:]]+merge)([[:space:]]|$)"

reason=""
if printf '%s' "$cmd" | grep -Eq "$deploy"; then
  reason="Deploy or release command. Deploying is the user's call."
elif printf '%s' "$cmd" | grep -Eq "$git_write"; then
  reason="Git command that commits, pushes, rewrites or discards work. The user makes commits."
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
  jq -n --arg r "$reason" --arg c "$context" '{hookSpecificOutput:
    ({hookEventName:"PreToolUse", permissionDecision:"ask", permissionDecisionReason:$r}
     + (if $c == "" then {} else {additionalContext:$c} end))}'
  exit 0
fi

[ -z "$context" ] && exit 0
jq -n --arg c "$context" '{hookSpecificOutput:{hookEventName:"PreToolUse",additionalContext:$c},suppressOutput:true}'
