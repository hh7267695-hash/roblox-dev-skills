# UI art, design systems and genre composition

## Design tokens

Write these once per project, in `ART_BIBLE.md` or a short UI section, and reference them everywhere.

| Token set | Contents | Check |
| --- | --- | --- |
| Color roles | Surface, surface-raised, text, text-muted, accent, danger, success, locked, rarity tiers | Text contrast checked at the smallest size, on every surface it sits on |
| Type scale | Three to five steps with weight and line height, one display face for headings, one readable face for body | Smallest size readable on a phone at arm's length |
| Spacing | One base unit and its multiples, one grid per screen | Equal gaps look equal at every breakpoint |
| Shape | When corners, strokes and cuts are used and why | Every stroke has a stated purpose: legibility, focus or state |
| Elevation | How depth is shown, such as shadow, brightness or overlap | One system, not several |
| Motion | Durations and easing for arrival, state change, exit and emphasis | Capped, with a reduced-motion variant |

## Responsive structure

- Use scale-based sizes with constraints: `UIAspectRatioConstraint` for art, `UISizeConstraint` to cap size, list and grid layouts for content.
- Keep responsive scale and animation scale on different `UIScale` objects, or an animation will reset the responsive scale.
- Anchor clusters to corners with offsets, and keep controls inside the safe insets. Place controls away from the thumbstick and jump areas on touch.
- Test the smallest phone layout, a tablet, a 16:9 desktop window, an ultrawide, and a gamepad-only run.

## Image-based panels

- Use `ImageLabel` with `ScaleType = Slice`, an explicit `SliceCenter` and, when the art needs it, `SliceScale`. Design the art so the center and the straight edges can stretch while the corners cannot.
- Provide button states as separate or atlased images: normal, hover, pressed, disabled. A tint is acceptable for a state change only when the art is white or neutral.
- Pack small UI art into atlases with `ImageRectOffset` and `ImageRectSize`, and keep a manifest of rectangles. Check the result at the target size, since atlases bleed at edges without padding.
- Art that draws its own rim gets no extra stroke or border. Content inside it sits on borderless fills, not on a second framed box.
- Masking: use `CanvasGroup` or `ClipsDescendants` for rounded or shaped crops. A `CanvasGroup` renders as one image, so avoid it for large animated text or many instances.

## Hierarchy

- Each card has one most important number and one primary action. They are the largest, highest-contrast items. A squint or grayscale capture should still find them.
- Group by decision. Price, effect and action belong together. Metadata recedes.
- Icons stand on their own. A drop shadow gives depth. Do not put them on plates, discs or rings without a reason.
- Every state needs words and not only color. Unaffordable shows the shortfall and responds when pressed.

## Genre composition

| Genre | HUD and screens that matter |
| --- | --- |
| Tycoon or simulator | Income and currency readout with growth feedback, upgrade cards with cost and effect, clear next-goal indicator, offline earnings summary |
| Superhero or ability game | Ability bar with cooldown fill and charge states, resource meter, power-up cards with distinct silhouettes, character select with stats |
| Realistic or psychological horror | Minimal HUD, diegetic cues, restrained type, inventory that does not break immersion, flashlight and stamina shown by the world first |
| Battlegrounds or FPS | Health, ammo, damage direction and kill feed readable in motion, low-latency response to input, minimal screen coverage |
| RPG or open world | Inventory grid, equipment comparison, quest log with tracked objective, map, skill tree with clear prerequisites |
| Racing | Speed, position, lap and split readout in a fixed region, wrong-way and recovery prompts, results table |
| Tower defense and strategy | Placement ghost, range preview, wave timeline, cost and sell actions with confirmation |
| Fighting | Health and meter bars with clear numbers, combo readout that does not cover the fighters |

## Loading and matchmaking

Show real progress when it is measurable and an indeterminate state when it is not. Never fake progress. Provide a cancel path, an error with a retry, and a clear final state. Matchmaking shows who is joined and what is still pending.

## Sources

Behavior of `UIScale`, `UIAspectRatioConstraint`, `ScaleType.Slice` and `CanvasGroup` is documented in the Roblox [UI reference](https://create.roblox.com/docs/ui). Check the live client for exact property names. The reduced-motion and focus guidance follows the [interface production reference](../../roblox-ui/references/interface-production.md).
