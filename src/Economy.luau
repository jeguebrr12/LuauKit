--!strict
local Economy = {}
Economy.__index = Economy
local MAX = 9007199254740991
local function valid(n: number): boolean
 return type(n) == "number" and n >= 0 and n <= MAX and n % 1 == 0
end
function Economy.new(initial: number?)
 local amount = initial or 0
 assert(valid(amount), "Invalid initial balance")
 return setmetatable({_balance = amount}, Economy)
end
function Economy.balance(self): number
 return self._balance
end
function Economy.credit(self, amount: number): boolean
 if not valid(amount) or amount > MAX - self._balance then return false end
 self._balance += amount
 return true
end
function Economy.debit(self, amount: number): boolean
 if not valid(amount) or amount > self._balance then return false end
 self._balance -= amount
 return true
end
return Economy
