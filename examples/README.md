# Examples

Small, dependency-free Luau modules that show the library's rules as running code. They use no Roblox APIs, so the same files work in Studio (`require(script.Parent.Validators)`) and under the standalone Luau CLI.

| Module | Shows | Skill |
| --- | --- | --- |
| [Validators](pure-core/Validators.luau) | Remote argument validation that rejects NaN, infinity, fractions, unknown catalog keys and wrong argument counts | `roblox-security` |
| [RateLimiter](pure-core/RateLimiter.luau) | Token bucket with an injected clock, immune to clock rollback | `roblox-security`, `roblox-networking` |
| [Migrations](pure-core/Migrations.luau) | Versioned profile migration that refuses newer or malformed data and never mutates its input | `roblox-data-stores` |
| [Motion](pure-core/Motion.luau) | Exact critically damped spring and frame-rate independent smoothing | `roblox-luau`, `roblox-characters-animation` |

Tests live in [tests/run.luau](../tests/run.luau). With the Luau CLI installed, run them from the repository root:

```powershell
luau-analyze examples/pure-core/*.luau tests/run.luau
luau tests/run.luau
```

The CI workflow runs the same two commands. Until a run has passed, treat these modules as authored but not verified.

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
