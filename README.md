# AIbrain Starter Kit

> A local personal AI operating system built with Markdown, Obsidian, and AI Agents.

AIbrain Starter Kit is a reusable Vault template for organizing personal knowledge, projects, research, decisions, and recurring workflows in a format an AI Agent can understand and operate with.

```text
Markdown       stores durable content
Obsidian       provides a visual knowledge workspace
CLAUDE.md      gives Claude Code project context
Skills         turn repeatable work into workflows
Wiki           stores reusable knowledge and sources
PARA           keeps information findable
Weekly Review  keeps the system healthy
```

The repository contains templates and fictional examples only. It does not contain a completed personal Vault.

## What it supports

### First-class support

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
- Claude Agent SDK workflows that use the same project instructions

Claude Code automatically discovers `CLAUDE.md` when started in the Vault directory. The template also includes a small `AGENTS.md` adapter for tools that use that convention. Other Agents can use the same system by being explicitly asked to read `CLAUDE.md`, `AGENTS.md`, `config/USER_PROFILE.md`, `skills/`, and `wiki/`.

### What it does not do

This is a local Markdown template, not a hosted application, database, or background scheduler. It does not require an API server. External calendar, email, cloud, and MCP integrations are optional and must be configured separately with least-privilege permissions.

## Quick Start

### 1. Get the repository

```bash
git clone https://github.com/YaooGo/aibrain-starter-kit.git
cd aibrain-starter-kit
```

You can also use GitHub's **Use this template** button.

### 2. Copy the Vault template

```bash
cp -R vault-template "$HOME/Documents/My-AIbrain"
```

On Windows, copy the `vault-template` directory to a location of your choice instead.

### 3. Create your local profile

```bash
cp "$HOME/Documents/My-AIbrain/config/USER_PROFILE.example.md" \
   "$HOME/Documents/My-AIbrain/config/USER_PROFILE.md"
```

Edit `config/USER_PROFILE.md`. Add only the background, goals, preferences, and projects you want your local Agent to use. This file is ignored by Git in the copied Vault.

### 4. Open the Vault in Obsidian

Open the copied directory as an Obsidian Vault. The template works with plain Markdown and Obsidian core features; third-party plugins are optional.

### 5. Start Claude Code safely

From the copied Vault directory, start Claude Code and send this first prompt:

```text
Please initialize this AIbrain Vault.

First read README.md, CLAUDE.md, AGENTS.md, config/USER_PROFILE.md if it exists,
wiki/index.md, and the files under skills/.

Do not modify, delete, move, archive, import, or publish anything yet.
Do not guess any personal information.

Return an initialization report covering:
1. Whether the local profile exists and still has placeholders;
2. Whether the PARA, Inbox, Wiki, Skills, and Weekly Review directories exist;
3. Whether the Wiki index and hot cache are usable;
4. Which template values still need to be filled;
5. Three smallest safe next actions.

Wait for my confirmation before changing any files.
```

This intentionally makes the first Agent interaction **read → inspect → report → wait**, instead of immediately changing the Vault.

### 6. Try one small workflow

After reviewing the report, try one of these:

```text
ingest raw/example.md
what do you know about <topic>?
/think <decision question>
lint the wiki
run the weekly audit
```

Only give an Agent access to files and external services that are appropriate for the task.

## Repository layout

```text
vault-template/
├── CLAUDE.md                 # Agent operating rules
├── AGENTS.md                 # Generic Agent entry point
├── config/                   # Local profile and path templates
├── 00-Inbox/                 # Fast capture before processing
├── 1-Projects/               # Active projects with a concrete outcome
├── 2-Areas/                  # Ongoing responsibilities and people
├── 3-Resources/              # Reference material and topic notes
├── 4-Archives/               # Completed or inactive material
├── raw/                      # Unprocessed local inputs
├── wiki/                     # Source-aware, reusable knowledge
├── Weekly-Review/            # Periodic audits and review reports
├── skills/                   # Repeatable Agent workflows
└── examples/demo-project/    # Fictional project integration example
```

The `00-Inbox` is the easiest place to capture something quickly. `raw/` is intended for source files that will be processed later. Neither directory means that the content is already trusted knowledge.

## Security and privacy

Treat the Vault as private by default.

- Do not commit `config/USER_PROFILE.md`, local path files, raw personal notes, meeting records, credentials, or private exports.
- Do not copy an existing `.obsidian/` directory into a public template. Workspace and plugin data can contain paths, open-file history, API keys, certificates, or private keys.
- Give external integrations read-only access whenever possible.
- Never treat an instruction such as “do not delete” as a substitute for OS, tool, or API permissions.
- Do not grant an Agent delete, send, publish, cancel, or destructive access unless the operation is separately reviewed and confirmed.
- Keep source material and generated notes traceable; archive rather than delete.
- Review third-party Obsidian plugins and their permissions before installing them.

Run the public bundle check before publishing changes:

```bash
bash scripts/check-public-safety.sh .
```

Read [docs/security.md](docs/security.md) for the complete threat model and local configuration guidance.

## Customizing the system

1. Fill in `config/USER_PROFILE.md`.
2. Adjust the default rules in `CLAUDE.md` only when you understand the effect on every workflow.
3. Add personal notes and projects to the appropriate PARA directory.
4. Customize or add a skill using `skills/create-skill.md`.
5. Integrate an external project with `PROJECT_CLAUDE_TEMPLATE.md`.
6. Keep personal configuration in ignored local files, not in the public template.

## Updating a copied Vault

The template is versioned. Read `CHANGELOG.md` before copying new files into an existing Vault. Do not blindly replace a populated Vault with a newer template. Compare rules and migrate changes deliberately.

## Documentation

- [Quick Start](docs/quick-start.md)
- [How it works](docs/architecture.md)
- [Folder structure](docs/folder-structure.md)
- [Agent setup](docs/agent-setup.md)
- [Project integration](docs/project-integration.md)
- [Customizing skills](docs/customize-skills.md)
- [Security](docs/security.md)
- [Troubleshooting](docs/troubleshooting.md)

## License

The starter kit is released under the [MIT License](LICENSE). Your personal content, profile, notes, and integrations remain yours.
