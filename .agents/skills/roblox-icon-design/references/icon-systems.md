# Icon systems

## Family rules

An icon family is defined by rules that every icon obeys. Write them as checkable statements.

| Rule | Example statement | How it is checked |
| --- | --- | --- |
| Canvas and padding | 256 px canvas, 16 px safe margin, main mass centered on the optical center | Overlay a guide grid |
| Viewing angle | Front view for UI objects, three-quarter view for weapons | Contact sheet |
| Outline | One outline weight, one color rule (dark tint of the fill) | Zoom to 100 percent and 25 percent |
| Light | One direction, one highlight style, one shadow style | Contact sheet in grayscale |
| Material | A fixed vocabulary, such as metal, cloth, crystal, each with a lighting recipe | Contact sheet |
| Palette | A color per category and a shared accent | Palette check across the set |
| Detail density | A limit on shapes per icon at the master size | Count at review |
| Visual weight | Similar filled area and contrast, so no icon looks heavier than its neighbors | Squint at 25 percent |

## Silhouette and recognition

- Test every icon as a solid black shape at the display size. If two icons share a silhouette, change a shape, not a color.
- Use one clear metaphor per icon. A sword plus a flame plus a star plus a shield reads as none of them.
- Keep important detail inside the central area. Edges and corners are lost first when an icon is shrunk.
- Prefer thick shapes and strong value contrast. Thin lines and subtle gradients disappear on a phone.

## Categories

| Category | Notes |
| --- | --- |
| Ability | Shows the effect's shape and element, not a character. Use the ability's color identity so the icon matches its VFX |
| Currency | Simple, instantly distinct from each other, recognizable at 16 to 24 px beside a number |
| Inventory and equipment | Consistent angle and scale so items compare fairly in a grid. Slot type is clear from silhouette |
| Upgrade | An arrow, tier pips or a badge layered on a base icon. The layering rule is part of the family |
| Quest | A small vocabulary of markers: new, active, complete, failed, repeatable |
| Status effect | Very high contrast, tiny size, and a color plus a shape so it reads without color |
| Achievement | May be larger and more detailed. Keep a consistent frame for the set |
| Weapon and armor | Same angle, same scale convention and a clear tier progression |

## Rarity treatment

Show rarity with more than hue. Combine a border style, a corner marker, a background pattern or a glow shape per tier, and check that the tiers remain distinct in grayscale. Reserve the loudest treatment for the rarest tier. Define the tiers once and reuse them across items, abilities and UI frames.

## Readability tests

1. Display at the real in-game size on a phone-resolution screen.
2. Display at half that size. Each icon should still be identifiable, even if it loses detail.
3. View in grayscale to check value structure.
4. View on the lightest and darkest backgrounds it will meet.
5. Ask a person who has not seen the set to name five icons without labels. Treat failures as design bugs.

## Consistency review

Place the whole set in one grid. Look for outliers in outline weight, saturation, light direction and perspective. Fix the outlier by applying the family rule again, never by adjusting the rule for one icon. If many icons need an exception, revise the rule and the whole set.

## Legal and originality

Design from the game's own concepts. Do not copy protected artwork from other games, brands or characters, and do not use a reference closely enough to be recognizable as the same artwork. Use references for principles such as shape language and value structure.
