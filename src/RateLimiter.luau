--!strict
local RateLimiter = {}
RateLimiter.__index = RateLimiter
function RateLimiter.new(capacity: number, refillPerSecond: number)
 assert(capacity >= 1 and capacity < math.huge and refillPerSecond > 0 and refillPerSecond < math.huge, "Invalid rate")
 return setmetatable({_capacity = capacity, _rate = refillPerSecond, _buckets = {} :: {[number]: {tokens: number, time: number}}}, RateLimiter)
end
function RateLimiter.allow(self, userId: number): boolean
 local now = os.clock()
 local bucket = self._buckets[userId]
 if not bucket then
  bucket = {tokens = self._capacity, time = now}
  self._buckets[userId] = bucket
 end
 bucket.tokens = math.min(self._capacity, bucket.tokens + math.max(0, now - bucket.time) * self._rate)
 bucket.time = now
 if bucket.tokens < 1 then return false end
 bucket.tokens -= 1
 return true
end
function RateLimiter.remove(self, userId: number)
 self._buckets[userId] = nil
end
return RateLimiter
