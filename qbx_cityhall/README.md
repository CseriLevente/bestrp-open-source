# qbx_cityhall

The city hall.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_cityhall/tree/9c1cd7aefdc65c844b3b97199398f0e73bdbc644
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/main.lua`

Changed on 2026-12-25, line 72. Original:

```
options = identityOptions
```

Ours:

```
options = --[[bestrp:d4z]] #identityOptions > 0 and identityOptions or { { title = "Nothing to collect here", description = "Your ID card and your driver licence are in your phone, in the app ID.", icon = "circle-info", readOnly = true } }
```

Changed on 2026-12-26, line 83. Original:

```
lib.callback.await('qbx_cityhall:server:applyJob', false, job)
```

Ours:

```
local now = QBX.PlayerData.job if not now or now.name == 'unemployed' or (sharedConfig.employment.jobs[now.name] and now.grade.level == 0) or lib.alertDialog({ header = 'Leave your job?', content = ('You are %s at %s. This ends it, and only the people there can take you back.'):format(now.grade.name, now.label), centered = true, cancel = true }) == 'confirm' then lib.callback.await('qbx_cityhall:server:applyJob', false, job) end --[[bestrp:od4]]
```

### `config/shared.lua`

Changed on 2026-12-30. Lines with `-` are the original's, lines with `+` ours.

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
@@ -38,8 +31,10 @@
             trucker = 'Trucker',
             taxi = 'Taxi',
-            tow = 'Tow Truck',
-            reporter = 'News Reporter',
-            garbage = 'Garbage Collector',
-            bus = 'Bus Driver',
+            mining = 'Miner',
+            woodcutting = 'Lumberjack',
+            washing = 'Pressure Washer',
+            carwash = 'Car Washer',
+            cleaning = 'House Cleaner',
+            parcel = 'Courier',
         },
     },
```

### `locales/en.json`

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-12-25; GPL-3.0, like the original.

Changed on 2026-12-25, lines 12, 13, 14. Original:

```
Cityhall"
```

Ours:

```
City Services"
```
