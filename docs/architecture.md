# How It Works

AIbrain has four cooperating layers:

1. **Content layer** — Markdown files remain local, portable, inspectable, and versionable.
2. **Workspace layer** — Obsidian provides navigation, backlinks, search, and optional visualization.
3. **Instruction layer** — `CLAUDE.md` defines how an Agent should read, reason, write, and ask for confirmation.
4. **Workflow layer** — files under `skills/` define repeatable inputs, steps, outputs, and safety boundaries.

The Wiki is not a generic answer cache. It is a source-aware knowledge layer for durable context. Project-specific implementation details remain in the project. The central Vault is consulted only when it improves the current task.

## Control flow

```text
capture → raw or Inbox → review → atomic Wiki/project note → link/index → periodic audit
```

The Agent is an assistant operating inside this flow, not an autonomous owner of the files. File permissions, backups, API scopes, and human confirmation remain independent controls.
