-- Place in ServerScriptService alongside LuauKit. In-memory demo.
local Players = game:GetService("Players")
local kit = script.Parent:WaitForChild("LuauKit")
local Economy = require(kit.Economy)
local Inventory = require(kit.Inventory)
local RateLimiter = require(kit.RateLimiter)
local Security = require(kit.Security)
local limiter = RateLimiter.new(2, 1)
local states = {}
local function setup(player)
 if states[player] then return end
 local stats = Instance.new("Folder")
 stats.Name = "leaderstats"
 stats.Parent = player
 local cents = Instance.new("IntValue")
 cents.Name = "Cents"
 cents.Parent = stats
 states[player] = {wallet = Economy.new(0), bag = Inventory.new(10), cents = cents}
end
Players.PlayerAdded:Connect(setup)
Players.PlayerRemoving:Connect(function(p) states[p] = nil; limiter:remove(p.UserId) end)
for _, p in Players:GetPlayers() do setup(p) end
local function station(name, position, callback)
 local part = Instance.new("Part")
 part.Name = name
 part.Anchored = true
 part.Size = Vector3.new(5, 2, 5)
 part.Position = position
 part.Parent = workspace
 local prompt = Instance.new("ProximityPrompt")
 prompt.ActionText = name
 prompt.MaxActivationDistance = 10
 prompt.Parent = part
 prompt.Triggered:Connect(function(p)
  if states[p] and limiter:allow(p.UserId) and Security.near(p, part, 12) then callback(states[p]) end
 end)
end
station("Collect trash", Vector3.new(0, 3, 0), function(s) s.bag:add("trash", 1) end)
station("Sell trash", Vector3.new(12, 3, 0), function(s)
 local n = s.bag:count("trash")
 if n > 0 and s.wallet:credit(n * 5) then
  assert(s.bag:remove("trash", n))
  s.cents.Value = s.wallet:balance()
 end
end)
