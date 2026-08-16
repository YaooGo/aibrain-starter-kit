#!/usr/bin/env bash
set -euo pipefail

strict=0
if [[ "${1:-}" == "--strict" ]]; then
  strict=1
  shift
fi

vault_root="${1:-vault-template}"
if [[ ! -d "$vault_root" ]]; then
  printf 'ERROR: Vault directory does not exist: %s\n' "$vault_root" >&2
  exit 1
fi

required_dirs=(
  00-Inbox
  1-Projects
  2-Areas
  2-Areas/People
  3-Resources
  4-Archives
  raw
  raw/archive
  wiki
  Weekly-Review
  skills
  config
  examples
)
required_files=(
  CLAUDE.md
  AGENTS.md
  PROJECT_CLAUDE_TEMPLATE.md
  config/USER_PROFILE.example.md
  config/LOCAL_PATHS.example.md
  wiki/hot.md
  wiki/index.md
  skills/think.md
  skills/create-skill.md
  skills/daily-autopilot.md
  skills/weekly-audit.md
)

errors=0
for path in "${required_dirs[@]}"; do
  if [[ ! -d "$vault_root/$path" ]]; then
    printf 'MISSING DIRECTORY: %s\n' "$path"
    errors=$((errors + 1))
  fi
done
for path in "${required_files[@]}"; do
  if [[ ! -f "$vault_root/$path" ]]; then
    printf 'MISSING FILE: %s\n' "$path"
    errors=$((errors + 1))
  fi
done

profile="$vault_root/config/USER_PROFILE.md"
if [[ ! -e "$profile" ]]; then
  printf 'NOTICE: config/USER_PROFILE.md is not present; the Vault is not personalized yet.\n'
  if [[ "$strict" -eq 1 ]]; then
    errors=$((errors + 1))
  fi
elif grep -nE '<(fill in|the |how |a meaningful|name>|one concrete|technical|what context)' "$profile" >/dev/null; then
  printf 'NOTICE: config/USER_PROFILE.md still contains template placeholders.\n'
  if [[ "$strict" -eq 1 ]]; then
    errors=$((errors + 1))
  fi
else
  printf 'OK: config/USER_PROFILE.md has no known template placeholders.\n'
fi

if [[ "$errors" -gt 0 ]]; then
  printf 'CONFIG CHECK FAILED: %d issue(s).\n' "$errors" >&2
  exit 1
fi
printf 'CONFIG CHECK PASSED: required AIbrain structure is present.\n'
