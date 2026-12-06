--!strict
-- Standalone tests for examples/pure-core. Run from the repository root with the
-- Luau CLI: `luau tests/run.luau`. Exits with an error when any check fails.

local Validators = require("../examples/pure-core/Validators")
local RateLimiter = require("../examples/pure-core/RateLimiter")
local Migrations = require("../examples/pure-core/Migrations")
local Motion = require("../examples/pure-core/Motion")
local Spec = require("../examples/building/Spec")
local Door = require("../examples/building/Door")
local Stairs = require("../examples/building/Stairs")
local DiningTable = require("../examples/building/DiningTable")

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

-- Building: Spec, Door, Stairs, DiningTable
local function near(a: number, b: number): boolean
	return math.abs(a - b) < 1e-6
end

local u = Spec.DEFAULT_STUDS_PER_CM
check("studsPerCm from avatar", near(Spec.studsPerCm(5.5, 154), 5.5 / 154))
check("isPositive rejects NaN, inf, zero, string", not Spec.isPositive(nan) and not Spec.isPositive(math.huge) and not Spec.isPositive(0) and not Spec.isPositive("1"))

local dirty = {
	Spec.part("Part", "x", Spec.vec(1, 1, 1), Spec.vec(0, 0, 0), "Wood", { 1, 1, 1 }),
	Spec.part("A", "x", Spec.vec(1, 1, 1), Spec.vec(0, 0, 0), "Wood", { 1, 1, 1 }),
	Spec.part("B", "x", Spec.vec(1, 1, 1), Spec.vec(0, 0, 0), "Wood", { 1, 1, 1 }),
	Spec.part("C", "x", Spec.vec(0, 1, 1), Spec.vec(0, 0, 0), "Wood", { 1, 1, 1 }),
	Spec.part("D", "x", Spec.vec(0.01, 1, 1), Spec.vec(5, 0, 0), "Wood", { 1, 1, 1 }),
}
local dirtyReport = Spec.audit(dirty)
check("audit finds both copies of a duplicated part", dirtyReport.duplicates == 2)
check("audit finds invalid size", dirtyReport.invalid == 1)
check("audit finds tiny part", dirtyReport.tiny == 1)
check("audit finds default name", dirtyReport.unnamed == 1)

local doorParams = Door.defaults(u)
local door, doorErr = Door.build(doorParams)
check("door builds", door ~= nil and doorErr == nil)
if door then
	local report = Spec.audit(door)
	check("door audit is clean", #report.problems == 0)
	check("door has 3 frame, 1 leaf, 3 hinges, 2 handles", #door == 9)
	local lo, hi = Spec.bounds(door)
	check("door frame height = opening + head", near(hi.y - lo.y, (210 + 8) * u))
	check("door frame width = opening + casings", near(hi.x - lo.x, (90 + 16) * u))
	local leaf = door[4]
	check("leaf is the Leaf part", leaf.name == "Leaf")
	check("leaf leaves a clearance gap", leaf.size.x < 90 * u and leaf.size.y < 210 * u)
	check("hinge axis sits on the left edge", near(Door.hingeAxis(doorParams).x, -leaf.size.x / 2))
	local right = Door.defaults(u)
	right.hingeSide = "right"
	check("right hinge mirrors the axis", near(Door.hingeAxis(right).x, leaf.size.x / 2))
	local bigDoor = Door.build(Door.defaults(u * 2))
	local bigLo, bigHi = Spec.bounds(bigDoor or {})
	check("door scales linearly with unit", near(bigHi.y - bigLo.y, 2 * (hi.y - lo.y)))
	local handleFront = door[8]
	check("handle height follows the parameter", near(handleFront.pos.y, 95 * u))
end
local badDoor = Door.defaults(u)
badDoor.widthCm = nan
local _, badDoorErr = Door.build(badDoor)
check("door rejects NaN width", badDoorErr == "InvalidParam:widthCm")
badDoor = Door.defaults(u)
badDoor.hingeSide = "top"
local _, sideErr = Door.build(badDoor)
check("door rejects unknown hinge side", sideErr == "InvalidHingeSide")
badDoor = Door.defaults(u)
badDoor.leafCm = 20
local _, leafErr = Door.build(badDoor)
check("door rejects leaf thicker than frame", leafErr == "LeafThickerThanFrame")

local plan = Stairs.plan(270, 17, 63)
check("stair plan exists", plan ~= nil)
if plan then
	check("stair count is rounded from preferred riser", plan.count == 16)
	check("risers sum to the total rise", near(plan.count * plan.riserCm, 270))
	check("2 * riser + tread equals the target", near(2 * plan.riserCm + plan.treadCm, 63))
end
local _, steepErr = Stairs.plan(270, 30, 63)
check("stair plan rejects a riser over 20 cm", steepErr == "RiserOutOfRange")
local _, shallowErr = Stairs.plan(270, 17, 80)
check("stair plan rejects a tread over 35 cm", shallowErr == "TreadOutOfRange")
local _, zeroErr = Stairs.plan(0, 17, 63)
check("stair plan rejects zero rise", zeroErr == "InvalidParam")

local stairParams = Stairs.defaults(u)
local stairs, stairsErr = Stairs.build(stairParams)
check("stairs build", stairs ~= nil and stairsErr == nil)
if stairs and plan then
	check("stairs audit is clean", #Spec.audit(stairs).problems == 0)
	check("stair part count", #stairs == plan.count * 2 + 2 * 4)
	local lastTread = stairs[plan.count * 2 - 1]
	check("last tread top equals total rise", near(lastTread.pos.y + lastTread.size.y / 2, 270 * u))
	local firstTread = stairs[1]
	check("first tread top equals one riser", near(firstTread.pos.y + firstTread.size.y / 2, plan.riserCm * u))
	local stringer = stairs[plan.count * 2 + 1]
	local run = plan.count * plan.treadCm * u
	local rise = 270 * u
	check("stringer length spans the slope", near(stringer.size.z, math.sqrt(run * run + rise * rise)))
	check("stringer tilts up along the climb", stringer.rot.x < 0 and near(math.tan(math.rad(-stringer.rot.x)), plan.riserCm / plan.treadCm))
end
local lowStairs = Stairs.defaults(u)
lowStairs.totalRiseCm = 17
local oneStep = Stairs.build(lowStairs)
check("a single step still builds", oneStep ~= nil)

local tableParams = DiningTable.defaults(u)
local dining, diningErr = DiningTable.build(tableParams)
check("table builds", dining ~= nil and diningErr == nil)
if dining then
	check("table audit is clean", #Spec.audit(dining).problems == 0)
	check("table has top, four legs, four aprons", #dining == 9)
	local lo, hi = Spec.bounds(dining)
	check("table stands on the ground", near(lo.y, 0))
	check("table height matches the parameter", near(hi.y, 75 * u))
	check("table top width matches the parameter", near(hi.x - lo.x, 90 * u))
	local legTop = dining[2].pos.y + dining[2].size.y / 2
	local topBottom = dining[1].pos.y - dining[1].size.y / 2
	check("legs meet the underside of the top", near(legTop, topBottom))
	check("legs are symmetric", near(dining[2].pos.x, -dining[3].pos.x))
end
local wide = DiningTable.defaults(u)
wide.legCm = 50
local _, legsErr = DiningTable.build(wide)
check("table rejects legs that do not fit", legsErr == "LegsDoNotFit")
local flat = DiningTable.defaults(u)
flat.heightCm = 8
local _, flatErr = DiningTable.build(flat)
check("table rejects top and apron taller than the table", flatErr == "TopAndApronExceedHeight")

print(`{checks - failures}/{checks} checks passed`)
if failures > 0 then
	error(`{failures} check(s) failed`)
end
