local Commerce = {}
local MAX = 9007199254740991
local function positive(n)
 return type(n) == "number" and n > 0 and n <= MAX and n % 1 == 0
end
-- Catalog must be server-owned. No yielding between operations.
function Commerce.buy(wallet, inventory, catalog, id, quantity)
 if type(id) ~= "string" or not positive(quantity) then return false end
 local item = catalog[id]
 if not item or not positive(item.price) or quantity > math.floor(MAX / item.price) then return false end
 local cost = item.price * quantity
 if not wallet:debit(cost) then return false end
 if not inventory:add(id, quantity) then
  assert(wallet:credit(cost))
  return false
 end
 return true
end
function Commerce.transfer(source, destination, amount)
 if source == destination or not positive(amount) then return false end
 if not source:debit(amount) then return false end
 if not destination:credit(amount) then
  assert(source:credit(amount))
  return false
 end
 return true
end
return Commerce
