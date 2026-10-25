#!/usr/bin/env bash
# Install this repo's skills into Claude Code. Installs skills only: no CLAUDE.md, hooks or settings.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"

usage() {
  cat <<EOF
Usage: ./install.sh [options] [skill ...]

Copies skills into ~/.claude/skills (all projects), or into a project's .claude/skills.
With no skill names, installs every skill.

Options:
  -p, --project DIR  install into DIR/.claude/skills instead of ~/.claude/skills
  -l, --link         symlink instead of copy, so a git pull here updates the skills
  -f, --force        replace skills that are already installed
      --list         list the available skills and exit
  -h, --help         show this help

Examples:
  ./install.sh                       # every skill, for all projects
  ./install.sh grill write-plan      # two skills, for all projects
  ./install.sh -p ~/code/my-app      # every skill, for one project
EOF
}

available() {
  for dir in "$repo"/skills/*/; do
    [ -f "$dir/SKILL.md" ] && basename "$dir"
  done
}

target="$HOME/.claude/skills"
mode=copy
force=false
skills=()

while [ $# -gt 0 ]; do
  case "$1" in
    -p|--project)
      [ $# -ge 2 ] || { echo "error: $1 needs a directory" >&2; exit 2; }
      [ -d "$2" ] || { echo "error: $2 is not a directory" >&2; exit 2; }
      target="$(cd "$2" && pwd)/.claude/skills"
      shift 2 ;;
    -l|--link) mode=link; shift ;;
    -f|--force) force=true; shift ;;
    --list) available; exit 0 ;;
    -h|--help) usage; exit 0 ;;
    -*) echo "error: unknown option $1" >&2; usage >&2; exit 2 ;;
    *) skills+=("$1"); shift ;;
  esac
done

if [ ${#skills[@]} -eq 0 ]; then
  while IFS= read -r name; do skills+=("$name"); done < <(available)
fi

# Check every name before changing anything.
for name in "${skills[@]}"; do
  if [ ! -f "$repo/skills/$name/SKILL.md" ]; then
    echo "error: no skill named '$name'. Available:" >&2
    available | sed 's/^/  /' >&2
    exit 2
  fi
done

mkdir -p "$target"
installed=0
skipped=0

for name in "${skills[@]}"; do
  src="$repo/skills/$name"
  dest="$target/$name"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$force" = false ]; then
      echo "skip     $name (already installed; use --force to replace)"
      skipped=$((skipped + 1))
      continue
    fi
    rm -rf "$dest"
  fi
  if [ "$mode" = link ]; then
    ln -s "$src" "$dest"
    echo "linked   $name"
  else
    cp -R "$src" "$dest"
    echo "copied   $name"
  fi
  installed=$((installed + 1))
done

echo
echo "$installed installed, $skipped skipped, in $target"
[ "$installed" -gt 0 ] && echo "Start a new Claude Code session and run /skills to check."
exit 0
