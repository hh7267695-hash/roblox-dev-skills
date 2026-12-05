# Spatial math, simulation and procedural algorithms

Read this for vectors, CFrames, rotations, interpolation, spatial queries, custom simulation and procedural generation. Primary references checked 2026-11-29: [CFrame](https://create.roblox.com/docs/reference/engine/datatypes/CFrame), [Vector3](https://create.roblox.com/docs/reference/engine/datatypes/Vector3), [WorldRoot](https://create.roblox.com/docs/reference/engine/classes/WorldRoot), [Random](https://create.roblox.com/docs/reference/engine/datatypes/Random).

## Vectors

| Question | Formula | Note |
| --- | --- | --- |
| Is B in front of A? | `a.LookVector:Dot((b - a.Position).Unit) > 0` | Compare with `math.cos(halfAngle)` for a view cone |
| Angle between directions | `math.acos(math.clamp(u:Dot(v), -1, 1))` | Both unit vectors. Clamp prevents NaN from rounding |
| Surface normal of a triangle | `(b - a):Cross(c - a).Unit` | Winding decides direction |
| Project v onto n | `n * v:Dot(n)` | `n` unit. Remove it with `v - n * v:Dot(n)` to slide along a surface |
| Reflect | `v - 2 * v:Dot(n) * n` | Use the raycast hit `Normal` |
| Flat distance | `Vector3.new(d.X, 0, d.Z).Magnitude` | For ground-plane checks |

Guard `.Unit` on zero vectors: check `Magnitude > 1e-6` first.

## CFrame essentials

A CFrame is a position plus a 3×3 rotation matrix. `XVector`, `YVector` and `ZVector` are its columns. `LookVector` is `-ZVector`.

- **Composition order matters.** `parent * offset` applies `offset` in the parent's local space. `CFrame.new(p) * rotation` rotates in place. `rotation * CFrame.new(p)` moves along rotated axes.
- **Space conversion.** `a:ToObjectSpace(b)` equals `a:Inverse() * b`. `a:PointToObjectSpace(p)` and `a:VectorToWorldSpace(v)` convert points and directions. Directions ignore translation.
- **Facing.** `CFrame.lookAt(from, to, up)`. Choose a different `up` when the direction is nearly vertical.
- **Euler conventions.** `CFrame.Angles(rx, ry, rz)` is the same as `CFrame.fromEulerAnglesXYZ`. `CFrame.fromOrientation` uses the YXZ order matching `Orientation`. Mixing conventions produces subtle errors.
- **Axis-angle.** `CFrame.fromAxisAngle(axis, angle)` and `cf:ToAxisAngle()` for rotation by a known axis.
- **Inverse.** A pure rotation's inverse is its transpose. `cf:Inverse()` handles both rotation and translation.
- **Precision drift.** Repeatedly multiplying small rotations accumulates error. Rebuild from stored angles or call `cf:Orthonormalize()` when supported.

## Quaternions

Roblox stores rotation as a matrix, but `CFrame.new(x, y, z, qX, qY, qZ, qW)` constructs from a quaternion and `CFrame:Lerp` interpolates rotation on the shortest arc. Derive a quaternion from axis-angle as `(axis * sin(θ/2), cos(θ/2))`. `q` and `-q` describe the same rotation. Flip the sign when the dot product of two quaternions is negative before interpolating manually. Use quaternions when storing, networking or blending many rotations compactly.

## Frame-rate independent motion

- Exponential smoothing: `alpha = 1 - math.exp(-sharpness * dt)`, then `current = current:Lerp(target, alpha)`. A constant alpha per frame behaves differently at 30 and 240 FPS.
- Critically damped spring, stable for any `dt`, works with numbers or `Vector3`:

~~~luau
--!strict
local function springStep(x: number, v: number, target: number, omega: number, dt: number): (number, number)
    local decay = math.exp(-omega * dt)
    local offset = x - target
    local temp = (v + omega * offset) * dt
    return target + (offset + temp) * decay, (v - omega * temp) * decay
end
~~~

- Custom integration: semi-implicit Euler (update velocity, then position) is stable enough for most gameplay. Use fixed sub-steps for stiff systems. Use engine constraints when physics must interact with other assemblies. See `roblox-physics`.
- Ballistic position: `p(t) = p0 + v0 * t + 0.5 * g * t * t` with `g = Vector3.new(0, -workspace.Gravity, 0)`. Sweep between successive positions with a raycast or shapecast so fast projectiles cannot tunnel.

## Spatial queries

- `workspace:Raycast(origin, direction, params)` returns the first hit. The direction length is the distance.
- `workspace:Blockcast`, `Spherecast` and `Shapecast` sweep a volume, which suits melee arcs, thick projectiles and ground checks.
- `workspace:GetPartBoundsInBox`, `GetPartBoundsInRadius` and `GetPartsInPart` return overlaps. Bounds queries are cheaper and coarser.
- Configure `RaycastParams` and `OverlapParams` once and reuse them. Filter with collision groups or include lists, not by post-filtering large results.

## Spatial partitioning

For many custom entities, such as NPC awareness or pickup proximity, a uniform grid avoids checking every pair.

~~~luau
--!strict
local CELL_SIZE = 32
type Grid = { [Vector3]: { [any]: true } }

local function cellOf(position: Vector3): Vector3
    return Vector3.new(
        math.floor(position.X / CELL_SIZE),
        math.floor(position.Y / CELL_SIZE),
        math.floor(position.Z / CELL_SIZE)
    )
end

local function insert(grid: Grid, entity: any, position: Vector3): Vector3
    local cell = cellOf(position)
    local bucket = grid[cell]
    if not bucket then
        bucket = {}
        grid[cell] = bucket
    end
    bucket[entity] = true
    return cell
end
~~~

`Vector3` is a value type, so equal cell coordinates index the same bucket. Store each entity's current cell, move it only when the cell changes, delete empty buckets, and query the 27 neighboring cells for a radius up to `CELL_SIZE`.

## Procedural generation

- Seed everything with `Random.new(seed)` per generator. Never share one random stream between systems that should be independently reproducible.
- `math.noise(x, y, z)` returns smooth Perlin-style noise, roughly between -1 and 1. It returns 0 when all coordinates are integers, so scale positions by a fractional frequency and offset each generator with a fractional seed such as `seed + 0.5`. Layer octaves for natural variation:

~~~luau
--!strict
local function fractalNoise(x: number, z: number, seed: number, octaves: number): number
    local total, amplitude, frequency, range = 0, 1, 1 / 64, 0
    for _ = 1, octaves do
        total += math.noise(x * frequency, z * frequency, seed + 0.5) * amplitude
        range += amplitude
        amplitude *= 0.5
        frequency *= 2
    end
    return total / range
end
~~~

- Use generation to place within authored rules, not to replace design. See [procedural level generation](../../roblox-level-design/references/procedural-generation.md) for layout methods and validation.
- Generate on the server or deterministically on both sides from a shared seed. Validate connectivity and fairness before players spawn.

## Performance notes

Avoid allocating new `Vector3`, `CFrame` or tables in per-frame loops when a few reused locals will do, but profile first. Cache `workspace` and frequently used services in locals. Batch writes with `workspace:BulkMoveTo` when moving many parts.
