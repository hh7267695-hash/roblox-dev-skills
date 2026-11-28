# Roblox Dev Skills

Roblox Dev Skills turns a short development brief into a scoped production workflow. It gives coding agents focused Roblox engineering, design and art guidance, with explicit ownership and evidence for judging the result. The library indexes 207 competencies across 29 reusable skills and defines 52 specialist roles. It includes eight native profiles per supported client for frequent delegation tasks.

## Start with a prompt

Open this repository in Codex or Claude Code and identify the Roblox project you want to work on. With a separate game checkout, grant access to both directories and supply the path to this library. The game's own instructions and source ownership still apply.

- **Codex**. Use `$roblox-orchestrator` or ask by name. Native project skill discovery uses `.agents/skills/` and project profiles use `.codex/agents/`. [Codex setup](integrations/codex.md)
- **Claude Code**. Use `/roblox-orchestrator` inside this checkout. The launcher reads the same skill library, and optional project skill exposure provides individual slash commands. Native profiles are in `.claude/agents/`. [Claude Code setup](integrations/claude-code.md)
- **Other agents**. Ask the agent to read the orchestrator by path and follow its selected skill links. A single agent can apply the specialist roles in sequence. [Master Orchestrator](.agents/skills/roblox-orchestrator/SKILL.md)

> Use Roblox Dev Skills. Build a realistic first-person co-op horror game with frequent jumpscares and a distinctive creature.

> Use Roblox Dev Skills. Design a multiplayer racing vertical slice with readable corners, recoverable handling and fair lap timing.

> Review my round system for disconnect and reconnect failures, and show the evidence required before release.

The orchestrator determines the delivery tier, selects skills by dependency, establishes an observable gameplay target and assigns ownership. Narrow work can start directly with a specialist skill. Tool access, resources and the requested scope determine what a session can deliver and verify. [Skill routing](orchestration/routing.md) [Specialist roles](agents/README.md)

## Expertise

- **Engineering**. Strict Luau, DataModel and game architecture, networking, security, persistence, performance, NPC AI, physics, vehicles, combat and animation integration.
- **Design**. Creative direction, loops, progression, genre-specific standards, spatial design, racing, first-person interaction, cinematics and UI.
- **Production art and audio**. Art direction, supported lighting and effects, PBR, mesh and rig preparation, asset interchange, accessibility and spatial sound.
- **Horror**. Fear and recovery, high-frequency scare design, believable locations, creature presentation, multiplayer scheduling, first-person comfort and fallback presentation.
- **Quality**. The Anti-AI-Slop correction handbook uses observable symptoms, causes, corrective methods and acceptance evidence. Quality gates cover architecture, code, gameplay, visuals, accessibility, performance, multiplayer and release.

[Competency index](docs/competencies.md) · [Anti-AI-Slop handbook](quality/anti-ai-slop.md) · [Quality gates](quality/gates.md)

## Repository guide

| Location | Use it for |
| --- | --- |
| [Shared skills](.agents/skills/) | Focused skill entrypoints and deeper topic references |
| [Orchestration](orchestration/) | Intent, skill activation, dependency order and acceptance planning |
| [Specialist roles](agents/) | Portable expertise contracts and native profile mappings |
| [Integrations](integrations/) | Codex, Claude Code, Studio MCP, Blender, Rojo and other tooling |
| [Quality](quality/) and [workflows](workflows/) | Review, debugging, evidence, validation and corrections |
| [Templates](templates/) | Project state, decisions, issues, skill usage, quality reports and changelog |
| [Research](docs/research.md) | Technical sources, access limitations and update rules |

Source-only sessions can plan, edit and review files within project permissions. Studio and Blender workflows require separately configured and authorized tools. Runtime, visual quality, client discovery and subagent behavior are recorded as unverified for this library release. The repository's current review is editorial. [Studio MCP](integrations/roblox-studio-mcp.md) [Blender](integrations/blender.md)

## Contributing

Use the [contribution guide](CONTRIBUTING.md) for skill design, source verification and editorial checks. See [security reporting](SECURITY.md) for private handling of sensitive findings. The library uses the [MIT license](LICENSE) and is an independent community project.
