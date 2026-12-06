--!strict
-- Vehicle dynamics building blocks in SI units (metres, newtons, kilograms,
-- seconds, radians). Convert studs at the edge of the engine, not in here.
-- These are simplified models for a believable arcade-to-sim car. None of the
-- default numbers describe a specific real car, so tune them from measurements.

local Vehicle = {}

Vehicle.AIR_DENSITY = 1.225 -- kg/m^3, standard sea-level air

-- Spring and damper along the suspension axis. `compression` is metres the
-- spring is squeezed (zero or less means the wheel is off the ground) and
-- `velocity` is the compression rate. A suspension can push but never pull.
function Vehicle.suspensionForce(compression: number, velocity: number, stiffness: number, damping: number): number
	if compression <= 0 then
		return 0
	end
	return math.max(0, stiffness * compression + damping * velocity)
end

-- Simplified magic-formula tire curve: force rises with slip, peaks at
-- mu * load, then falls off past the limit like a real tire. Slip is a slip
-- angle in radians (lateral) or a slip ratio (longitudinal). The result is
-- odd in slip and never exceeds mu * load.
function Vehicle.tireForce(slip: number, load: number, mu: number): number
	local stiffness, shape = 10, 1.5
	local peak = mu * math.max(load, 0)
	return peak * math.sin(shape * math.atan(stiffness * slip))
end

-- Limit combined longitudinal and lateral force to the friction circle, so
-- braking and cornering share one grip budget.
function Vehicle.frictionCircle(fx: number, fy: number, limit: number): (number, number)
	local magnitude = math.sqrt(fx * fx + fy * fy)
	if magnitude <= limit or magnitude == 0 then
		return fx, fy
	end
	local scale = limit / magnitude
	return fx * scale, fy * scale
end

-- Lateral slip angle from velocity in the car's frame. The longitudinal speed
-- is floored so a standing car does not divide by zero.
function Vehicle.slipAngle(longitudinal: number, lateral: number): number
	return math.atan2(lateral, math.max(math.abs(longitudinal), 1e-3))
end

-- `clA` is the lift coefficient times reference area (m^2), `speed` in m/s.
function Vehicle.downforce(density: number, clA: number, speed: number): number
	return 0.5 * density * clA * speed * speed
end

function Vehicle.drag(density: number, cdA: number, speed: number): number
	return 0.5 * density * cdA * speed * speed
end

-- Speed where aerodynamic drag power equals engine power. Rolling resistance
-- and drivetrain losses are ignored, so treat it as an upper bound.
function Vehicle.topSpeed(power: number, density: number, cdA: number): number
	return (2 * power / (density * cdA)) ^ (1 / 3)
end

return Vehicle
