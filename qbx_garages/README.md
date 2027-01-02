# qbx_garages

Garages.

- Made by: QBCore, https://github.com/qbcore-fivem, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_garages/tree/969c29d7396adc126183aeaf880688aae9888cf7
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2027-01-02

## What we changed

### `client/main.lua`

Changed on 2026-10-07, line 234. Original:

```
lib.callback.await('qbx_garages:server:parkVehicle',
```

Ours:

```
local bestrpFuel = GetVehicleFuelLevel(vehicle) SetVehicleFixed(vehicle) SetVehicleDeformationFixed(vehicle) SetVehicleFuelLevel(vehicle, bestrpFuel) --[[bestrp:nr18]] lib.callback.await('qbx_garages:server:parkVehicle',
```

Changed on 2027-01-01, line 203. Original:

```
description = vehicleEntity.props.plate,
```

Ours:

```
description = vehicleEntity.note or vehicleEntity.props.plate, --[[bestrp:ag2]]
```

Changed on 2027-01-02, line 138. Original:

```
if garageInfo.type == GarageType.DEPOT then
```

Ours:

```
if vehicle.outside and vehicle.outside.bring then options[#options + 1] = { title = vehicle.outside.bring, icon = "fa-truck-ramp-box", arrow = true, onSelect = function() takeOutOfGarage(vehicle.id, garageName, accessPoint) end } end if not vehicle.outside then --[[bestrp:ag3]]
```

Changed on 2027-01-01, line 150. Original:

```
title = 'Your vehicle is already out...',
                icon = VehicleType.CAR,
                readOnly = true,
```

Ours:

```
title = vehicle.outside.text, icon = "car", readOnly = not vehicle.outside.x, onSelect = function() SetNewWaypoint(vehicle.outside.x + 0.0, vehicle.outside.y + 0.0) exports.qbx_core:Notify("Marked on your map.", "inform") end, --[[bestrp:ag4]]
```

Changed on 2026-12-26, line 192. Original:

```
table.sort(vehicleEntities, function(a, b)
```

Ours:

```
if #vehicleEntities == 0 then exports.qbx_core:Notify("Nothing to fetch here: your car still stands in the city. Phone > Garage shows where.", "inform", 8000) return end --[[bestrp:od35]] table.sort(vehicleEntities, function(a, b)
```

### `config/client.lua`

Changed on 2026-12-21. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,30 @@
+-- BestRP override of Qbox-project/qbx_garages@969c29d7 config/client.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: drawGarageMarker and drawDropOffMarker draw flat cylinders standing on the ground (green = garage
+-- menu point, bright red = park spot) instead of upside-down cones drawn 2.3 / 2.9 m below the point, which were mostly
+-- underground (round B, NR-1, D53). enableClient, engineOn and debugPoly are verbatim.
+-- v0.7.7: the garage icon of bestrp_icons 2.6 m above the garage circle (bestrp_core's DrawKindIcon, route G).
+local groundCache = {}
+
+-- Ground height under a point, cached per point; a failed probe is not cached so it retries until collision is loaded.
+local function floorZ(coords)
+    local key = ('%d:%d'):format(math.floor(coords.x * 10), math.floor(coords.y * 10))
+    local z = groundCache[key]
+    if z then return z end
+    local ok, ground = GetGroundZFor_3dCoord(coords.x, coords.y, coords.z + 1.0, false)
+    if not ok or type(ground) ~= 'number' then return coords.z - 1.0 end
+    groundCache[key] = ground
+    return ground
+end
+
+-- Flat cylinder on the ground (or on the water surface for boat garages).
+local function drawGroundCircle(coords, size, r, g, b, a)
+    local hasWater, waterZ = GetWaterHeightNoWaves(coords.x, coords.y, coords.z)
+    if not hasWater then hasWater, waterZ = GetWaterHeight(coords.x, coords.y, coords.z) end
+    local z = hasWater and (waterZ + 0.05) or (floorZ(coords) + 0.02)
+    DrawMarker(1, coords.x, coords.y, z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, size, size, 0.5, r, g, b, a, false, false, 2, false, nil, nil, false)
+    return z
+end
+
 return {
     enableClient = true, -- disable to create your own client interface
@@ -8,17 +36,5 @@
     ---@param radius? number
     drawDropOffMarker = function(coords, radius)
-        local size = (radius or 1.5) * 2
-        local baseSize = 3.0
-        local baseOffset = 2.9
-        local zOffset = baseOffset
-        local hasWater, waterZ = GetWaterHeight(coords.x, coords.y, coords.z)
-        local hasNoWaves, waterZNoWaves = GetWaterHeightNoWaves(coords.x, coords.y, coords.z)
-        if hasNoWaves and (not hasWater or waterZNoWaves > waterZ) then
-            hasWater = true
-            waterZ = waterZNoWaves
-        end
-        local waterSurfaceOffset = 1.0 -- to make sure marker is above water surface
-        local drawZ = hasWater and (waterZ - baseSize + waterSurfaceOffset) or (coords.z - zOffset)
-        DrawMarker(0, coords.x, coords.y, drawZ, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, size, size, baseSize, 242, 0, 48, 255, false, false, 0, false, nil, nil, false)
+        drawGroundCircle(coords, (radius or 1.5) * 2, 255, 30, 45, 130)
     end,
 
@@ -27,9 +43,6 @@
     ---@param radius? number
     drawGarageMarker = function(coords, radius)
-        local size = (radius or 1.0) * 2
-        local baseSize = 2.0
-        local baseOffset = 2.3
-        local zOffset = baseOffset
-        DrawMarker(0, coords.x, coords.y, coords.z - zOffset, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, size, size, baseSize, 20, 246, 12, 255, false, false, 0, false, nil, nil, false)
+        local z = drawGroundCircle(coords, (radius or 1.0) * 2, 40, 220, 60, 130)
+        pcall(function() exports.bestrp_core:DrawKindIcon('garage', coords, z) end)
     end,
 }
```
