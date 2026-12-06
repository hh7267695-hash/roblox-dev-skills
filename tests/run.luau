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
local Checkpoints = require("../examples/genres/Checkpoints")
local Admin = require("../examples/genres/Admin")
local Director = require("../examples/genres/Director")
local Vehicle = require("../examples/genres/Vehicle")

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

local function near(a: number, b: number): boolean
	return math.abs(a - b) < 1e-6
end

-- Building: Spec, Door, Stairs, DiningTable
do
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

end

-- Genres: Checkpoints (obby and racing)
do
local lapConfig: Checkpoints.Config = { checkpoints = 3, laps = 2, minSplitSeconds = 1 }
check("checkpoint config is valid", Checkpoints.validate(lapConfig) == nil)
check("zero checkpoints is invalid", Checkpoints.validate({ checkpoints = 0, laps = 1, minSplitSeconds = 0 }) == "InvalidCheckpoints")
check("fractional laps is invalid", Checkpoints.validate({ checkpoints = 3, laps = 1.5, minSplitSeconds = 0 }) == "InvalidLaps")
check("negative split is invalid", Checkpoints.validate({ checkpoints = 3, laps = 1, minSplitSeconds = -1 }) == "InvalidMinSplit")
check("NaN split is invalid", Checkpoints.validate({ checkpoints = 3, laps = 1, minSplitSeconds = nan }) == "InvalidMinSplit")

local function reachOk(run: Checkpoints.Run, index: number, now: number): Checkpoints.Run
	local updated, err = Checkpoints.reach(run, lapConfig, index, now)
	assert(updated, err)
	return updated
end

local start = Checkpoints.newRun(0)
local _, skipErr = Checkpoints.reach(start, lapConfig, 2, 5)
check("skipping a checkpoint is refused", skipErr == "OutOfOrder")
local _, fastErr = Checkpoints.reach(start, lapConfig, 1, 0.5)
check("a too fast split is refused", fastErr == "TooFast")
local _, zeroIndexErr = Checkpoints.reach(start, lapConfig, 0, 5)
local _, highIndexErr = Checkpoints.reach(start, lapConfig, 4, 5)
local _, fractionErr = Checkpoints.reach(start, lapConfig, 1.5, 5)
local _, nanIndexErr = Checkpoints.reach(start, lapConfig, nan, 5)
check("invalid checkpoint indexes are refused", zeroIndexErr == "InvalidIndex" and highIndexErr == "InvalidIndex" and fractionErr == "InvalidIndex" and nanIndexErr == "InvalidIndex")

local atOne = reachOk(start, 1, 10)
check("reaching the next checkpoint advances", atOne.next == 2 and Checkpoints.lastReached(atOne, lapConfig) == 1)
check("reach never mutates the input run", start.next == 1 and start.lastTime == 0 and #start.lapTimes == 0)
local _, backwardsErr = Checkpoints.reach(atOne, lapConfig, 2, 5)
check("a clock that went backwards is refused", backwardsErr == "ClockWentBackwards")

local lapOne = reachOk(reachOk(atOne, 2, 20), 3, 30)
check("closing the lap records its time and wraps", lapOne.lap == 2 and lapOne.next == 1 and lapOne.lapTimes[1] == 30)
check("respawn after a lap points at the last checkpoint", Checkpoints.lastReached(lapOne, lapConfig) == 3)
local done = reachOk(reachOk(reachOk(lapOne, 1, 40), 2, 50), 3, 55)
check("the final lap finishes the run", done.finished and done.totalTime == 55 and #done.lapTimes == 2)
check("best lap is the fastest lap", Checkpoints.bestLap(done) == 25)
local _, finishedErr = Checkpoints.reach(done, lapConfig, 1, 60)
check("a finished run accepts nothing more", finishedErr == "Finished")
local obby: Checkpoints.Config = { checkpoints = 2, laps = 1, minSplitSeconds = 0 }
local obbyDone = Checkpoints.reach(Checkpoints.newRun(0), obby, 1, 1)
check("an obby run before the last stage respawns at the previous stage", obbyDone ~= nil and Checkpoints.lastReached(obbyDone, obby) == 1)
check("a new run respawns at the start", Checkpoints.lastReached(start, lapConfig) == 0)

end

-- Genres: Admin
do
local registry: Admin.Registry = {
	kick = { minRank = 2, minArgs = 1, maxArgs = 2, targetsPlayer = true },
	announce = { minRank = 3, minArgs = 1, maxArgs = 8, targetsPlayer = false },
	help = { minRank = 0, minArgs = 0, maxArgs = 0, targetsPlayer = false },
}
local parsed = Admin.parse(":kick bob griefing")
check("parse splits name and args", parsed ~= nil and parsed.name == "kick" and #parsed.args == 2 and parsed.args[1] == "bob")
local quoted = Admin.parse(':announce "server restarts soon" now')
check("quotes group words", quoted ~= nil and #quoted.args == 2 and quoted.args[1] == "server restarts soon")
local upper = Admin.parse(":KICK bob")
check("command names are lowercased", upper ~= nil and upper.name == "kick")
local _, noPrefixErr = Admin.parse("kick bob")
local _, emptyErr = Admin.parse(":   ")
local _, longErr = Admin.parse(":" .. string.rep("a", 250))
local _, controlErr = Admin.parse(":kick bob\nannounce hi")
local _, quoteErr = Admin.parse(':announce "oops')
local _, manyErr = Admin.parse(":help 1 2 3 4 5 6 7 8 9")
local _, typeErr = Admin.parse(5 :: any)
check("hostile lines are refused", noPrefixErr == "NoPrefix" and emptyErr == "Empty" and longErr == "TooLong" and controlErr == "ControlCharacter" and quoteErr == "UnclosedQuote" and manyErr == "TooManyArgs" and typeErr == "NotAString")

local okKick = Admin.authorize(registry, 2, 1, ":kick bob")
check("a ranked actor can act on a lower rank", okKick ~= nil)
local _, lowRankErr = Admin.authorize(registry, 1, 0, ":kick bob")
check("a low rank is forbidden", lowRankErr == "Forbidden")
local _, equalErr = Admin.authorize(registry, 2, 2, ":kick bob")
local _, higherErr = Admin.authorize(registry, 2, 3, ":kick bob")
check("an equal or higher rank target is refused", equalErr == "TargetOutranks" and higherErr == "TargetOutranks")
local _, targetMissingErr = Admin.authorize(registry, 2, nil, ":kick bob")
check("a targeting command needs a target rank", targetMissingErr == "TargetRequired")
local _, argCountErr = Admin.authorize(registry, 2, 1, ":kick")
check("a wrong argument count is refused", argCountErr == "BadArgCount")
local _, unknownErr = Admin.authorize(registry, 9, nil, ":explode")
check("an unknown command is refused", unknownErr == "UnknownCommand")
local _, nanRankErr = Admin.authorize(registry, nan, 0, ":kick bob")
check("a NaN rank is forbidden", nanRankErr == "Forbidden")
local entry = Admin.record(7, parsed :: Admin.Command, 100)
check("an audit entry copies the arguments", entry.actor == 7 and entry.name == "kick" and entry.at == 100 and entry.args ~= (parsed :: Admin.Command).args)

end

-- Genres: Director
do
local events: { Director.Event } = {
	{ id = "knock", weight = 3, cooldown = 30, minTension = 0.2, cost = 0.3 },
	{ id = "whisper", weight = 1, cooldown = 10, minTension = 0, cost = 0.1 },
	{ id = "scare", weight = 2, cooldown = 60, minTension = 0.5, cost = 0.7 },
}
local directorConfig: Director.Config = { minGap = 5 }
local calm = Director.newState()
check("a calm player only gets low tension events", Director.pick(events, calm, directorConfig, 100, 0.5) == "whisper")
local tense = Director.tick(calm, 10, 0.1, 1)
check("tension rises with time and stops at the ceiling", tense.tension == 1 and calm.tension == 0 and Director.tick(tense, 100, 0.1, 1).tension == 1)

local counts: { [string]: number } = { knock = 0, whisper = 0, scare = 0 }
for i = 0, 599 do
	local id = Director.pick(events, tense, directorConfig, 100, (i + 0.5) / 600)
	if id ~= nil then
		counts[id] += 1
	end
end
check("selection follows the weights", counts.knock == 300 and counts.whisper == 100 and counts.scare == 200)
local _, rollOneErr = Director.pick(events, tense, directorConfig, 100, 1)
local _, rollNanErr = Director.pick(events, tense, directorConfig, 100, nan)
check("invalid rolls are refused", rollOneErr == "InvalidRoll" and rollNanErr == "InvalidRoll")

local afterKnock = Director.commit(tense, events[1], 100)
check("firing releases tension and records the time", near(afterKnock.tension, 0.7) and afterKnock.lastFired.knock == 100 and tense.tension == 1 and tense.lastFired.knock == nil)
local _, gapErr = Director.pick(events, afterKnock, directorConfig, 103, 0.5)
check("the global gap blocks back to back events", gapErr == "NoneEligible")
check("a cooling event is not eligible", #Director.eligible(events, afterKnock, directorConfig, 106) == 2)
local afterWhisper = Director.commit(afterKnock, events[2], 106)
check("the same event does not repeat while others are eligible", Director.pick(events, afterWhisper, directorConfig, 120, 0.1) == "scare")
local soloEvents: { Director.Event } = { events[2] }
check("a lone event may repeat", Director.pick(soloEvents, afterWhisper, directorConfig, 120, 0.1) == "whisper")
check("tension never goes below zero", Director.commit(Director.newState(), events[3], 1).tension == 0)

end

-- Genres: Vehicle
do
check("an airborne wheel gives no spring force", Vehicle.suspensionForce(-0.1, 0, 50000, 3000) == 0)
check("spring force follows compression", near(Vehicle.suspensionForce(0.05, 0, 50000, 3000), 2500))
check("a suspension never pulls", Vehicle.suspensionForce(0.01, -1, 50000, 3000) == 0)
check("no slip gives no tire force", Vehicle.tireForce(0, 4000, 1.5) == 0)
check("tire force is odd in slip", near(Vehicle.tireForce(0.1, 4000, 1.5), -Vehicle.tireForce(-0.1, 4000, 1.5)))
check("tire force scales with load", near(Vehicle.tireForce(0.1, 8000, 1.5), 2 * Vehicle.tireForce(0.1, 4000, 1.5)))
check("no load gives no tire force", Vehicle.tireForce(0.1, 0, 1.5) == 0 and Vehicle.tireForce(0.1, -500, 1.5) == 0)
local bestForce, withinLimit = 0, true
for i = -1000, 1000 do
	local force = Vehicle.tireForce(i / 1000, 4000, 1.5)
	bestForce = math.max(bestForce, force)
	if math.abs(force) > 1.5 * 4000 + 1e-9 then
		withinLimit = false
	end
end
check("tire force never exceeds mu times load", withinLimit)
check("tire force peaks at mu times load", near(bestForce, 6000) or math.abs(bestForce - 6000) < 1)
check("a tire past its limit gives less than at the peak", Vehicle.tireForce(1, 4000, 1.5) < Vehicle.tireForce(0.17, 4000, 1.5))
local keepX, keepY = Vehicle.frictionCircle(3, 4, 10)
check("inside the friction circle forces are unchanged", keepX == 3 and keepY == 4)
local clipX, clipY = Vehicle.frictionCircle(30, 40, 10)
check("outside the friction circle forces shrink to the limit", near(clipX, 6) and near(clipY, 8))
local zeroX, zeroY = Vehicle.frictionCircle(0, 0, 10)
check("a zero force stays zero", zeroX == 0 and zeroY == 0)
check("slip angle is zero when driving straight", Vehicle.slipAngle(20, 0) == 0)
check("slip angle follows lateral speed", near(Vehicle.slipAngle(20, 2), math.atan2(2, 20)) and near(Vehicle.slipAngle(-20, 2), math.atan2(2, 20)))
check("slip angle is finite at a standstill", Spec.isFinite(Vehicle.slipAngle(0, 0)) and Spec.isFinite(Vehicle.slipAngle(0, 1)))
check("downforce grows with the square of speed", near(Vehicle.downforce(Vehicle.AIR_DENSITY, 3, 80), 4 * Vehicle.downforce(Vehicle.AIR_DENSITY, 3, 40)))
local power = 600000
local vmax = Vehicle.topSpeed(power, Vehicle.AIR_DENSITY, 0.9)
check("drag power at top speed equals engine power", math.abs(Vehicle.drag(Vehicle.AIR_DENSITY, 0.9, vmax) * vmax - power) < 1e-3)
end

print(`{checks - failures}/{checks} checks passed`)
if failures > 0 then
	error(`{failures} check(s) failed`)
end
