# Asset flows

Read this after capability discovery and spend approval. The flows assume a connected generation service. When it is missing, each flow ends at its brief step.

## Common steps for every asset

1. Look the asset up in `ASSET_REGISTRY.md`. Reuse or adapt before generating.
2. Write the brief from the art bible: purpose, view distance, size, palette roles, material language, what it must not resemble.
3. Generate within the approved plan, one representative asset first.
4. Inspect, process, import, then register with the tool, job ID, request ID, style ID and version if used, date and rights.

## GUI art

- Generate one coherent set from one brief rather than one panel at a time: frame, button states, close button, slot, divider and bar.
- Ask for flat, front-on art on a plain or transparent background, with the rim drawn by the art itself. Check alpha and edges with `scripts/check_image.py` where it applies.
- Place art as nine-slice images with explicit slice centers, never as stretched bitmaps. Content inside framed art sits on borderless fills. [Advanced UI](../../roblox-advanced-ui/SKILL.md)
- Generated screens still need real states, focus and safe areas. Art is not a layout.

## Icons

Generate a family, not single icons. Fix perspective, outline, light direction, material and detail level in the brief, then check the set side by side at the smallest display size. [Icon design](../../roblox-icon-design/SKILL.md)

## Textures and materials

- Request tileable, shadow-free, evenly lit source maps. Baked scene lighting in a base color breaks under in-game lights.
- Check seams with `python scripts/check_image.py FILE --kind texture --tileable`, resolution and format against [Roblox image specifications](../../roblox-image-generation/references/game-image-specs.md).
- Build the PBR set and assign it through `roblox-materials`. Inspect under neutral and intended lighting, at close and far distance.

## 3D models

Treat generated meshes as drafts. Check triangle count, topology, pivot, scale, collision, UVs and silhouette. Clean up or retopologize in Blender for hero assets, then import and verify. [Blender production](../../roblox-blender-mcp/SKILL.md) · [Modeling](../../roblox-modeling/SKILL.md)

## Audio

Generated or published audio has ownership, moderation and licensing consequences. Confirm the generation terms allow commercial use, publish only with the user's approval, and verify playback in Studio. Mix and placement belong to `roblox-audio`.

## Animation

Generated or imported animation must be owned by, or permitted for, the experience's owner before it plays in game. Record the animation ID only when it exists. [Advanced animation](../../roblox-advanced-animation/SKILL.md)

## Style identity

A style identity is a reusable written look, optionally with a few reference images, stored on the service.

- Create one per project, before the first paid visual generation, from the art bible. Write the brief in full sentences.
- Pin the same identity and version on every call that supports it. Revise only when the user changes the look, not to suit one asset.
- A per-call addition covers one-off nuance without changing the identity.
- Style conditioning applies only to some asset types. Confirm in the live schema, and set the text-only mode where an image is unsupported.
- A style pin keeps inputs consistent. It does not guarantee consistent output, so compare the results side by side.

## Organizing files

Keep three folders: sources (service downloads, `.blend`, layered images), processed (cleaned, sliced, atlased), and imported (what the place references). Name files by role and version, such as `ui_frame_shop_v2`. Never mix sources and processed files.

## Ownership and moderation

- Assets uploaded to Roblox are moderated and owned by the uploading account or group. For a group-owned experience, confirm which owner should hold them and that the experience can use them.
- Do not assume an asset ID works in another experience. Test in the target place.
- Never present a pending or rejected asset as live.

## Registry row

Tool and model, job ID, request ID, style ID and version, prompt link, source file, processed file, imported asset ID or path, rights note, status and date. A row without a source file means the asset cannot be regenerated or edited later.
