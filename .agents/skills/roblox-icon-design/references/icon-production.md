# Icon production

## Choose a route

| Route | Best for | Limits |
| --- | --- | --- |
| Procedural or vector drawing (script, SVG, Pillow) | Flat, geometric, exact sets and quick variants | Needs a drawing script per shape and little painterly texture |
| Blender render | Dimensional, lit icons that share exact lighting and perspective | Needs a scene template, camera and light rig, plus Blender access |
| Generation-assisted | Exploring directions or painterly styles | Consistency is the weak point, and the result needs cleanup and a rights check |
| Hand-supplied or edited art | When the user has the art | Needs a style pass to match the family |

State the route in the plan. Only claim an image was generated if a tool produced it. Without a tool, deliver the family rules, the icon list, the prompts or drawing specs and the acceptance checks.

## Blender-rendered icons

1. Build one scene template: orthographic or fixed-FOV camera, a fixed three-light setup, a transparent film, a fixed render size.
2. Normalize each model to the same bounding size and a consistent pivot before rendering.
3. Render with alpha, then apply the same post steps to every icon.
4. Keep the `.blend` and the render script so the set can be re-rendered when the family rules change.

## Generation-assisted workflow

1. Write the brief from the family rules, not from the single item. Include angle, outline, light, material, palette, background and what to avoid.
2. Generate the first icon, check it against the rules, then use it as a visual reference for the rest if the tool supports references.
3. Request a plain or transparent background. Expect to clean edges.
4. Compare each result side by side with the set. Regenerate outliers or redraw them. Do not keep a mismatch.
5. Record the tool, model, prompt, seed or job ID and the rights note.

## Alpha and edge cleanup

- Export PNG with straight (not premultiplied) alpha unless the pipeline specifies otherwise.
- Remove fringes: halo from a white or black matte shows on the opposite background. Check on light and dark.
- Keep soft shadows inside the canvas so they are not clipped.
- Fill stray semi-transparent pixels and check that fully transparent areas are fully transparent.
- Use `python scripts/check_image.py FILE --kind ui` for size and alpha checks on in-game icons. The `icon` kind checks experience icons, which have a different specification. The tool needs Pillow. [Image specs](../../roblox-image-generation/references/game-image-specs.md)

## Atlases and sprite sheets

- Pack icons on a grid with padding, so bilinear filtering does not bleed neighbors. Use power-of-two or consistent cell sizes.
- Write a manifest with name, x, y, width and height. Reference an icon with `ImageRectOffset` and `ImageRectSize` in the UI.
- Keep atlas size within Roblox image limits and your texture budget. Check the current specification, since limits change.
- For animated icons or flipbooks, use the layout enum that matches the grid and keep every cell the same size.

## Naming and files

`icon_<category>_<name>_<size>` in lowercase, one source folder and one processed folder. Keep the layered source and the render script beside each icon.

## Integration test

Place the icons in the real screen at the display size on a phone-size window. Check for blur from scaling, mismatched padding, and any icon that needs a label to be understood. If it needs a label, redesign it or add the label by design.

## Registry

Each icon row records source, route, tool or script, prompt link, canvas size, atlas rectangle, rights and revision. [Asset registry template](../../../../templates/ASSET_REGISTRY.md)
