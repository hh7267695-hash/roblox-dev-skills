# Roblox image specifications

Read this when choosing size, format, alpha or layout for an image that Roblox will consume. Facts below were checked against Creator Hub on 2026-12-05. Values marked as guidance are production defaults, not platform limits. Recheck before a release decision.

## Platform facts

| Destination | Verified requirement | Source |
| --- | --- | --- |
| Experience icon | Square, at least 512×512. Appears as small as about 150×150 in some surfaces | [Experience icons](https://create.roblox.com/docs/production/publishing/experience-icons) |
| Experience thumbnail | 16:9, ideally 1920×1080. Non-16:9 uploads are stretched. Formats `.jpg`, `.gif`, `.png`, `.tga`, `.bmp`. Up to 10 images or videos on a detail page | [Thumbnails](https://create.roblox.com/docs/production/publishing/thumbnails) |
| Uploaded texture | `.png`, `.jpg`, `.tga` or `.bmp`. Texture resolution up to 4096×4096. Lower-quality versions stream first | [Texture specifications](https://create.roblox.com/docs/art/modeling/texture-specifications) |
| UV texture space | The same page also states support for 1024×1024 pixel texture spaces for texture maps. Treat 1024 as the safe default for mesh maps until the target build confirms higher resolution renders as intended | [Texture specifications](https://create.roblox.com/docs/art/modeling/texture-specifications) |
| `SurfaceAppearance` | ColorMap, NormalMap, RoughnessMap, MetalnessMap and emissive mask. ColorMap alpha carries transparency. `AlphaMode`: Overlay (default), Transparency, TintMask, and Opaque behind a beta setting | [SurfaceAppearance](https://create.roblox.com/docs/art/modeling/surface-appearance) |
| Pixelated resampling | Every map must match the ColorMap size | [Textures and decals](https://create.roblox.com/docs/parts/textures-decals) |
| Normal maps | Tangent space, OpenGL Y+ convention | [Materials skill](../../roblox-materials/references/pbr-operations.md) |
| `Sky` | Six faces: `SkyboxBk`, `SkyboxDn`, `SkyboxFt`, `SkyboxLf`, `SkyboxRt`, `SkyboxUp`, with matching `Skybox*Content` properties | [Sky](https://create.roblox.com/docs/reference/engine/classes/Sky) |
| `ParticleEmitter` flipbook | `FlipbookLayout`: None, Grid2x2, Grid4x4, Grid8x8, Custom (with `FlipbookSizeX` and `FlipbookSizeY`) | [ParticleFlipbookLayout](https://create.roblox.com/docs/reference/engine/enums/ParticleFlipbookLayout) |

Not found in the checked pages: an image upload file-size limit, an upload downscale rule and particle flipbook texture size limits. Verify in the target workflow before relying on them.

## Production guidance

| Asset | Suggested working size | Notes |
| --- | --- | --- |
| HUD or inventory icon | 128–256 px square, authored at 2× and downscaled | Keep 8–12% padding. Test at the smallest displayed size |
| 9-slice frame | Smallest size that keeps the corner detail | Set `ScaleType.Slice` and `SliceCenter` to exclude the corners |
| Decal or sign | Proportional to its world size and viewing distance | Overly large decals cost memory without visible gain at distance |
| Tiling surface texture | 512–1024 px | Control world scale with `Texture.StudsPerTileU/V` or MaterialVariant studs per tile |
| Hero mesh maps | 1024 px | Share trim sheets across props before raising resolution |
| Skybox face | Square faces of equal size, typically 1024 px | Verify orientation of each face in Studio before batch export |
| Flipbook | Square sheet divided by the chosen grid, each cell framed identically | More cells means fewer pixels per frame at the same sheet size |
| Thumbnail | 1920×1080 | Keep the focal action inside a central safe area that survives small previews |
| Icon | 512×512 | Bold shape, two or three values, readable at 150 px |

## Budget rules

- Pick resolution by screen coverage. An icon displayed at 64 px gains nothing from a 1024 px source after mip filtering.
- Reuse atlases, trim sheets and MaterialVariants before adding unique textures. Each unique texture adds memory and streaming time.
- Use [performance](../../roblox-performance/SKILL.md) when texture memory is a measured problem on target devices.
