--!strict
-- Ordered checkpoint progress for obbies, parkour and racing. Pure logic with an
-- injected clock. The server calls `reach` when a checkpoint trigger fires and
-- trusts only the returned run, never a client-supplied time or index.

export type Config = {
	checkpoints: number, -- checkpoints per lap, the last one closes the lap
	laps: number, -- 1 for an obby
	minSplitSeconds: number, -- fastest believable time between two checkpoints
}

export type Run = {
	next: number, -- the only checkpoint that counts now
	lap: number,
	startTime: number,
	lapStart: number,
	lastTime: number,
	lapTimes: { number },
	finished: boolean,
	totalTime: number?,
}

local Checkpoints = {}

local function isCount(n: any): boolean
	return type(n) == "number" and n == n and n >= 1 and n < math.huge and n % 1 == 0
end

-- Returns an error code, or nil when the configuration is usable.
function Checkpoints.validate(config: Config): string?
	if not isCount(config.checkpoints) then
		return "InvalidCheckpoints"
	end
	if not isCount(config.laps) then
		return "InvalidLaps"
	end
	local split: any = config.minSplitSeconds
	if type(split) ~= "number" or split ~= split or split < 0 or split == math.huge then
		return "InvalidMinSplit"
	end
	return nil
end

function Checkpoints.newRun(now: number): Run
	return {
		next = 1,
		lap = 1,
		startTime = now,
		lapStart = now,
		lastTime = now,
		lapTimes = {},
		finished = false,
		totalTime = nil,
	}
end

-- Never mutates `run`. Returns the updated run, or nil and a reason:
-- Finished, InvalidIndex, ClockWentBackwards, OutOfOrder, TooFast.
function Checkpoints.reach(run: Run, config: Config, index: number, now: number): (Run?, string?)
	if run.finished then
		return nil, "Finished"
	end
	local rawIndex: any = index
	if type(rawIndex) ~= "number" or rawIndex ~= rawIndex or rawIndex % 1 ~= 0 or rawIndex < 1 or rawIndex > config.checkpoints then
		return nil, "InvalidIndex"
	end
	local rawNow: any = now
	if type(rawNow) ~= "number" or rawNow ~= rawNow or rawNow < run.lastTime then
		return nil, "ClockWentBackwards"
	end
	if index ~= run.next then
		return nil, "OutOfOrder"
	end
	if now - run.lastTime < config.minSplitSeconds then
		return nil, "TooFast"
	end

	local updated: Run = {
		next = run.next,
		lap = run.lap,
		startTime = run.startTime,
		lapStart = run.lapStart,
		lastTime = now,
		lapTimes = table.clone(run.lapTimes),
		finished = false,
		totalTime = nil,
	}
	if index == config.checkpoints then
		table.insert(updated.lapTimes, now - run.lapStart)
		if run.lap >= config.laps then
			updated.finished = true
			updated.totalTime = now - run.startTime
		else
			updated.lap = run.lap + 1
			updated.next = 1
			updated.lapStart = now
		end
	else
		updated.next = run.next + 1
	end
	return updated, nil
end

-- Last checkpoint the player has passed, 0 meaning the start. Respawn them there.
function Checkpoints.lastReached(run: Run, config: Config): number
	if run.finished then
		return config.checkpoints
	end
	if run.next == 1 then
		return if run.lap == 1 then 0 else config.checkpoints
	end
	return run.next - 1
end

function Checkpoints.bestLap(run: Run): number?
	local best: number? = nil
	for _, time in run.lapTimes do
		if best == nil or time < best then
			best = time
		end
	end
	return best
end

return Checkpoints
