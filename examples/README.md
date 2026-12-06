# Examples

Small, dependency-free Luau modules that show the library's rules as running code. They use no Roblox APIs, so the same files work in Studio (`require(script.Parent.Validators)`) and under the standalone Luau CLI.

| Module | Shows | Skill |
| --- | --- | --- |
| [Validators](pure-core/Validators.luau) | Remote argument validation that rejects NaN, infinity, fractions, unknown catalog keys and wrong argument counts | `roblox-security` |
| [RateLimiter](pure-core/RateLimiter.luau) | Token bucket with an injected clock, immune to clock rollback | `roblox-security`, `roblox-networking` |
| [Migrations](pure-core/Migrations.luau) | Versioned profile migration that refuses newer or malformed data and never mutates its input | `roblox-data-stores` |
| [Motion](pure-core/Motion.luau) | Exact critically damped spring and frame-rate independent smoothing | `roblox-luau`, `roblox-characters-animation` |

The `building/` folder holds parametric part builders that return plain specs, so their geometry is tested without Studio:

| Module | Shows | Skill |
| --- | --- | --- |
| [Spec](building/Spec.luau) | Part spec type, bounds and a static audit for duplicates, tiny, invalid and default-named parts | `roblox-building` |
| [Door](building/Door.luau) | Frame, leaf, hinges and handles, hinge axis for animation, parameter validation | `roblox-building` |
| [Stairs](building/Stairs.luau) | Equal risers from a total rise, the 2 x riser + tread comfort rule, sloped stringers and rails | `roblox-building` |
| [DiningTable](building/DiningTable.luau) | Top, legs and aprons that meet exactly, fit checks | `roblox-building` |
| [Apply](building/studio/Apply.luau) | Studio-only idempotent applier. Needs the Roblox API, so CI does not analyze it. Run in Studio 0.749 on 2026-12-06: built a door, stairs and table (58 parts), audit clean, rerun left one model | `roblox-building` |

The `genres/` folder holds the tested cores that [genre blueprints](../orchestration/genre-blueprints.md) reuse:

| Module | Shows | Skill |
| --- | --- | --- |
| [Checkpoints](genres/Checkpoints.luau) | Ordered checkpoints, laps, a minimum split time against teleport skips, respawn index, immutable runs | `roblox-level-design`, `roblox-racing` |
| [Admin](genres/Admin.luau) | Command parsing with quotes, hostile line rejection, rank checks, target rank rule, audit entry | `roblox-security` |
| [Director](genres/Director.luau) | Tension, weighted event choice, cooldowns, a global gap and repeat prevention with an injected roll | `roblox-horror-director` |
| [Vehicle](genres/Vehicle.luau) | One-way suspension, saturating tire curve, friction circle, slip angle, downforce, drag and top speed in SI units | `roblox-physics`, `roblox-racing` |

Tests live in [tests/run.luau](../tests/run.luau). With the Luau CLI installed, run them from the repository root:

```powershell
luau-analyze examples/pure-core/*.luau examples/building/*.luau examples/genres/*.luau tests/run.luau
luau tests/run.luau
```

The CI workflow runs the same two commands. On 2026-12-06 the whole suite (84 checks) also passed inside Roblox Studio 0.749.0.7491426, with each `require("./X")` rewritten to `require(script.Parent.X)`. A change to a module is unverified until the suite is rerun.

Wire a validator into a remote like this. The server owns the price, so the client sends only an item key and a count:

```luau
local Validators = require(script.Parent.Validators)
local RateLimiter = require(script.Parent.RateLimiter)

local config: RateLimiter.Config = { perSecond = 3, burst = 5 }
local buckets: { [Player]: RateLimiter.Bucket } = {}
local catalog: { [string]: { price: number } } = { Sword = { price = 250 } }
local validators = { Validators.isKeyOf(catalog), Validators.isIntegerIn(1, 100) }

buyRemote.OnServerEvent:Connect(function(player: Player, ...: unknown)
	local bucket = buckets[player] or RateLimiter.newBucket(config, os.clock())
	buckets[player] = bucket
	if not RateLimiter.take(bucket, config, os.clock()) then
		return
	end
	if not Validators.checkArgs(validators, ...) then
		return
	end
	local itemKey, quantity = select(1, ...) :: string, select(2, ...) :: number
	-- charge catalog[itemKey].price * quantity on the server, then grant
end)
```

Remove `buckets[player]` on `Players.PlayerRemoving`. Authorization, stock and durable grants stay with the owning system.
