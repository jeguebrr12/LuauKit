# Getting started / Primeiros passos

Copy src modules into ServerScriptService/LuauKit, or sync default.project.json with Rojo. Copy examples/TrashDemo.server.luau into ServerScriptService and press Play. Collect trash at one station and sell it at the other for five cents per item.

Copie os módulos de src para ServerScriptService/LuauKit ou use Rojo. Copie o script de demonstração para ServerScriptService e execute Play. Colete lixo e venda por cinco centavos cada.

## API
- Economy.new(initialCents), :credit(cents), :debit(cents), :balance()
- Inventory.new(capacity), :add(id, count), :remove(id, count), :count(id)
- RateLimiter.new(burst, refillPerSecond), :allow(userId), :remove(userId)
- Commerce.buy(wallet, inventory, serverCatalog, id, quantity), Commerce.transfer(source, destination, cents)
- Security.integer(value, min, max), Security.near(player, part, distance)
- Persistence.new(storeName), :load(userId), :save(userId, serializableData, expectedRevision)

Persistence returns success and a value or error. A successful load with nil means no record. Never replace a failed load with defaults. Serialize saves per player, retain the returned revision, and stop on conflicts. This is not a session-locking or automatic-save system. Test in a separate published place with API access enabled. Never use production data for Studio testing.

Use server-owned catalogs and validate ownership, distance and permissions independently. Rate limiting is not a complete anti-cheat.

## Tests
Copy tests scripts into ServerScriptService and run Play. These tests are provided but have not yet been executed by the project author.
