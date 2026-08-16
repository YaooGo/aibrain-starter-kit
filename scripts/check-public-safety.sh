#!/usr/bin/env bash
set -euo pipefail

root="${1:-.}"
if [[ ! -d "$root" ]]; then
  printf 'ERROR: repository directory does not exist: %s\n' "$root" >&2
  exit 1
fi

root="$(cd "$root" && pwd)"
findings=0

report_matches() {
  local label="$1"
  local pattern="$2"
  local matches
  matches="$(find "$root" -type f -not -path '*/.git/*' -not -path '*/scripts/check-public-safety.sh' -print0 \
    | xargs -0 grep -nIH -E -- "$pattern" 2>/dev/null || true)"
  if [[ -n "$matches" ]]; then
    printf '\n[%s]\n%s\n' "$label" "$matches"
    findings=$((findings + 1))
  fi
}

report_matches 'machine-specific or source-specific path' '(/Users/|/home/|[A-Za-z]:[\\\\/]Users[\\\\/]|yaohuaiyu|Desktop/AIbrain|youtube-channel|obsidian-local-rest-api)'
report_matches 'private key or certificate material' '-----BEGIN([[:space:]][A-Z]+)?[[:space:]]PRIVATE KEY-----|-----BEGIN CERTIFICATE-----'
report_matches 'credential-like field' '(^|[^A-Za-z])(api[_-]?key|access[_-]?token|authorization[_-]?token|client[_-]?secret|private[_-]?key)[[:space:]]*[=:]'

while IFS= read -r -d '' path; do
  rel="${path#"$root"/}"
  case "$rel" in
    vault-template/raw/README.md|vault-template/raw/archive/README.md)
      ;;
    vault-template/raw/*|vault-template/raw/archive/*)
      printf '\n[unexpected raw artifact]\n%s\n' "$rel"
      findings=$((findings + 1))
      ;;
  esac
done < <(find "$root" -type f -not -path '*/.git/*' -print0)

while IFS= read -r -d '' path; do
  rel="${path#"$root"/}"
  case "$rel" in
    *.pdf|*.pem|*.key|*.p12|*.pfx|*.crt|*.cer)
      printf '\n[private or binary artifact]\n%s\n' "$rel"
      findings=$((findings + 1))
      ;;
  esac
done < <(find "$root" -type f -not -path '*/.git/*' -print0)

if find "$root" -type d -name .obsidian -not -path '*/.git/*' -print -quit | grep -q .; then
  printf '\n[Obsidian runtime state]\nA .obsidian directory must not be included in the public bundle.\n'
  findings=$((findings + 1))
fi

if [[ "$findings" -gt 0 ]]; then
  printf '\nPUBLIC SAFETY CHECK FAILED: %d finding group(s). Review before publishing.\n' "$findings" >&2
  exit 1
fi
printf 'PUBLIC SAFETY CHECK PASSED: no known private artifacts, secrets, or machine paths found.\n'
