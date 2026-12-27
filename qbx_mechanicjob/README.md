# qbx_mechanicjob

The mechanics.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_mechanicjob/tree/df4f23fcd0716a4e5e35c7ee6b39f48e93f232f9
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/main.lua`

Changed on 2026-12-26, line 184. Original:

```
if veh then
                        DeleteVehicle(veh)
                        lib.hideTextUI()
```

Ours:

```
if cache.vehicle then --[[bestrp:od22]] if Entity(cache.vehicle).state['bestrp:workCar'] then DeleteVehicle(cache.vehicle) lib.hideTextUI() else exports.qbx_core:Notify('Only the work cars of the workshop go away here. Any other car belongs in a garage.', 'error') end
```

### `config/shared.lua`

Changed on 2026-10-04. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,8 @@
+-- BestRP override of Qbox-project/qbx_mechanicjob@df4f23fc config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: plates = {} - the upstream lift/plate flow is disabled: with a car on a plate, E opened the qbx_customs
+-- menu and the mechanic 'Vehicle Options' together, 'Disconnect Vehicle' left the car in the air and plate 2 by the paint
+-- booth put the car under the world (round B NR-7/NR-8, D53). The client prints 'No vehicle plates configured' once, by
+-- design. Repairs run through bestrp_mechanic's bay terminals (PK-M). Everything else verbatim.
 return {
     maxStatusValues = {
@@ -47,26 +53,5 @@
         },
     },
-    plates = {
-        {
-            coords = vec4(-340.95, -128.24, 39, 160.0),
-            boxData = {
-                heading = 340,
-                length = 5,
-                width = 2.5,
-                debugPoly = false
-            },
-            AttachedVehicle = nil,
-        },
-        {
-            coords = vec4(-327.91, -144.34, 38.86, 70.34),
-            boxData = {
-                heading = 249,
-                length = 6.5,
-                width = 5,
-                debugPoly = false
-            },
-            AttachedVehicle = nil,
-        },
-    },
+    plates = {},
     locations = {
         exit = vec3(-339.04, -135.53, 39.00),
@@ -76,2 +61,3 @@
     }
 }
+
```
