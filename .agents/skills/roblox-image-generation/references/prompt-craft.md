# Prompt craft for game images

Read this when writing or revising a generation or editing prompt. Tool syntax differs. Keep the structure below and translate it to the parameters the actual tool exposes.

## Prompt anatomy

Order the prompt from the decision that matters most to the least. Most models weigh early tokens more heavily, and a short precise prompt usually beats a long list of adjectives.

1. **Function**: what the image is for, such as "inventory icon", "tileable floor texture", "environment concept, establishing shot".
2. **Subject**: one primary subject with its defining traits. Describe form and material before decoration.
3. **View and framing**: orthographic, three-quarter, top-down, eye level, wide or close. For assets, state the camera the player will use.
4. **Composition**: focal placement, negative space, silhouette against background, depth layers.
5. **Style anchors**: art-bible terms such as "chunky bevelled low-poly forms, flat shaded" or "grounded realism, worn industrial materials". Prefer craft descriptions over artist names.
6. **Lighting**: direction, key-to-fill contrast, temperature and time. Use "flat, even, shadowless lighting" for albedo and textures.
7. **Palette**: named hues with roles, such as "desaturated teal environment, single warm orange accent on the interactive object".
8. **Exclusions**: text, watermark, frame, extra limbs, perspective distortion, baked shadows, background clutter. Use the tool's negative field where it exists.

## Recipes by asset class

| Asset class | Prompt essentials | Validation focus |
| --- | --- | --- |
| Character concept | Full body, neutral pose, front and three-quarter turnaround, readable silhouette, costume construction | Silhouette in solid black, proportion against the target avatar scale |
| Environment concept | Establishing view at player eye height, landmark, route cue, time of day, weather | Route and landmark readability, value grouping in grayscale |
| Weapon, prop or vehicle concept | Orthographic side plus three-quarter, material callouts, scale reference figure | Construction logic, attachment points, plausible scale |
| Creature design | Anatomy inspiration, locomotion stance, threat read at distance, two silhouette variants | Silhouette distinctness, readable head and limbs, rig feasibility |
| Seamless texture | "tileable, seamless, top-down orthographic, flat even lighting, no shadows, no perspective" | Offset by half width and height, check seams and repeated landmarks at 3×3 tiling |
| PBR source | Generate albedo only, then derive or author normal, roughness and metalness | Albedo has no lighting. Data maps stay linear. Normal map is OpenGL Y+ |
| Decal or UI texture | Isolated subject, transparent or solid flat background, clean edges, limited palette | Alpha edge halos, legibility at final size, 9-slice margins for frames |
| Item or inventory icon | Single centered object, consistent three-quarter angle across the set, rim light, simple background | Silhouette at 64 px, consistency of angle, lighting and outline across the set |
| Game logo | Shape and emblem only, typography added in an editor | Legibility at small size, no lookalike of an existing brand |
| Thumbnail or promo art | One moment of the core fantasy, a clear focal action, 16:9 framing with safe margins | Read in under a second at small size, shows real gameplay truthfully |
| Skybox | Equirectangular or six-face panorama, horizon at fixed height, no foreground objects | Face seams, horizon continuity, sun direction matches `Lighting` |
| Sprite sheet or VFX flipbook | Fixed grid, identical framing per cell, consistent pivot, black or transparent background | Frame-to-frame continuity, grid matches `FlipbookLayout`, no cell bleed |
| Mask | Pure black and white or grayscale, hard or soft edge as specified | Values span the intended range, no anti-aliasing where a hard mask is required |

## Image-to-image and editing

- Use a reference or source image to preserve layout, silhouette or palette. Increase transformation strength when the style must change, decrease it when structure must be preserved. Change one of prompt, strength or reference per iteration.
- Use inpainting or masked edits for local defects such as hands, edges or a single prop. Regenerating the whole image often loses what already worked.
- For reference analysis, extract principles first with [image analysis](../../roblox-art-direction/references/image-analysis.md), then prompt with those principles rather than the reference's specific content.

## Composition and color rules that change the result

- One focal point per image. Give it the highest value contrast and the most saturated accent. Everything else steps down.
- Check readability in grayscale. Color cannot rescue a muddy value structure.
- Use a limited palette with assigned roles: dominant, secondary, accent. An accent covering more than about a tenth of the frame stops being an accent.
- Silhouettes must read in solid black. If two icons, enemies or props share a silhouette, change the shape, not only the color.
- Warm against cool or light against dark separates a subject from the background more reliably than an outline glow.

## Post-processing checklist

1. Crop to the destination aspect ratio and resize with a high-quality filter to the final pixel size.
2. Clean alpha: remove halos by defringing or by matting against the intended background color.
3. For tiling textures, correct seams with an offset check and suppress large unique features that repeat visibly.
4. Normalize levels so the image sits in the art bible's value range. Avoid crushing blacks or clipping highlights unless intended.
5. Export in sRGB for color images and linear or data mode for normal, roughness and metalness maps.
6. Add real typography in an editor for logos, labels and thumbnails.

## Common failure modes

| Symptom | Likely cause | Correction |
| --- | --- | --- |
| Garbled letters | Model-generated text | Remove text from the prompt and add it in post |
| Visible tile seam or repeated stain | Non-seamless generation or a unique feature | Offset and heal, or regenerate with "seamless, uniform distribution" |
| Albedo looks lit | Lighting words or a perspective view in a texture prompt | Request flat even lighting, orthographic top-down, then delight in post |
| Icons look inconsistent as a set | Each icon prompted separately with different framing | Fix a shared template sentence and change only the subject noun |
| Generic, overly glossy look | Unspecified style and excessive quality adjectives | Replace adjectives with art-bible craft terms and named materials |
| Anatomy or perspective errors | Complex pose or crowded scene | Simplify the pose, split into separate images or fix with a masked edit |
