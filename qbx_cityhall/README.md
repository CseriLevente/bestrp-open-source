# qbx_cityhall

The city hall.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_cityhall/tree/9c1cd7aefdc65c844b3b97199398f0e73bdbc644
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-11-03

## What we changed

### `client/main.lua`

Changed on 2026-11-02, line 72. Original:

```
options = identityOptions
```

Ours:

```
options = --[[bestrp:d4z]] #identityOptions > 0 and identityOptions or { { title = "No documents available", description = "Nothing can be issued to this character here.", icon = "circle-info", readOnly = true } }
```

### `config/shared.lua`

Changed on 2026-11-03. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,5 @@
+-- BestRP override of Qbox-project/qbx_cityhall@9c1cd7ae config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: employment.jobs without reporter = 'News Reporter' (no qbx_newsjob installed), without tow / bus (jobs removed before R1, D53) and without garbage (qbx_garbagejob removed 2026-10-07, D55); licenses without the 'id' and 'driver' rows (NR-48, 2026-10-24: the ID card and the driver licence are a phone app of bestrp_core, not items; only 'weapon' stays) and with the four BestRP work jobs in employment.jobs (NR-58, 2026-11-03). Everything else verbatim.
 return {
     cityhalls = {
@@ -13,14 +16,4 @@
             },
             licenses = {
-                ['id'] = {
-                    item = 'id_card',
-                    label = 'ID',
-                    cost = 50,
-                },
-                ['driver'] = {
-                    item = 'driver_license',
-                    label = 'Driver License',
-                    cost = 50,
-                },
                 ['weapon'] = {
                     item = 'weaponlicense',
@@ -38,8 +31,8 @@
             trucker = 'Trucker',
             taxi = 'Taxi',
-            tow = 'Tow Truck',
-            reporter = 'News Reporter',
-            garbage = 'Garbage Collector',
-            bus = 'Bus Driver',
+            mining = 'Miner',
+            woodcutting = 'Lumberjack',
+            washing = 'Pressure Washer',
+            parcel = 'Courier',
         },
     },
```
