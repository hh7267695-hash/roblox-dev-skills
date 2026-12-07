# Roblox Dev Skills

Roblox Dev Skills turns a short development brief into a scoped production workflow. It gives coding agents focused Roblox engineering, design and art guidance, with explicit ownership and evidence for judging the result. The library indexes 261 competencies across 32 reusable skills and defines 53 specialist roles. It includes eight native profiles per supported client for frequent delegation tasks.

## Start with a prompt

Open this repository in Codex or Claude Code and identify the Roblox project you want to work on. With a separate game checkout, grant access to both directories and supply the path to this library. The game's own instructions and source ownership still apply.

- **Codex**. Use `$roblox-orchestrator` or ask by name. Native project skill discovery uses `.agents/skills/` and project profiles use `.codex/agents/`. [Codex setup](integrations/codex.md)
- **Claude Code**. Use `/roblox-orchestrator` inside this checkout. The launcher reads the same skill library, and optional project skill exposure provides individual slash commands. Native profiles are in `.claude/agents/`. [Claude Code setup](integrations/claude-code.md)
- **Other agents**. Ask the agent to read the orchestrator by path and follow its selected skill links. A single agent can apply the specialist roles in sequence. [Master Orchestrator](.agents/skills/roblox-orchestrator/SKILL.md)

> Use Roblox Dev Skills. Build a realistic first-person co-op horror game with frequent jumpscares and a distinctive creature.

> Use Roblox Dev Skills. Design a multiplayer racing vertical slice with readable corners, recoverable handling and fair lap timing.

> Review my round system for disconnect and reconnect failures, and show the evidence required before release.

> ECO mode: fix the double-fire bug in my cooldown module.

> Generate a consistent inventory icon set for my low-poly adventure game, using the art bible.

The orchestrator picks an execution mode, determines the delivery tier, selects skills by dependency, establishes an observable gameplay target and assigns ownership. Narrow work can start directly with a specialist skill. Tool access, resources and the requested scope determine what a session can deliver and verify. [Skill routing](orchestration/routing.md) [Specialist roles](agents/README.md)

## Expertise

- **Engineering**. Strict Luau, advanced types, Parallel Luau, memory ownership, vector, CFrame and quaternion math, spatial algorithms, DataModel and game architecture, networking, security, persistence, performance, NPC AI, physics, vehicles, combat and animation integration.
- **Design**. Creative direction and ideation, loops, progression, economy, ethical monetization, analytics and live ops, genre-specific standards, spatial and procedural design, racing, cameras, first-person interaction, cinematics and UI.
- **Images and visual intelligence**. Capability-aware image generation for concept art, textures, PBR sources, icons, thumbnails, skyboxes, flipbooks and masks, with Roblox image specifications. Art-director analysis of references and Studio screenshots, art bibles and style profiles.
- **Building**. Parametric part builders for doors, stairs, furniture and board-game sets that return testable specs, an idempotent Studio applier, detail tiers, a static build audit and a three-capture review.
- **Production presentation and tools**. Game-specific UI language, icon families, timed effect and animation contracts, Blender asset production and an optional ForgeGUI route, all behind a tool-capability fallback that never reports a planned asset as produced. See the [genre matrix](orchestration/genre-matrix.md) and [capability matrix](integrations/capability-matrix.md).
- **Production art and audio**. Art direction, supported lighting and effects, PBR, mesh and rig preparation, asset interchange, accessibility and spatial sound.
- **Horror**. Fear and recovery, high-frequency scare design, believable locations, creature presentation, multiplayer scheduling, first-person comfort and fallback presentation.
- **Quality**. The Anti-AI-Slop correction handbook uses observable symptoms, causes, corrective methods and completion evidence, including engineering and reporting failures such as placeholders, fake functionality and fake verification. Quality gates cover each milestone. A fifteen-category scorecard rates craft without averaging and marks anything unobserved as unverified.
- **Resource efficiency**. ECO, SMART and ULTIMATE execution modes, progressive skill loading, context discipline, agent allocation rules, asset reuse and a benchmark harness that compares runs with and without the library.

[Competency index](docs/competencies.md) · [Execution modes](orchestration/execution-modes.md) · [Anti-AI-Slop handbook](quality/anti-ai-slop.md) · [Quality gates](quality/gates.md) · [Scorecard](quality/scorecard.md)

## Repository guide

| Location | Use it for |
| --- | --- |
| [Shared skills](.agents/skills/) | Focused skill entrypoints and deeper topic references |
| [Orchestration](orchestration/) | Intent, skill activation, dependency order and acceptance planning |
| [Specialist roles](agents/) | Portable expertise contracts and native profile mappings |
| [Integrations](integrations/) | Codex, Claude Code, Studio MCP, Blender, ForgeGUI, Rojo and other tooling |
| [Quality](quality/) and [workflows](workflows/) | Review gate, debugging, evidence, validation and corrections |
| [Templates](templates/) | Project state, decisions, issues, skill usage, quality reports, art bible, asset registry, capabilities and changelog |
| [Examples](examples/) and [tests](tests/) | Dependency-free Luau modules for validation, rate limiting, migrations, motion and parametric building, with standalone tests and CI |
| [Benchmarks](benchmarks/) and [scripts](scripts/) | Optional efficiency comparison, static library check and skill installer |
| [Research](docs/research.md) | Technical sources, access limitations and update rules |

Source-only sessions can plan, edit and review files within project permissions. Studio and Blender workflows require separately configured and authorized tools. Runtime, visual quality, client discovery and subagent behavior are recorded as unverified for this library release. The example Luau modules pass the CI workflow and were also run in Roblox Studio 0.749 on 2026-12-06 (84 checks, plus a one-time build of a door, stairs and table). Play-mode behavior and animation are still unverified. The repository's current review is editorial. [Studio MCP](integrations/roblox-studio-mcp.md) [Blender](integrations/blender.md)

## Install and check

No installation is required to use the library inside this checkout. To expose every skill as its own Claude Code command, or to copy the skills into a separate game repository, use the installer. Preview with `--dry-run` first. It requires Python 3.11 or later and only the standard library.

```powershell
python scripts/install_skills.py --claude
```

```powershell
python scripts/install_skills.py --codex --with-shared --target ../my-game --dry-run
```

Verify the library structure, links, inventory and context budget with `python scripts/check_library.py`. With the Luau CLI installed, `luau tests/run.luau` runs the example tests. Check a generated or supplied image against its Roblox destination with `python scripts/check_image.py FILE --kind texture --tileable`, which needs Pillow. Generative image, mesh and upload tools are used only when available in your session and approved for their cost. [Generative tools](integrations/generative-tools.md)

## Contributing

Use the [contribution guide](CONTRIBUTING.md) for skill design, source verification and editorial checks. See [security reporting](SECURITY.md) for private handling of sensitive findings. The library uses the [MIT license](LICENSE) and is an independent community project.
