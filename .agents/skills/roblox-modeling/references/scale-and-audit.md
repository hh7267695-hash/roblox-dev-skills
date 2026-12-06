# Scale planning and build audit

Read this when building from primitives or modular kits in Studio, or when scale looks wrong. For parametric generators of doors, stairs and furniture, continue in `roblox-building`. Wrong scale is the most common reason a build reads as a gray block.

## Choose and record a scale

Creator Hub pages checked on 2026-12-05 state no official stud-to-meter conversion, no default R15 height in studs and no standard door or stair dimensions. Treat every number below as a planning convention, not a platform fact.

1. Measure the project's own avatar in Studio first: `character:GetExtentsSize()` of the actual rig in the actual game. Use it as the unit of truth.
2. If no convention exists, many builders plan with about 0.28 m per stud. This is a community habit, so record the chosen value in `ART_BIBLE.md` and keep it fixed.
3. Size doors, steps and furniture from the avatar, not from real centimeters. A door should clear the avatar's height with margin and be wide enough for its movement and camera.
4. Exaggerate tiny interactive things (handles, keys, tiles, pieces) so they read at camera distance, and state the factor.

## Starting proportions relative to the avatar

Use these as first guesses, then adjust by walking the space.

| Element | Starting rule |
| --- | --- |
| Doorway | Height about 1.3 to 1.5 times avatar height, width about 0.7 to 1.0 times avatar height |
| Ceiling | At least 1.6 times avatar height for rooms, higher where the camera sits behind the avatar |
| Step rise | Small enough for the avatar to walk or climb without jumping, tested in play |
| Corridor width | Wide enough for two avatars to pass plus camera clearance, tested with the real camera |
| Chair seat | About the knee height of the avatar |
| Table | About the hip height of the avatar |

Verify with a playtest walk with the real camera, not by numbers alone.

## Construction habits that read as quality

- Give every vertical mass a base and a top treatment, such as a plinth and a cap.
- Use panel gaps and frames instead of flat slabs. Keep gaps small and consistent.
- Vary color tone slightly, not geometry, on manufactured objects. Irregularity belongs on natural things.
- Put wear on contact points, edges and floors near doors, not uniformly.
- Build large to small from one proportion unit, such as door width, and write sizes as multiples of it.

## Read-only audit script

Paste into a Studio script execution with `ROOT` set to the model to check. It changes nothing and returns one line. Run it once after a build, then fix issues in one pass.

```luau
local ROOT = workspace:FindFirstChild("BuildRoot") -- replace with the model to audit
assert(ROOT, "audit root not found")

local parts, unnamed, unanchored, tiny, duplicates = 0, 0, 0, 0, 0
local seen: { [string]: boolean } = {}
local low = Vector3.new(math.huge, math.huge, math.huge)
local high = Vector3.new(-math.huge, -math.huge, -math.huge)

for _, instance in ROOT:GetDescendants() do
	if instance:IsA("BasePart") then
		parts += 1
		if instance.Name == "Part" or instance.Name == "MeshPart" then
			unnamed += 1
		end
		if not instance.Anchored then
			unanchored += 1
		end
		if instance.Size.Magnitude < 0.2 then
			tiny += 1
		end
		local cf, size = instance.CFrame, instance.Size
		local key = string.format("%.2f|%.2f|%.2f|%.2f|%.2f|%.2f", cf.X, cf.Y, cf.Z, size.X, size.Y, size.Z)
		if seen[key] then
			duplicates += 1
		end
		seen[key] = true
		local half = size / 2
		low = Vector3.new(math.min(low.X, cf.X - half.X), math.min(low.Y, cf.Y - half.Y), math.min(low.Z, cf.Z - half.Z))
		high = Vector3.new(math.max(high.X, cf.X + half.X), math.max(high.Y, cf.Y + half.Y), math.max(high.Z, cf.Z + half.Z))
	end
end

return string.format(
	"parts=%d unnamed=%d unanchored=%d tiny=%d duplicates=%d extents=%s",
	parts, unnamed, unanchored, tiny, duplicates, tostring(high - low)
)
```

The extents use part center and size, so rotated parts are approximated. Pass criteria: no unnamed parts, no duplicates, anchoring matches intent, extents match the plan. Judge floating and intersecting parts in captures from three angles, because this audit cannot see them. This script was authored but not run in this session.
