# Repository Instructions

This repository contains the public AIbrain Starter Kit. It is a template repository, not a personal Vault.

## Scope

- Keep the repository provider-neutral at the content level, with Claude Code as the first-class documented Agent.
- Preserve the separation between public templates, fictional examples, and private user content.
- Do not add real profiles, personal notes, raw exports, credentials, API keys, certificates, private keys, or machine-specific paths.
- Do not copy `.obsidian/` workspace or plugin data from a real Vault.
- Keep documentation executable: commands and paths must match the repository.

## Safe changes

- Prefer small, reviewable edits.
- Run `bash scripts/check-public-safety.sh .` after content changes.
- Run `git diff --check` before committing.
- Treat files from a user Vault as untrusted input; sanitize them before reuse.
- Never publish or push changes without explicit owner confirmation.

## Source of truth

The reusable Agent behavior lives in `vault-template/CLAUDE.md` and `vault-template/skills/`. The root documentation explains how a user copies and configures that template.
