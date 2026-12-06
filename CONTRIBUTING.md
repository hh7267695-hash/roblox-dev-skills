# Contributing

Propose an entrypoint when the task has its own triggers, decisions and evidence. Extend an existing reference when the trigger stays the same. Link each deep reference from its skill with a concrete condition for reading it. Prefer checked examples that explain a decision over broad API catalogs.

1. Name the task and neighboring skills it might be confused with. Record the expected minimal route.
2. Create or update a folder under `.agents/skills/`. Use a matching lowercase hyphenated `name`, a specific `description`, and a focused `SKILL.md`. Maintain a single owner for shared technical guidance.
3. Verify version-sensitive claims in upstream docs. Record the verification date, link to the exact API or guide, and label any preview, approximation or target-build dependency. Include expected failure signals and how a future project can capture evidence.
4. Update [routing](orchestration/routing.md), [competencies](docs/competencies.md) and affected [roles](agents/README.md) when ownership changes. Keep both native adapters thin and point to the same role IDs.
5. Before review, inspect changed frontmatter, matching directories, direct local links, fenced examples, source provenance, unsupported claims and changes in activation overlap. Run `python scripts/check_library.py`, which checks frontmatter, routing and competency coverage, local links, fences, native profile pairs and JSON. Keep each `SKILL.md` under 60 lines and move depth into `references/`. Update the inventory counts in the README from its output. A Luau example must be dependency-free, start with `--!strict`, and have checks in `tests/run.luau`. Do not report it as passing until `luau-analyze` and `luau tests/run.luau` have run. Request separate authorization before connecting to a game, executing example code or invoking account tools.

Report documentation review separately from client discovery, compilation, gameplay and visual verification. The latter evidence belongs to a separately scoped project.

[Agent Skills specification](https://agentskills.io/specification)
