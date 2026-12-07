---
name: roblox-forgegui
description: Plan and run ForgeGUI-assisted asset generation for Roblox, covering GUI art, textures, 3D models, audio and style identities, only when a ForgeGUI MCP connection exists and the user has authorized its credits. Use for capability discovery, spend control, job tracking, import, provenance and free fallbacks. ForgeGUI is optional, never a required dependency.
---

# ForgeGUI integration

ForgeGUI is a third-party hosted service reached through its own MCP server. This skill governs how to use it safely and how to continue without it. Use `roblox-asset-pipeline` to choose between sources, `roblox-image-generation` for prompts and image specifications, and `roblox-tooling` for Studio connection.

1. **Decide whether it is needed.** Check the asset registry and the free routes first: existing owned assets, Studio MCP generation tools, Blender, procedural scripts and user-supplied files. Use ForgeGUI only when it clearly saves time or gives a result the free routes cannot.
2. **Discover, do not assume.** List the callable tools in this session and read the live schema of any ForgeGUI tool. Classify each as free read or paid write, then record the result with the date in `CAPABILITIES.md`. Tool names in this library's references come from public upstream files and may differ from the connected server.
3. **No connection means a fallback, not a stop.** Without a ForgeGUI server, key or credits, deliver the plan, prompts and specifications and route production through the [capability matrix](../../../integrations/capability-matrix.md). Never ask for an API key in chat, never write a key to a file, and never install a plugin or run its scripts without the user's explicit approval.
4. **Authorize spend before paying.** Run free discovery, library search and reuse lookups first. Then state a concrete plan: asset count, types, quality settings and a credit ceiling. Wait for approval of that plan. Uncapped or open-ended generation is not authorized by a request to make things look great.
5. **Reference before generating.** Fix the art bible and, when the service supports it, one style identity for the project. Use owned or user-supplied reference images only with the user's consent to send them to a third party.
6. **Generate idempotently.** Give each request a stable request ID, keep the returned job ID, and poll to a terminal state. Never retry an unknown outcome automatically. Stop paid calls when credits run out and tell the user.
7. **Verify before import.** Inspect the artifact, import through a route the connected Studio actually exposes, then record the asset ID or instance path and a registry row with the tool, job, request and style IDs.

Open [capability discovery, spend and failure handling](references/capability-and-spend.md) before the first call. Open [asset flows](references/asset-flows.md) for GUI art, textures, models, audio, style identities and provenance. Setup lives in [the ForgeGUI integration guide](../../../integrations/forgegui.md).

Completion needs: capability row recorded, approved spend plan, every asset in the registry with provenance and rights, and a report that separates generated, imported and verified. Mark anything not run as unverified.
