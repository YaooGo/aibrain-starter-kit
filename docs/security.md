# Security and Privacy

AIbrain stores personal context locally, so the safest default is to treat the Vault as private.

## Public-template rules

Never publish:

- `config/USER_PROFILE.md` or local path files;
- raw personal notes, private meeting records, exports, or PDFs;
- `.obsidian/` workspace/plugin state;
- API keys, access tokens, cookies, credentials, certificates, or private keys;
- real machine-specific absolute paths;
- personal project content copied from a populated Vault.

## Permission rules

`CLAUDE.md` is an instruction layer, not an access-control system. Use OS permissions, Agent permission settings, MCP scopes, read-only tokens, backups, and approval gates as the real controls.

Recommended defaults:

- read-only external integrations;
- no delete permission;
- human confirmation for send, publish, deploy, cancel, and destructive operations;
- local backups before large migrations;
- separate public templates from private data;
- no secrets in Markdown, Wiki pages, or repository history.

## Obsidian plugins

Third-party plugins can access the Vault and may store paths, tokens, certificates, or workspace state. Install only what is needed and review permissions. Do not copy a real `.obsidian/` directory into this repository.

## If a secret is exposed

1. Revoke or rotate it immediately at the owning service.
2. Remove it from working files and Git history where appropriate.
3. Check logs and public remotes for copies.
4. Replace it with a placeholder before sharing the template.
5. Document the remediation without publishing the secret itself.

Run `scripts/check-public-safety.sh` before every public release, but do not treat a scanner as proof that content is safe.
