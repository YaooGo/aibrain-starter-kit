# Project Integration

To connect an independent code or work project:

1. Copy `vault-template/PROJECT_CLAUDE_TEMPLATE.md` into the project root.
2. Rename it to `CLAUDE.md`, or merge only its Wiki section into existing project instructions.
3. Fill in the project outcome and constraints.
4. Configure the central Vault path locally through an ignored file or environment variable.
5. Test with a read-only question that requires one known Wiki page.

## Boundaries

- The project remains the source of truth for its code, commands, tests, and local decisions.
- The central Wiki supplies personal context, reusable experience, and cross-project decisions only when relevant.
- Never commit a real private Vault path to a public project.
- Never copy private profile or meeting data into a project merely because the Agent can read it.
- Publishing, sending, deploying, or changing external systems remains a separate confirmed action.
