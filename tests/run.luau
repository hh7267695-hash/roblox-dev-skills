--!strict
-- Standalone tests for examples/pure-core. Run from the repository root with the
-- Luau CLI: `luau tests/run.luau`. Exits with an error when any check fails.

local Validators = require("../examples/pure-core/Validators")
local RateLimiter = require("../examples/pure-core/RateLimiter")
local Migrations = require("../examples/pure-core/Migrations")
local Motion = require("../examples/pure-core/Motion")

local failures = 0
local checks = 0

local function check(name: string, condition: boolean)
	checks += 1
	if not condition then
		failures += 1
		print("FAIL: " .. name)
	end
end

local nan = 0 / 0

-- Validators
check("finite accepts 5", Validators.isFiniteNumber(5))
check("finite rejects NaN", not Validators.isFiniteNumber(nan))
check("finite rejects inf", not Validators.isFiniteNumber(math.huge))
check("finite rejects -inf", not Validators.isFiniteNumber(-math.huge))
check("finite rejects string", not Validators.isFiniteNumber("5"))

local quantity = Validators.isIntegerIn(1, 100)
check("integer accepts bounds", quantity(1) and quantity(100))
check("integer rejects out of range", not quantity(0) and not quantity(101))
check("integer rejects fraction", not quantity(1.5))
check("integer rejects NaN and inf", not quantity(nan) and not quantity(math.huge))
check("integer rejects non-number", not quantity("7") and not quantity(nil))

local name = Validators.isStringBetween(1, 5)
check("string accepts length 3", name("abc"))
check("string rejects empty and long", not name("") and not name("abcdef"))
check("string rejects number", not name(3))

local catalog = { Sword = 250, Potion = 40 }
local item = Validators.isKeyOf(catalog)
check("key accepts catalog item", item("Sword"))
check("key rejects unknown item", not item("Dragon"))
check("key rejects non-string", not item(5))

check("args accept exact match", Validators.checkArgs({ item, quantity }, "Potion", 3))
check("args reject extra argument", not Validators.checkArgs({ item, quantity }, "Potion", 3, 9))
check("args reject missing argument", not Validators.checkArgs({ item, quantity }, "Potion"))
check("args reject invalid value", not Validators.checkArgs({ item, quantity }, "Potion", -1))

-- RateLimiter
local config: RateLimiter.Config = { perSecond = 2, burst = 5 }
local bucket = RateLimiter.newBucket(config, 0)
local allowed = 0
for _ = 1, 8 do
	if RateLimiter.take(bucket, config, 0) then
		allowed += 1
	end
end
check("burst allows exactly 5", allowed == 5)
check("refills one token after 0.5s", RateLimiter.take(bucket, config, 0.5))
check("empty again immediately", not RateLimiter.take(bucket, config, 0.5))
RateLimiter.take(bucket, config, 1000)
check("refill is capped at burst", bucket.tokens <= config.burst)
local backwards = RateLimiter.newBucket(config, 10)
for _ = 1, 5 do
	RateLimiter.take(backwards, config, 10)
end
check("clock moving backwards grants nothing", not RateLimiter.take(backwards, config, 5))

-- Migrations
local legacy: Migrations.Raw = { version = 1, coins = 5, items = { "sword" } }
local migrated, reason = Migrations.migrate(legacy)
check("v1 migrates", migrated ~= nil and reason == nil)
if migrated then
	check("v1 reaches current version", migrated.version == Migrations.CURRENT_VERSION)
	check("v1 moves items to inventory", migrated.inventory[1] == "sword")
	check("v1 gets default settings", migrated.settings.music == true)
end
check("input table is not mutated", legacy.version == 1 and legacy.items ~= nil)

local current: Migrations.Raw = { version = 3, coins = 1, inventory = {}, settings = { music = false } }
local same = Migrations.migrate(current)
check("current version passes through", same ~= nil and same.settings.music == false)

local _, newer = Migrations.migrate({ version = 4 })
check("newer version is refused", newer == "NewerThanServer")
local _, invalid = Migrations.migrate({ version = "x" })
check("non-numeric version is refused", invalid == "InvalidVersion")
local _, fraction = Migrations.migrate({ version = 1.5 })
check("fractional version is refused", fraction == "InvalidVersion")
local _, shape = Migrations.migrate({ version = 2, inventory = {}, settings = { music = true } })
check("missing coins is refused", shape == "InvalidShape")

-- Motion
local x, v = 1, 0
local minimum = x
for _ = 1, 600 do
	x, v = Motion.springStep(x, v, 0, 8, 1 / 60)
	minimum = math.min(minimum, x)
end
check("spring converges", math.abs(x) < 1e-3 and math.abs(v) < 1e-3)
check("critically damped spring does not overshoot", minimum >= -1e-9)

local bigX, bigV = Motion.springStep(1, 0, 0, 8, 0.5)
local smallX, smallV = 1, 0
for _ = 1, 50 do
	smallX, smallV = Motion.springStep(smallX, smallV, 0, 8, 0.01)
end
check("one large step equals many small steps", math.abs(bigX - smallX) < 1e-9 and math.abs(bigV - smallV) < 1e-9)
check("smoothing alpha is in (0, 1)", Motion.smoothingAlpha(10, 1 / 60) > 0 and Motion.smoothingAlpha(10, 1 / 60) < 1)

print(`{checks - failures}/{checks} checks passed`)
if failures > 0 then
	error(`{failures} check(s) failed`)
end
