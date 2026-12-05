# Roblox Studio MCP

Documentation checked 2026-11-29. The server is built into Studio and uses local stdio. The Roblox-owned agent plugin is an optional client setup path. A remote session cannot reach a local Studio process without a supported connection path. Confirm the current reported schema, available tools and client policies before relying on a documented name. [Creator Hub setup and tools](https://create.roblox.com/docs/studio/mcp) [Official client plugin](https://github.com/Roblox/roblox-studio-agent-plugin)

## Connect in a future authorized session

1. Install Studio through the official channel if requested. Sign in, open the intended place and enable the MCP server under Studio Assistant settings. Choose the official plugin or quick connect when its configuration scope is acceptable. For a project-only setup, use the client configuration below.
2. Review the exact local server path and client trust scope. Merge one entry into the target project configuration. Choose the block for your operating system. Use the actual installation path on macOS if Studio is located elsewhere. Consult the client docs before restarting. [Codex MCP](https://developers.openai.com/codex/mcp) [Claude Code MCP](https://code.claude.com/docs/en/mcp)
3. Use the client MCP status display and Studio's connected indicator, then call the surfaced `list_roblox_studios`. Match the Studio title and place identity. Resolve any ambiguity before editing. Use `studio_id` when the callable schema requests it. Some proxies provide a selector instead, so use the session's actual interface. Then inspect `get_studio_state`.

### Codex project TOML on Windows

```toml
[mcp_servers.Roblox_Studio]
command = "cmd.exe"
args = ["/c", '%LOCALAPPDATA%\Roblox\mcp.bat']
```

### Codex project TOML on macOS

```toml
[mcp_servers.Roblox_Studio]
command = "/Applications/RobloxStudio.app/Contents/MacOS/StudioMCP"
```

### Claude Code project JSON on Windows

```json
{
  "mcpServers": {
    "Roblox_Studio": {
      "type": "stdio",
      "command": "cmd.exe",
      "args": ["/c", "%LOCALAPPDATA%\\Roblox\\mcp.bat"]
    }
  }
}
```

Place the Codex entry in the trusted project's `.codex/config.toml` or the Claude Code entry in the project's `.mcp.json`. On macOS set the JSON command to the `StudioMCP` binary above and omit the args. Review the project entry and approval behavior before use, especially in unattended clients.

## Workflows by capability

| Operation | Upstream tool names to discover | What to verify |
| --- | --- | --- |
| Inspect source | `script_read`, `script_search`, `script_grep` | Search can be capped. Read exact paths and ranges after locating candidates. |
| Inspect objects | `search_game_tree`, `inspect_instance` | Scope by path, class and depth. Confirm relevant properties and target DataModel. |
| Change scripts | `multi_edit` | Edit mode, exact current source, unique matches and intended create versus edit. Re-read changed ranges. |
| Change objects or diagnose state | `execute_luau` | Bounded snippet, exact target, supported Edit/Client/Server context and operation authority. Prefer direct read tools for inspection. Re-read changed properties after success. |
| Creator Store and generation | `search_asset`, `insert_asset`, `generate_mesh`, `generate_material`, `generate_procedural_model`, `generate_animation`, `wait_job_finished` | Availability varies. Check account and output effects, wait for a reported job to resolve, and inspect provenance, geometry and scripts before adoption. |
| Play and observe | `start_stop_play`, `get_studio_state`, `get_console_output`, `screen_capture` | Read state first. Capture evidence from the correct client or server. Check available screenshot and recording options on the current server. |
| Drive a test | `character_navigation`, `user_keyboard_input`, `user_mouse_input` | Check focus/mode and use real controls when testing input behavior. Navigation alone proves only that a route can be traversed under the selected test setup. |
| Save | `save_place` in Creator Hub's inventory | This can save a local file or a new cloud version. It does not publish. Confirm the target and permission. A never-saved place requires a first save in Studio. |
| Platform references | `http_get`, `skill`; plugin also lists `list_skills` | Studio skills differ from this repository. Use the server schema and permitted documentation domains. |

The official plugin also documents variant capabilities such as `generate_texture`, `generate_scene`, `generate_avatar`, `auto_setup_avatar`, `segment_mesh`, `store_image`, `upload_image`, `subagent`, `open_cloud_invoke`, `create_skill` and `edit_skill`. Their presence and parameters depend on the current client and Studio build. Roblox Creator Hub also lists `submit_feedback`; that transmits a report and requires authorization under the applicable session rules. [Roblox tool inventories](https://create.roblox.com/docs/studio/mcp) [Plugin tool inventory](https://github.com/Roblox/roblox-studio-agent-plugin#usage)

Use [generative tools](generative-tools.md) to classify generation and upload tools by cost and side effect before calling them. Open Cloud operations use separate per-game permissions. Understand the target experience, asset owner, allowed folder and scopes. An authorized asset import may upload content to the account and create a permanent asset. A connected server alone does not establish those permissions. [Open Cloud and asset import](https://create.roblox.com/docs/studio/mcp-open-cloud)

## Authorized iteration and recovery

- Establish source ownership before edits. Coordinate Rojo and Studio so the same property has one writer. Before consequential Studio changes, identify a restorable saved version and check what Studio undo can recover. Re-read before retrying a failed or timed-out edit.
- Start play only when the test scope is authorized. Record place, client, mode, initial state, actual inputs and evidence. Check the console and critical state changes. For timing, use a recording when supported, or an authorized user-provided capture. Simulated input or one client may leave controller, touch, device and multi-client behavior unverified. [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes)
- If disconnected, verify Studio is running with MCP enabled, the stdio path and trust are correct, then refresh the client. If a tool vanishes, refresh discovery and choose a verified alternative. If no place is reachable, proceed via source editing, asset preparation or user-provided evidence and label the missing runtime checks.
