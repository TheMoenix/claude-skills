# GitLab helpers for a wizard (local addition; template.sh stays verbatim).
# Paste this block just below the STAGES marker of the copied template.sh, and use
# set_gitlab_var in place of set_secret / set_var.
#
# GITLAB_VARS_URL: the project's Settings → CI/CD → Variables page, set once in the first stage,
# e.g. GITLAB_VARS_URL="https://gitlab.com/<group>/<repo>/-/settings/ci_cd#js-cicd-variables-settings"

# set_gitlab_var NAME VALUE [masked|plain] sets a GitLab CI/CD project variable with glab.
# Without a ready glab it walks the human through the UI instead, and records it in the summary.
set_gitlab_var() {
  local name="$1" value="$2" kind="${3:-masked}" flags=()
  [ "$kind" = "masked" ] && flags+=(--masked)
  if command -v glab >/dev/null 2>&1 && glab auth status >/dev/null 2>&1; then
    if glab variable set "$name" --value "$value" "${flags[@]}" >/dev/null 2>&1; then
      [ "$kind" = "masked" ] && WRITTEN_SECRET+=("$name")
      printf '  %s✓ set%s GitLab variable %s\n' "$GREEN" "$RESET" "$name"
      return
    fi
  fi
  if [ -n "${GITLAB_VARS_URL:-}" ]; then
    open_url "$GITLAB_VARS_URL"
    step "Add variable → Key: $name → paste the value$( [ "$kind" = "masked" ] && printf ' → tick "Mask variable"')"
    if [ "$kind" = "masked" ]; then
      note "The value is the one you just entered for $name."
    else
      note "Value: $value"
    fi
    if confirm "Added $name in GitLab?"; then
      printf '  %s✓ set%s GitLab variable %s (by hand)\n' "$GREEN" "$RESET" "$name"
      return
    fi
  fi
  SKIPPED+=("GitLab variable $name (Settings → CI/CD → Variables)")
  warn "skipped GitLab variable $name; add it later"
}
