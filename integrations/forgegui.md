# ForgeGUI integration

ForgeGUI is an optional third-party service with its own MCP server. This library works without it. Use this page to set it up safely and to know what is and is not verified. Behavior rules live in [`roblox-forgegui`](../.agents/skills/roblox-forgegui/SKILL.md).

## Facts and sources

Read on 2026-12-07 from the public repository [elwinhe/forgegui-plugins](https://github.com/elwinhe/forgegui-plugins) at commit `292748bca127fecc6740efe13ac18827fa972a07` (plugin 1.9.7), plus [forgegui.dev](https://forgegui.dev/). Only public text was read. No call was made to the service and no code from it was run.

- **License.** The repository has no license file. This library therefore copies none of its text, code, hooks or scripts. It describes the public behavior in original words and links to the source.
- **Claude Code.** A marketplace plugin with a remote HTTP MCP server and a sensitive API key setting. The upstream commands are `claude plugin marketplace add elwinhe/forgegui-plugins` then `claude plugin install mcp@forgegui`. Run them only with the user's approval, after reading what the plugin installs.
- **Codex.** The upstream documents the same endpoint with the key taken from an environment variable through Codex's bearer-token configuration.
- **Studio.** A separate connection. ForgeGUI does not configure it.
- **Keys.** Created in the user's ForgeGUI account. Scopes documented upstream are `library:read`, `generation:read` and `generation:write`. Use the narrowest scope that fits. Add write scope only when paid generation is authorized. A key can be revoked in the same settings.
- **Credits.** Generation spends the user's credits.

## Setup guidance

1. Ask whether the user wants ForgeGUI at all. Offer the free routes first.
2. If yes, point to the upstream setup documentation. Let the user create and enter the key in the client's own masked setting. Never ask for the key in chat, put it in a command, or write it to the repository.
3. Start a new session and list the tools. Make one free read call to confirm authentication.
4. Record the capability in `CAPABILITIES.md`.

## Not adopted from upstream

- The automatic Stop hook that runs a shell script. It was not reviewed and is not enabled.
- The suggested uncapped "spam fidelity passes" prompt. Spend needs an approved plan and ceiling.
- Upstream helper scripts and Luau modules. This library has its own checks and does not depend on them.

## Verification status

Documented only. Tool names, schemas, key scopes and import routes are unverified against a live server. Rediscover them before use. A successful plugin load is not evidence that a key authenticates, that a generation works or that an import succeeds.

## Without ForgeGUI

Use the [capability matrix](capability-matrix.md) for the equivalent routes with Studio MCP, Blender or source-only work.
