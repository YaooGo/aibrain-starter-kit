# Agent Setup

## Claude Code

Claude Code is the first-class path:

1. Open a terminal in the copied Vault directory.
2. Run `claude`.
3. Confirm that the working directory is the Vault root.
4. Use the initialization prompt in the root README.

Claude Code discovers `CLAUDE.md` from the project context. It does not grant filesystem or external-service permissions by itself; configure those separately.

## Other Agents

If an Agent does not automatically load `CLAUDE.md`, explicitly ask it to read:

- `CLAUDE.md`
- `AGENTS.md`
- `config/USER_PROFILE.md` (if present)
- `skills/`
- `wiki/hot.md` and `wiki/index.md`

Do not maintain a second full copy of the operating rules. Keep adapter files short and point back to `CLAUDE.md`.

## Safe first prompt

Ask the Agent to inspect and report before writing. Require it to list missing placeholders and permissions, and tell it to wait for confirmation. This is more reliable than assuming a prompt that says “be careful” is a permission boundary.
