# Troubleshooting

## Claude Code does not use the rules

- Confirm Claude Code was started in the copied Vault root.
- Confirm `CLAUDE.md` exists at that root.
- Ask it explicitly to read `CLAUDE.md` and `AGENTS.md`.
- Check whether a parent directory has conflicting instructions.

## The Agent cannot find the profile

Create `config/USER_PROFILE.md` from `config/USER_PROFILE.example.md`. If it is intentionally absent, the Agent should operate without guessing personal context.

## The Wiki answer is empty

The template starts with an empty Wiki. Add a source-aware page, update `wiki/index.md`, and place only current high-value context in `wiki/hot.md`.

## A scheduled workflow does not run

The Markdown skill describes a workflow; it does not create a scheduler. Use an external scheduler only after reviewing its permissions and failure behavior, or trigger the workflow manually.

## Obsidian shows an unexpected workspace

Close Obsidian, remove only the local `.obsidian/` state if you understand the consequence, and reopen the copied Vault. Do not copy plugin state from another user's Vault.

## The public safety check fails

Read each finding. Remove or replace private content rather than weakening the scanner. If a path is a safe placeholder, use `$HOME` or `<your-vault-path>` instead of a real machine path.
