# ox_fuel

Fuel.

- Made by: Linden, Luke, Dunak and contributors, Overextended, https://github.com/overextended
- Original: https://github.com/overextended/ox_fuel/tree/v1.5.4
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/fuel.lua`

Changed on 2026-12-24, line 81. Original:

```
state.isFueling = true
```

Ours:

```
local bestrpSum, bestrpText --[[bestrp:fuel1]] if isPump then bestrpSum, bestrpText, duration = exports.bestrp_compat:pump(fuelAmount, config.refillValue, config.refillTick, config.priceTick, moneyAmount) if not bestrpSum or not DoesEntityExist(vehicle) or #(GetEntityCoords(vehicle) - GetEntityCoords(cache.ped)) > 5.0 then return end fuelAmount = vehState.fuel or fuelAmount if 100 - fuelAmount < config.refillValue then return lib.notify({ type = "error", description = locale("tank_full") }) end end state.isFueling = true
```

Changed on 2026-12-24, line 88. Original:

```
duration = duration,
```

Ours:

```
duration = duration, label = bestrpText, --[[bestrp:fuel2]]
```

Changed on 2026-12-24, line 133. Original:

```
if fuelAmount >= 100 then
			state.isFueling = false
			fuelAmount = 100.0
```

Ours:

```
if fuelAmount >= 100 or isPump and price >= bestrpSum then --[[bestrp:fuel3]] state.isFueling = false fuelAmount = math.min(fuelAmount, 100.0) if isPump and lib.progressActive() then lib.cancelProgress() end
```

### `client/init.lua`

Changed on 2026-12-24, line 42. Original:

```
local newFuel = GetVehicleFuelLevel(vehicle)
```

Ours:

```
local newFuel = GetVehicleFuelLevel(vehicle) if fuelAmount > newFuel + 1.0 then newFuel = fuelAmount SetVehicleFuelLevel(vehicle, newFuel) end --[[bestrp:fuel5]]
```

### `client/target.lua`

Changed on 2026-12-24, line 41. Original:

```
label = locale('petrolcan_buy_or_refill'),
```

Ours:

```
label = ("Buy a fuel can (\36%d) or refill yours (\36%d)"):format(config.petrolCan.price, config.petrolCan.refillPrice), --[[bestrp:fuel4]]
```

Changed on 2026-12-24, line 34. Original:

```
if moneyAmount < config.petrolCan.price then
```

Ours:

```
if moneyAmount < (petrolCan and config.petrolCan.refillPrice or config.petrolCan.price) then --[[bestrp:fuel6]]
```

Changed on 2026-12-26, line 51. Original:

```
locale('vehicle_full')
```

Ours:

```
locale('tank_full') --[[bestrp:od56]]
```

### `client/utils.lua`

Changed on 2026-12-24, line 56. Original:

```
return exports.ox_inventory:GetItemCount('money')
```

Ours:

```
return math.max(exports.ox_inventory:GetItemCount("money"), ((exports.qbx_core:GetPlayerData() or {}).money or {}).bank or 0) --[[bestrp:fuel9]]
```

### `config.lua`

Changed on 2026-12-24. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,10 @@
+-- BestRP override of overextended/ox_fuel@v1.5.4 config.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream (docs/p1/v090-fuel.md); everything else verbatim:
+--   ox_target = true: the pump is used with the eye, like everything else of its kind.
+--   refillValue 0.50 -> 1.0, refillTick 250 -> 200: a full tank takes 20 seconds, not 50, and one step is one percent.
+--   priceTick 5 -> 2: $2 a percent, $200 a full tank; at $1,000 an hour at the wheel took more than half of an hour's pay.
+--   durabilityTick 1.3 -> 2.0: a full can still gives about half a tank and not three quarters.
+--   petrolCan price 1000 -> 150, refillPrice 800 -> 100: the can costs a little more than the same fuel at the pump.
 if not lib.checkDependency('ox_lib', '3.22.0', true) then return end
 if not lib.checkDependency('ox_inventory', '2.30.0', true) then return end
@@ -7,5 +15,5 @@
 
 	-- Enable support for ox_target
-	ox_target = false,
+	ox_target = true,
 
 	/*
@@ -17,17 +25,17 @@
 	showBlips = 2,
 
-	-- Total duration (ex. 10% missing fuel): 10 / 0.25 * 250 = 10 seconds
+	-- Total duration (ex. 10% missing fuel): 10 / 1.0 * 200 = 2 seconds
 
-	-- Fuel refill value (every 250msec add 0.25%)
-	refillValue = 0.50,
+	-- Fuel refill value (every 200msec add 1%)
+	refillValue = 1.0,
 
-	-- Fuel tick time (every 250 msec)
-	refillTick = 250,
+	-- Fuel tick time (every 200 msec)
+	refillTick = 200,
 
 	-- Fuel cost (Added once every tick)
-	priceTick = 5,
+	priceTick = 2,
 
 	-- Can durability loss per refillTick
-	durabilityTick = 1.3,
+	durabilityTick = 2.0,
 
 	-- Enables fuel can
@@ -35,6 +43,6 @@
 		enabled = true,
 		duration = 5000,
-		price = 1000,
-		refillPrice = 800,
+		price = 150,
+		refillPrice = 100,
 	},
 
```

### `locales/en.json`

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-12-24; GPL-3.0, like the original.

Changed on 2026-12-24, line 14. Original:

```
"Fueled to %s - $%s"
```

Ours:

```
"Filled up to %s %% for \u0024%s"
```

Changed on 2026-12-24, line 13. Original:

```
"Not enough money! Missing $%s"
```

Ours:

```
"You need \u0024%s in cash or in your bank account"
```

Changed on 2026-12-24, line 4. Original:

```
"You cannot afford to refuel your vehicle"
```

Ours:

```
"You cannot pay for fuel: there is not enough in cash or in your bank account"
```

Changed on 2026-12-24, line 3. Original:

```
"You cannot afford a petrol can"
```

Ours:

```
"You cannot pay for the fuel can: there is not enough in cash or in your bank account"
```
