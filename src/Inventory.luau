--!strict
local Inventory = {}
Inventory.__index = Inventory
local function positive(n: number): boolean
 return type(n) == "number" and n > 0 and n <= 9007199254740991 and n % 1 == 0
end
function Inventory.new(capacity: number)
 assert(positive(capacity), "Invalid capacity")
 return setmetatable({_capacity = capacity, _used = 0, _items = {} :: {[string]: number}}, Inventory)
end
function Inventory.count(self, id: string): number
 return self._items[id] or 0
end
function Inventory.add(self, id: string, amount: number): boolean
 if type(id) ~= "string" or #id == 0 or #id > 128 or not positive(amount) or amount > self._capacity - self._used then return false end
 self._items[id] = self:count(id) + amount
 self._used += amount
 return true
end
function Inventory.remove(self, id: string, amount: number): boolean
 if type(id) ~= "string" or not positive(amount) or amount > self:count(id) then return false end
 local remaining = self:count(id) - amount
 self._items[id] = if remaining > 0 then remaining else nil
 self._used -= amount
 return true
end
return Inventory
