--!strict
-- Parametric four-leg table with apron rails. Base at y = 0, centred on the origin.

local Spec = require("./Spec")

type Spec = Spec.Spec

export type Params = {
	unit: number, -- studs per centimetre
	widthCm: number,
	depthCm: number,
	heightCm: number,
	topCm: number, -- top thickness
	legCm: number, -- square leg side
	apronCm: number, -- apron rail height
	insetCm: number, -- how far the legs sit inside the top edge
}

local DiningTable = {}

local WOOD_TOP = { 140, 100, 66 }
local WOOD_FRAME = { 112, 78, 52 }

function DiningTable.defaults(unit: number): Params
	return {
		unit = unit,
		widthCm = 90,
		depthCm = 90,
		heightCm = 75,
		topCm = 3,
		legCm = 6,
		apronCm = 7,
		insetCm = 4,
	}
end

function DiningTable.build(p: Params): ({ Spec }?, string?)
	local keys = { "unit", "widthCm", "depthCm", "heightCm", "topCm", "legCm", "apronCm", "insetCm" }
	for _, key in keys do
		if not Spec.isPositive((p :: any)[key]) then
			return nil, "InvalidParam:" .. key
		end
	end
	if p.topCm + p.apronCm >= p.heightCm then
		return nil, "TopAndApronExceedHeight"
	end
	if p.widthCm - 2 * p.insetCm - 2 * p.legCm <= 0 or p.depthCm - 2 * p.insetCm - 2 * p.legCm <= 0 then
		return nil, "LegsDoNotFit"
	end

	local u = p.unit
	local w, d, h = p.widthCm * u, p.depthCm * u, p.heightCm * u
	local top, leg, apron, inset = p.topCm * u, p.legCm * u, p.apronCm * u, p.insetCm * u
	local legHeight = h - top
	local rail = 2 * u
	local out: { Spec } = {}

	table.insert(out, Spec.part("Top", "top", Spec.vec(w, top, d), Spec.vec(0, h - top / 2, 0), "Wood", WOOD_TOP))

	local legX = w / 2 - inset - leg / 2
	local legZ = d / 2 - inset - leg / 2
	for _, corner in { { "FrontLeft", -1, 1 }, { "FrontRight", 1, 1 }, { "BackLeft", -1, -1 }, { "BackRight", 1, -1 } } do
		local label = corner[1] :: string
		local sx = corner[2] :: number
		local sz = corner[3] :: number
		table.insert(out, Spec.part("Leg" .. label, "leg", Spec.vec(leg, legHeight, leg), Spec.vec(sx * legX, legHeight / 2, sz * legZ), "Wood", WOOD_FRAME))
	end

	local apronY = legHeight - apron / 2
	local lengthX = w - 2 * inset - 2 * leg
	local lengthZ = d - 2 * inset - 2 * leg
	for _, side in { { "Front", 1 }, { "Back", -1 } } do
		local label = side[1] :: string
		local sign = side[2] :: number
		table.insert(out, Spec.part("Apron" .. label, "apron", Spec.vec(lengthX, apron, rail), Spec.vec(0, apronY, sign * (d / 2 - inset - rail / 2)), "Wood", WOOD_FRAME))
	end
	for _, side in { { "Left", -1 }, { "Right", 1 } } do
		local label = side[1] :: string
		local sign = side[2] :: number
		table.insert(out, Spec.part("Apron" .. label, "apron", Spec.vec(rail, apron, lengthZ), Spec.vec(sign * (w / 2 - inset - rail / 2), apronY, 0), "Wood", WOOD_FRAME))
	end
	return out, nil
end

return DiningTable
