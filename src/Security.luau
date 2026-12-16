local Security = {}
function Security.integer(value, minimum, maximum)
 return type(value) == "number" and value >= minimum and value <= maximum and value % 1 == 0
end
function Security.near(player, part, distance)
 if typeof(part) ~= "Instance" or not part:IsA("BasePart") then return false end
 local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
 return root ~= nil and root:IsA("BasePart") and (root.Position - part.Position).Magnitude <= distance
end
return Security
