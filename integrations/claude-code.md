# Claude Code project setup

Start Claude Code in the library checkout. `CLAUDE.md` supplies the workflow and `/roblox-orchestrator` is a project-local launcher. It reads the canonical orchestrator under `.agents/skills/`. The orchestrator uses shared skill files directly as it routes. [Claude Code project instructions](https://code.claude.com/docs/en/memory)

Claude Code discovers native project skills in `.claude/skills/<name>/SKILL.md`. To make other individual `/roblox-…` commands appear, copy each desired complete folder from `.agents/skills/` into `.claude/skills/` before starting, or create a relative symlink for each folder on a platform configured to support directory symlinks. Keep the tracked orchestrator launcher in place. Review for name collisions first, retain references, and refresh copies from canonical on update. This library ignores these optional local copies. `python scripts/install_skills.py --claude` performs the copy, marks each copy, skips folders it did not create and supports `--dry-run`, `--force` and `--uninstall`. Managed policy can alter discovery. [Claude Code skills](https://code.claude.com/docs/en/skills)

Native profiles live in `.claude/agents/`; use `/agents` to inspect their availability. They use Claude Code Markdown subagent frontmatter and delegate to the same catalog roles as Codex. Ask for a scoped assignment by profile name. Project or platform restrictions may limit delegation. [Claude Code subagents](https://code.claude.com/docs/en/sub-agents)

If the library lives outside the target game, start with permitted read access and explicitly give the repository path. For native discovery from a separate game, use a project-local integration that preserves the library paths or use a supported added directory, subject to trust. Merge local guidance into the target game's existing instructions. [Additional directory behavior](https://code.claude.com/docs/en/skills#load-skills-from-a-directory-outside-the-project)

Use [the Studio MCP guide](roblox-studio-mcp.md) for future connectivity. A source-only session can still use the entire documentation library.
