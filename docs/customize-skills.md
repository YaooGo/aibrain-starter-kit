# Customize Skills

A skill is a Markdown contract for a repeatable task. A good skill describes a trigger, inputs, ordered workflow, output, acceptance criteria, and boundaries.

## Add a skill

1. Confirm the task is repeated and has a stable shape.
2. Copy the structure in `skills/create-skill.md`.
3. Use a lowercase kebab-case filename.
4. Define what the skill does not do.
5. State what happens when information or permission is missing.
6. Add the skill to the Skills list in `CLAUDE.md`.
7. Run it first on a small, reversible example.

## Avoid

- Skills that silently delete or overwrite files.
- Skills that guess missing people, deadlines, facts, or sources.
- Skills that pretend to create scheduled jobs when no scheduler exists.
- Skills that duplicate the entire root operating rules.
- Skills that use the Wiki as a substitute for current project code or official documentation.
