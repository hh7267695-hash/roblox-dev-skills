--!strict
-- Parametric door: frame, leaf, three hinges and a lever on each face.
-- The door sits in the XY plane, thickness along Z, base at y = 0, centred on x = 0.

local Spec = require("./Spec")

type Spec = Spec.Spec
type Vec = Spec.Vec

export type Params = {
	unit: number, -- studs per centimetre
	widthCm: number, -- clear opening width
	heightCm: number, -- clear opening height
	leafCm: number, -- leaf thickness
	frameCm: number, -- casing width
	depthCm: number, -- frame depth through the wall
	handleHeightCm: number,
	hingeSide: string, -- "left" or "right" as seen from +Z
}

local Door = {}

local GAP_CM = 0.4
local WOOD_FRAME = { 118, 84, 56 }
local WOOD_LEAF = { 148, 106, 70 }
local METAL = { 170, 170, 176 }

function Door.defaults(unit: number): Params
	return {
		unit = unit,
		widthCm = 90,
		heightCm = 210,
		leafCm = 4,
		frameCm = 8,
		depthCm = 14,
		handleHeightCm = 95,
		hingeSide = "left",
	}
end

local function sideSign(p: Params): number
	return if p.hingeSide == "left" then -1 else 1
end

-- Axis the leaf rotates around. Use it as the pivot for an opening animation.
function Door.hingeAxis(p: Params): Vec
	local u = p.unit
	local leafW = p.widthCm * u - 2 * GAP_CM * u
	return Spec.vec(sideSign(p) * leafW / 2, p.heightCm * u / 2, 0)
end

function Door.build(p: Params): ({ Spec }?, string?)
	local keys = { "unit", "widthCm", "heightCm", "leafCm", "frameCm", "depthCm", "handleHeightCm" }
	for _, key in keys do
		if not Spec.isPositive((p :: any)[key]) then
			return nil, "InvalidParam:" .. key
		end
	end
	if p.hingeSide ~= "left" and p.hingeSide ~= "right" then
		return nil, "InvalidHingeSide"
	end
	if p.leafCm >= p.depthCm then
		return nil, "LeafThickerThanFrame"
	end
	if p.handleHeightCm >= p.heightCm then
		return nil, "HandleAboveDoor"
	end

	local u = p.unit
	local w, h, f, d, t = p.widthCm * u, p.heightCm * u, p.frameCm * u, p.depthCm * u, p.leafCm * u
	local gap = GAP_CM * u
	local leafW, leafH = w - 2 * gap, h - 2 * gap
	local hs = sideSign(p)
	local out: { Spec } = {}

	table.insert(out, Spec.part("JambLeft", "frame", Spec.vec(f, h + f, d), Spec.vec(-(w / 2 + f / 2), (h + f) / 2, 0), "Wood", WOOD_FRAME))
	table.insert(out, Spec.part("JambRight", "frame", Spec.vec(f, h + f, d), Spec.vec(w / 2 + f / 2, (h + f) / 2, 0), "Wood", WOOD_FRAME))
	table.insert(out, Spec.part("Head", "frame", Spec.vec(w + 2 * f, f, d), Spec.vec(0, h + f / 2, 0), "Wood", WOOD_FRAME))
	table.insert(out, Spec.part("Leaf", "leaf", Spec.vec(leafW, leafH, t), Spec.vec(0, h / 2, 0), "Wood", WOOD_LEAF))

	for index, fraction in { 0.12, 0.5, 0.88 } do
		local y = gap + leafH * fraction
		table.insert(out, Spec.part("Hinge" .. tostring(index), "hardware", Spec.vec(2 * u, 10 * u, t + 0.6 * u), Spec.vec(hs * leafW / 2, y, 0), "Metal", METAL, false))
	end

	local handleX = -hs * (leafW / 2 - 7 * u)
	local handleY = p.handleHeightCm * u
	for _, face in { { "Front", 1 }, { "Back", -1 } } do
		local label = face[1] :: string
		local sign = face[2] :: number
		table.insert(out, Spec.part("Handle" .. label, "hardware", Spec.vec(12 * u, 2.5 * u, 4 * u), Spec.vec(handleX, handleY, sign * (t / 2 + 2 * u)), "Metal", METAL, false))
	end
	return out, nil
end

return Door
