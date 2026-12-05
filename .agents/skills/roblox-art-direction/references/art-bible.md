# Art bible and style profiles

Read this when a project needs a durable visual standard, or when several people or agents produce assets. Keep the bible short enough to read before every asset task. Store it in the game project as `ART_BIBLE.md` using the [template](../../../../templates/ART_BIBLE.md).

## What each section must decide

| Section | Decision it records | Evidence that it works |
| --- | --- | --- |
| Visual identity | One-sentence first impression and one recognizable motif | A stranger names the motif after a short route |
| Art style | Realism level, stylization rules, what is simplified and what is exaggerated | Two assets made separately look like one game |
| Color palette | Dominant, secondary and accent hues with gameplay roles and forbidden uses | Accent appears only on interactive or critical elements |
| Lighting philosophy | Time of day, key-to-fill contrast, motivated sources, mood per zone | Grayscale captures keep the value plan |
| Material library | Approved MaterialVariants and SurfaceAppearances, roughness ranges, wear rules | No surface outside the library without a recorded reason |
| Shape language | Primary shapes per faction, zone or role, edge treatment | Silhouettes distinguish roles without color |
| Character design language | Proportions, costume construction, face treatment, scale to avatar | Lineup at one scale reads as one cast |
| Typography system | Typefaces, sizes, weights, case, line length | Text readable at minimum resolution and in the longest locale |
| Iconography | Grid, angle, outline, fill, padding, state variants | Full set reviewed side by side at display size |
| UI design language | Panel shapes, spacing grid, motion timing, feedback states | Every screen follows the same grid and state language |
| VFX language | Shape vocabulary, color by gameplay meaning, lifetime and intensity tiers | Effects read in a crowded frame and in reduced-intensity mode |
| Animation principles | Weight, timing, anticipation, idle personality | Movement of different characters feels from the same world |
| Asset quality standards | Triangle, texture and draw budgets per asset tier, naming and pivots | Assets pass the import checklist on first try |
| Performance constraints | Target devices, lowest graphics level, memory limits | Representative scene measured on the lowest target device |

## Style profiles

Each profile is a starting point. Change any rule the project's identity needs and record why.

### Grounded realism

- Real-world proportions against the avatar. Materials use SurfaceAppearance or MaterialVariants with measured roughness variety.
- Lighting: Future lighting style where devices allow, motivated sources, restrained post-processing.
- Risk: uncanny or plastic surfaces, tiling at distance. Spend detail on what players touch and see up close.

### Stylized

- Exaggerate one axis, such as chunky proportions, bold shapes or saturated palette, and keep the rest disciplined.
- Hand-painted or gradient-free flat albedo, clear silhouettes, strong shape language.
- Risk: inconsistency when different sources mix. Lock outline, bevel and saturation rules.

### Low-poly

- Visible facets are the style. Keep facet size consistent across assets of similar scale.
- Flat or vertex-like coloring, few textures, palette doing most of the work. Lighting carries depth.
- Risk: muddy shading from mixed normals. Decide flat or smooth shading per asset class.

### Retro

- Pick a specific era constraint, such as limited palette, low texture resolution with Pixelated resampling, or chunky UI. Apply it everywhere including UI and audio.
- Risk: nostalgia used as an excuse for unreadable screens. Readability rules still apply.

### Minimalist

- Few shapes, few colors, generous negative space. Every element must earn its place.
- Strong typography and spacing carry hierarchy. Lighting is simple and clean.
- Risk: emptiness that reads as unfinished. Use landmark scale, rhythm and color to give direction.

### Dark cinematic

- Low key with a controlled value range. Darkness shapes the route rather than hiding it.
- Motivated practical lights, atmospheric depth, restrained color with one meaningful accent.
- Risk: unplayably dark scenes on mobile and low brightness. Test minimum tier and provide brightness or contrast settings.

## Maintaining the bible

Update it when a reviewed decision changes, not after every asset. Date each change and link the frame that proves it. Remove rules nobody follows. A rule that cannot be checked in a capture is not a rule yet.
