--!strict
-- Parametric straight stair. It climbs along +Z from y = 0, centred on x = 0.
-- Step geometry follows the architectural rule 2 * riser + tread = 60 to 64 cm.

local Spec = require("./Spec")

type Spec = Spec.Spec

export type Params = {
	unit: number, -- studs per centimetre
	totalRiseCm: number,
	widthCm: number,
	preferredRiserCm: number,
	blondelCm: number, -- target for 2 * riser + tread
	nosingCm: number,
	treadCm: number, -- tread board thickness
	railHeightCm: number,
}

export type Plan = { count: number, riserCm: number, treadCm: number }

local Stairs = {}

local WOOD = { 150, 110, 74 }
local WOOD_DARK = { 104, 74, 50 }
local METAL = { 60, 60, 64 }

function Stairs.defaults(unit: number): Params
	return {
		unit = unit,
		totalRiseCm = 270,
		widthCm = 100,
		preferredRiserCm = 17,
		blondelCm = 63,
		nosingCm = 2.5,
		treadCm = 4,
		railHeightCm = 90,
	}
end

-- Choose a whole number of equal risers, then derive the tread depth.
function Stairs.plan(totalRiseCm: number, preferredRiserCm: number, blondelCm: number): (Plan?, string?)
	if not (Spec.isPositive(totalRiseCm) and Spec.isPositive(preferredRiserCm) and Spec.isPositive(blondelCm)) then
		return nil, "InvalidParam"
	end
	local count = math.max(1, math.floor(totalRiseCm / preferredRiserCm + 0.5))
	local riser = totalRiseCm / count
	local tread = blondelCm - 2 * riser
	if riser < 10 or riser > 20 then
		return nil, "RiserOutOfRange"
	end
	if tread < 22 or tread > 35 then
		return nil, "TreadOutOfRange"
	end
	return { count = count, riserCm = riser, treadCm = tread }, nil
end

function Stairs.build(p: Params): ({ Spec }?, string?)
	local keys = { "unit", "widthCm", "nosingCm", "treadCm", "railHeightCm" }
	for _, key in keys do
		if not Spec.isPositive((p :: any)[key]) then
			return nil, "InvalidParam:" .. key
		end
	end
	local plan, err = Stairs.plan(p.totalRiseCm, p.preferredRiserCm, p.blondelCm)
	if plan == nil then
		return nil, err
	end

	local u = p.unit
	local r, run = plan.riserCm * u, plan.treadCm * u
	local w, board, nose = p.widthCm * u, p.treadCm * u, p.nosingCm * u
	local riserPlate = 2 * u
	local out: { Spec } = {}

	for i = 1, plan.count do
		local depth = run + nose
		local start = (i - 1) * run - nose
		table.insert(out, Spec.part("Tread" .. tostring(i), "tread", Spec.vec(w, board, depth), Spec.vec(0, i * r - board / 2, start + depth / 2), "Wood", WOOD))
		table.insert(out, Spec.part("Riser" .. tostring(i), "riser", Spec.vec(w, r - board, riserPlate), Spec.vec(0, ((i - 1) * r + i * r - board) / 2, (i - 1) * run + riserPlate / 2), "Wood", WOOD_DARK))
	end

	local totalRun, totalRise = plan.count * run, plan.count * r
	local length = math.sqrt(totalRun * totalRun + totalRise * totalRise)
	local angle = math.deg(math.atan2(totalRise, totalRun))
	local railY = p.railHeightCm * u

	for _, side in { { "Left", -1 }, { "Right", 1 } } do
		local label = side[1] :: string
		local sign = side[2] :: number
		local stringer = Spec.part("Stringer" .. label, "stringer", Spec.vec(4 * u, 22 * u, length), Spec.vec(sign * (w / 2 - 2 * u), totalRise / 2 - 3 * u, totalRun / 2), "Wood", WOOD_DARK)
		stringer.rot = Spec.vec(-angle, 0, 0)
		table.insert(out, stringer)

		local rail = Spec.part("Rail" .. label, "rail", Spec.vec(3 * u, 3 * u, length), Spec.vec(sign * (w / 2 - 1.5 * u), totalRise / 2 + railY, totalRun / 2), "Wood", WOOD)
		rail.rot = Spec.vec(-angle, 0, 0)
		table.insert(out, rail)

		table.insert(out, Spec.part("PostBottom" .. label, "post", Spec.vec(6 * u, railY, 6 * u), Spec.vec(sign * (w / 2 - 3 * u), railY / 2, 3 * u), "Wood", WOOD_DARK))
		table.insert(out, Spec.part("PostTop" .. label, "post", Spec.vec(6 * u, railY, 6 * u), Spec.vec(sign * (w / 2 - 3 * u), totalRise + railY / 2, totalRun - 3 * u), "Wood", WOOD_DARK))
	end
	return out, nil
end

return Stairs
