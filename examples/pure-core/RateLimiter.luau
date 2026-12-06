--!strict
-- Token bucket with an injected clock, so behavior is reproducible in tests.
-- Pass os.clock() in production. Keep one bucket per player per action and
-- delete the player's buckets on PlayerRemoving.

export type Config = { perSecond: number, burst: number }
export type Bucket = { tokens: number, last: number }

local RateLimiter = {}

function RateLimiter.newBucket(config: Config, now: number): Bucket
	return { tokens = config.burst, last = now }
end

--- Returns true and spends `cost` tokens when enough are available.
function RateLimiter.take(bucket: Bucket, config: Config, now: number, cost: number?): boolean
	local needed = cost or 1
	if now > bucket.last then
		bucket.tokens = math.min(config.burst, bucket.tokens + (now - bucket.last) * config.perSecond)
		bucket.last = now
	end
	if bucket.tokens < needed then
		return false
	end
	bucket.tokens -= needed
	return true
end

return RateLimiter
