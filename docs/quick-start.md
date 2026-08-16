# Quick Start

## Goal

Get a clean local Vault inspected by an Agent without allowing the first interaction to modify anything.

## Steps

1. Clone the repository or use GitHub's template action.
2. Copy `vault-template/` to a new local directory.
3. Copy `config/USER_PROFILE.example.md` to `config/USER_PROFILE.md` and fill it in.
4. Open the copied directory in Obsidian.
5. Start Claude Code from that directory.
6. Paste the initialization prompt from the root README.
7. Review the report and explicitly approve one small next action.

## First useful actions

- Create one project under `1-Projects/`.
- Put one non-sensitive source file in `raw/` and run `ingest <path>`.
- Ask one decision question with `/think`.

Do not import an entire existing knowledge base until the directory rules and backup strategy are understood.
