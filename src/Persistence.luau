-- Server only. UpdateAsync uses optimistic revision checks.
local Persistence = {}
Persistence.__index = Persistence
function Persistence.new(name)
 return setmetatable({store = game:GetService("DataStoreService"):GetDataStore(name)}, Persistence)
end
local function retry(fn)
 local err
 for i = 1, 4 do
  local ok, result = pcall(fn)
  if ok then return true, result end
  err = result
  if i < 4 then task.wait(2 ^ (i-1)) end
 end
 return false, err
end
function Persistence:load(userId)
 return retry(function() return self.store:GetAsync(tostring(userId)) end)
end
function Persistence:save(userId, data, revision)
 assert(type(data) == "table" and type(revision) == "number" and revision >= 0 and revision % 1 == 0)
 local token = game:GetService("HttpService"):GenerateGUID(false)
 local ok, result = retry(function()
  return self.store:UpdateAsync(tostring(userId), function(old)
   if old and old.token == token then return old end
   if (old and old.revision or 0) ~= revision then return nil end
   return {revision = revision + 1, data = data, token = token}
  end)
 end)
 if not ok then return false, result end
 if not result or result.token ~= token then return false, "revision conflict" end
 return true, result.revision
end
return Persistence
