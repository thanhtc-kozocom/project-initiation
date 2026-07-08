# Skills — standard structure

Every skill follows the standard Claude Code skill layout:

    <skill-name>/
    ├── SKILL.md       # required — the instructions Claude follows (YAML frontmatter + body)
    ├── references/    # optional — extra docs Claude reads on demand
    ├── scripts/       # optional — executable helpers the skill can run
    ├── templates/     # optional — file templates the skill fills in
    └── assets/        # optional — images or other static files

The `description` in each SKILL.md is what triggers the skill — keep it specific.

The subfolders ship empty (`.gitkeep`). **Fill them per project** to match your source code —
e.g. a real lint/test command in `dev-code-review/scripts/`, a PR body in
`dev-open-pr/templates/`, or a coding-standards doc in `dev-code-review/references/` — then
reference them from that skill's SKILL.md so Claude uses them.

Regenerate all skills with `create-skills.sh` (from the template root). `--role` scopes it.
