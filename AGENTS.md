# Roblox Dev Skills

This checkout contains reusable Roblox production knowledge. When asked to maintain the library, edit the documentation and use the static checks in [CONTRIBUTING.md](CONTRIBUTING.md). The checkout is documentation-only.

For Roblox project work, start with `roblox-orchestrator` when the user asks to use Roblox Dev Skills or the request spans multiple disciplines. Open [.agents/skills/roblox-orchestrator/SKILL.md](.agents/skills/roblox-orchestrator/SKILL.md) if the skill is missing from the picker. For a narrow task, select the directly relevant skill from the [routing table](orchestration/routing.md). Read supporting references on demand.

Find the actual game project and its authoritative source before writing. Preserve its instructions and scope. Use the [role catalog](agents/README.md) for bounded specialist briefs and the [quality gates](quality/gates.md) for the evidence needed at handoff.

Pick the cheapest sufficient [execution mode](orchestration/execution-modes.md) (ECO, SMART or ULTIMATE) unless the user names one. Load skills and references progressively and avoid subagents for simple work.

Treat tool availability, connection, authorization and verification as separate facts. Never present an image, asset or test result that was not actually produced. Mark claims with evidence from the target project and stop before external actions that the user has not authorized.
