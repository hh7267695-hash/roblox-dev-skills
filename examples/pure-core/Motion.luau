--!strict
-- Frame-rate independent smoothing. The critically damped spring below is the
-- exact analytic solution, so one large step equals many small steps.

local Motion = {}

--- Advance a critically damped spring one step.
--- omega is the stiffness in radians per second (larger settles faster).
--- Returns the new position and velocity.
function Motion.springStep(position: number, velocity: number, target: number, omega: number, dt: number): (number, number)
	local decay = math.exp(-omega * dt)
	local offset = position - target
	local pull = (velocity + omega * offset) * dt
	return target + (offset + pull) * decay, (velocity - omega * pull) * decay
end

--- Exponential smoothing factor to use with Lerp. Constant per second, not per frame.
function Motion.smoothingAlpha(sharpness: number, dt: number): number
	return 1 - math.exp(-sharpness * dt)
end

return Motion
