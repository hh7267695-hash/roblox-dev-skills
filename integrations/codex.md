# Codex project setup

Open this checkout in a Codex surface that can read local project files, or place the shared library in a trusted project with its relative paths intact. Codex discovers repo-local skills beneath `.agents/skills/`, scanning from the working directory up to the repository root. Root `AGENTS.md` supplies the library entrypoint. More specific project instructions can apply when working inside the actual game.

Use `$roblox-orchestrator` when the skill picker is available, or say “Use Roblox Dev Skills” and identify the target project. For a narrow change request, name the direct skill. Codex can show same-named installed skills separately. Verify the source path if a local installation already contains similarly named Roblox skills. [Codex skills](https://learn.chatgpt.com/docs/build-skills)

The eight optional project profiles live in `.codex/agents/`. Each standalone TOML declares `name`, `description` and `developer_instructions`. Use a distinct catalog role and specific assignment for each delegated operation, and ask by profile name when spawning is available. Use the role sequentially if the host cannot spawn it. [Codex subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents)

If using a separate game repository, give the session permitted access to both directories and name the library path in the prompt. Native discovery from the game repository requires the relevant configuration at its documented project-local position. To vendor the library for automatic discovery, preserve the relative structure for the shared knowledge directories and merge entry instructions into existing game files. A standalone portable skill can be copied with its complete folder when it has no external relative dependencies. If it links to other skills, provide those relevant folders too. [AGENTS.md customization](https://learn.chatgpt.com/docs/agent-configuration/agents-md)

If the skill or role is absent, check the working directory, trust and effective permissions, then refresh the session. Request direct file reading when discovery or spawning is unavailable. Connect Studio separately when authorized. [Studio MCP](roblox-studio-mcp.md)
