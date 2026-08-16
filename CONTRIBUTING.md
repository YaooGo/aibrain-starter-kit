# Contributing

Thank you for helping improve the AIbrain Starter Kit.

## Before opening a change

- Keep public files generic and fictional.
- Never include a populated `USER_PROFILE.md`, private notes, raw exports, `.obsidian/`, credentials, certificates, or machine-specific paths.
- Keep Claude Code rules in `vault-template/CLAUDE.md`; avoid duplicating them in adapter files.
- Make documentation commands match the repository layout.

## Local checks

```bash
bash scripts/check-public-safety.sh .
bash scripts/check-config.sh vault-template
bash -n scripts/check-config.sh scripts/check-public-safety.sh
git diff --check
```

Describe any behavior change in `CHANGELOG.md`. Review changes to Agent permissions and write boundaries especially carefully.
