# Project CLAUDE Template

> Copy this file into an independent code or work project, rename it to `CLAUDE.md`, and fill in the project-specific sections. Do not commit a real private Vault path to a public project.

## Project context

- **Project name:** `<fill in>`
- **Project outcome:** `<one concrete outcome>`
- **Local constraints:** `<technical, business, or collaboration constraints>`

## Central Wiki

The central Vault path is configured locally in `config/LOCAL_PATHS.md` or through an environment variable. If the path is unavailable, say so and do not invent Wiki context.

### Retrieval order

1. Read the central Vault's `wiki/hot.md` for current high-value context.
2. If needed, read `wiki/index.md` to locate a relevant page.
3. Read only the specific pages necessary for the current decision or task.
4. Do not use the central Wiki as a generic programming or framework reference; use the current project's code and authoritative documentation for that.

### Sharing rules

- The central Wiki may contain personal background, long-term goals, decisions, domain knowledge, and reusable experience.
- Project-specific code, implementation details, build commands, and local decisions stay in the current project.
- Distinguish verified facts, historical context, and assumptions.
- Never claim to have read the Vault when the configured path is inaccessible.

## Collaboration rules

1. Prefer an executable recommendation tied to the project's outcome.
2. Avoid unnecessary complexity.
3. Identify risks, assumptions, and items requiring confirmation.
4. Do not delete files, publish content, send messages, or modify external systems without explicit confirmation and appropriate tool permissions.
