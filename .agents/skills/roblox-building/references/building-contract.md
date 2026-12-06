# Building contract

Read this before generating any part-built object. It sets what a finished build contains, how the generator must behave, and how to judge the result.

## Detail tiers

| Tier | Use | Part budget guide |
| --- | --- | --- |
| T1 | Seen from far away or in bulk (background props, distant buildings) | A readable silhouette, few parts |
| T2 | Normal interactive or walk-past objects | Silhouette plus structure, hardware and trim |
| T3 | Hero objects, close camera, first-person focus | Everything in T2 plus wear, small hardware and a second material |

Choose the tier from camera distance and importance, then spend parts there. Do not give T3 detail to a hallway filler.

## Minimum content per object (T2)

- **Door.** Two jambs, a head, a leaf that clears the opening by a small gap, three hinges on the hinge axis, a handle on both faces, a pivot on the hinge axis for opening. Hero adds a threshold, a door stop and a lock plate.
- **Window.** Recessed frame, glass part with transparency, sill and lintel. Real holes use wall segments around the opening, never subtraction.
- **Wall.** Base plinth, field, cap, and a treatment at corners. Break long walls with joints or panels.
- **Stairs.** Equal risers, treads with a nosing, risers, stringers, rails and posts. Check the comfort rule: 2 x riser + tread between about 60 and 64 cm.
- **Furniture.** Tapered or squared legs that meet the underside of the top, apron rails, visible thickness, small gaps between separate pieces.
- **Room.** Floor finish, baseboard, wall treatment, ceiling treatment, and three light layers (ambient, key, accent). Furniture in clusters, not along walls only.
- **Vehicle or prop.** Parts grouped in named models, a deliberate pivot, three material roles, wear only at contact points and edges.

## Form discipline

- Build large to small from one proportion unit and write sizes as multiples of it.
- Every tall mass has a base treatment and a top treatment.
- Manufactured objects vary in color tone, never in geometry jitter. Irregularity belongs to natural things.
- Keep panel gaps small and consistent. Keep structural parts thick enough to be seen from the camera.
- A silhouette should read from a long distance in three adjectives and one shape.
- Exaggerate small interactive parts (handles, keys, tiles) so they read, and state the factor.

## Generator rules

1. Every dimension is a named parameter with a validated default. Retuning means changing a parameter, not editing coordinates.
2. Positions come from computed expressions, not pasted numbers.
3. The result is specs first, instances second. Test the specs, apply them with the shared applier.
4. Use a tag per generator and remove the previous output before building so reruns are safe.
5. Anchor everything static. Turn collisions off for trim, hardware and detail. Turn `CanQuery` off for decor so raycasts ignore it.
6. Name every part. Group sub-assemblies by role. Set a deliberate pivot, with the door on its hinge axis and a piece at its base centre.
7. Use a fixed random seed when randomness is allowed, so a run is repeatable.
8. `execute_luau` style calls share no state. Paste the modules a call needs, or store them once as ModuleScripts when the project allows it.

## Audit and captures

Run the static audit on the specs (`Spec.audit`) and the read-only in-Studio audit from the scale reference. Pass criteria: no duplicates, no default names, no degenerate or tiny parts, extents equal the plan.

Then take three captures and judge only what they can show:

1. **Wide.** Camera 25 to 35 studs away and a little above the focal point. Judge proportion and silhouette.
2. **Three-quarter.** 45 degrees, eye height plus 2, about 12 studs. Judge material variety, gaps and floating parts.
3. **Close.** 3 to 5 studs on the densest detail. Judge hardware, joints and edges.

Hero or lighting work adds a night capture and a grayscale check. A build that was never captured is Authored, not accepted.

## Limits

Primitive parts cannot sculpt organic forms. For a creature, a face or a sculpted knight, hand off to `roblox-modeling` or use a generation or asset tool when the session has one, and say which was used. Check which Studio tools are connected before promising a method. [Generative tools](../../../../integrations/generative-tools.md)
