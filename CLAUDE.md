# Roblox Dev Skills for Claude Code

For library maintenance, follow [CONTRIBUTING.md](CONTRIBUTING.md). For Roblox project work, read `.agents/skills/roblox-orchestrator/SKILL.md` when the user invokes the library or requests multidisciplinary work. Use [the routing table](orchestration/routing.md) to open just the additional skills needed. Resolve paths relative to this checkout unless the project already bundles these files.

Enter `/roblox-orchestrator` to load the shared orchestrator through the native launcher. See [Claude Code setup](integrations/claude-code.md) for optional discovery of each individual skill. Direct file reading works without setup. Choose bounded specialist roles from [the role catalog](agents/README.md). The optional native subagents live in `.claude/agents/`.

Apply the target game's own instructions and check available, connected and authorized tools before choosing the implementation workflow. Use the [quality gates](quality/gates.md) to report what the available evidence supports. Choose the cheapest sufficient [execution mode](orchestration/execution-modes.md) unless the user names ECO, SMART or ULTIMATE.
