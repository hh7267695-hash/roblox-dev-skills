# Generative and asset tools

Use this before promising generated images, materials, meshes, animation or audio. A tool counts as available only when this session can call it, the target is connected, and the user has authorized its cost and side effects. Documentation alone proves none of these.

## Capability check

1. List the callable tools in the current session. Match names against the tables below and read each tool's live schema. Parameters change between builds.
2. Classify each candidate: **free local**, **account-bound** (uses Roblox account quota or creates assets), **paid external** (API key, credits, subscription) or **unavailable**.
3. Ask once, with a concrete plan, before any account-bound or paid action: count, resolution, estimated calls and what will be uploaded. Never ask for an API key in chat. Point the user to the tool's own configuration.
4. Record the result in `CAPABILITIES.md` with the date and session. Recheck when the client, Studio build or configuration changes.

## Roblox Studio MCP

Creator Hub lists these generation-related tools: `generate_mesh`, `generate_material`, `generate_procedural_model`, `generate_animation`, `generate_avatar`, `upload_image`, `store_image` and `wait_job_finished`. [Studio MCP](https://create.roblox.com/docs/studio/mcp) A connected client observed on 2026-12-05 also exposed `generate_texture`, `generate_scene`, `segment_mesh` and `auto_setup_avatar`. Treat any name as conditional until the live schema shows it.

| Need | Tool and observed contract | Boundary |
| --- | --- | --- |
| Surface material | `generate_material` returns a BaseMaterial and MaterialVariant name to assign to parts. Requires a base material, a pattern (Regular or Organic), an ID and a description | Creates a MaterialVariant in the place. Inspect tiling scale and roughness under scene lighting |
| Re-texture a mesh | `generate_texture` re-textures an existing MeshPart or Model in place from a text prompt and an optional hint image. Fast or Quality mode | Replaces the source in place. Save or duplicate first |
| Textured mesh | `generate_mesh` takes a prompt, bounding size, triangle cap (observed 12–20000) and optional named parts (observed up to 8) | Review topology, pivots, collision and scale with `roblox-modeling` |
| Reference image input | `store_image` loads a local png, jpg or jpeg (observed limit 5 MB) and returns an image URI for other tools | Local only. Does not create a Roblox asset |
| Image upload | `upload_image` uploads images from HTTP URLs and returns `rbxassetid` IDs | Creates permanent, moderated account assets. Requires explicit approval |
| Long jobs | `async` option plus `wait_job_finished` | Start several jobs, then wait only when the result is needed |

Studio MCP has no general text-to-image tool in the checked inventory. Concept art, icons, thumbnails, decals and skyboxes need an external or local generator, an image editor, or user-supplied files.

## External image APIs

Use a provider only when its credentials are already configured in the user's environment or tool, and the user approves the spend. Read the provider's current documentation for model names, sizes, editing and transparency support, content policy, commercial-use terms and pricing. Record the model and parameters in the asset registry. Do not hard-code endpoints or model IDs from memory.

## Local generators

A local diffusion setup such as [ComfyUI](https://github.com/comfyanonymous/ComfyUI) or a [Diffusers](https://huggingface.co/docs/diffusers) script avoids per-call cost but needs GPU memory, downloaded model weights and license checks for each checkpoint. Do not download models or install runtimes without approval. Check model licenses for commercial use and for restrictions on generated content.

## Editing and processing

Use the tools already installed: an image editor such as Krita or GIMP, or Python with Pillow for scripted resize, crop, alpha cleanup and atlas packing. Keep layered sources. Scripted batch processing is usually cheaper than regenerating images.

## Audio and 3D outside Studio

Audio generation is not part of the checked Studio MCP inventory. Use an authorized external tool, licensed libraries or recorded Foley, and route mixing to `roblox-audio`. For external 3D generation, treat output as a draft mesh that still needs [Blender](blender.md) cleanup, UVs and the asset pipeline.

## When nothing is available

Deliver the asset list, prompts, references to gather, sizes, acceptance criteria and registry entries. Say plainly that no image was generated. This is a complete deliverable for the planning stage, not a failure to hide.
