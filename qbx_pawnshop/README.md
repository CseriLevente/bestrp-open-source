# qbx_pawnshop

The pawn shop.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_pawnshop/tree/7ced9287b20fbb1e11c713884f5f2e811452a30e
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/main.lua`

Changed on 2026-12-26, line 266. Original:

```
amount = invItem.amount
```

Ours:

```
amount = invItem.count --[[bestrp:od17]]
```

### `config/client.lua`

Changed on 2026-10-03. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,7 +1,11 @@
+-- BestRP override of Qbox-project/qbx_pawnshop@7ced9287 config/client.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: useTarget = true, sendMeltingEmail = false (K-D5).
 return {
-    useTarget = GetConvar('UseTarget', 'false') == 'true',
+    useTarget = true, -- BESTRP K-D5: the BestRP circle (bestrp_core/client/points_crime.lua) opens the menu with E; the upstream non-target zone would open it on walking in
     useTimes = false, -- Set to false if you want the pawnshop open 24/7
     timeOpen = 7,     -- Opening Time
     timeClosed = 17,  -- Closing Time
-    sendMeltingEmail = true,
+    sendMeltingEmail = false, -- BESTRP: no phone mail resource (PK-P), the event would be dead
 }
+
```

### `config/shared.lua`

Changed on 2026-12-30. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,6 @@
+-- BestRP override of Qbox-project/qbx_pawnshop@7ced9287 config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: pawnItems = fixed-price rows for items that exist, melting row 10kgoldchain removed (K-D9),
+-- no weed rows: the fence is gone (owner 2026-10-21).
 return {
     pawnLocation = {
@@ -9,37 +13,30 @@
         }
     },
-    pawnItems = {
+    pawnItems = { -- BESTRP K-D9: items that exist in the pinned items.lua plus the PK-K items; fixed PLACEHOLDER prices (docs/14 A2)
         {
             item = 'goldchain',
-            price = math.random(50, 100)
+            price = 80
         },
         {
             item = 'diamond_ring',
-            price = math.random(50, 100)
+            price = 90
         },
         {
             item = 'rolex',
-            price = math.random(50, 100)
+            price = 120
         },
         {
-            item = '10kgoldchain',
-            price = math.random(50, 100)
+            item = 'goldbar',
+            price = 150
         },
         {
-            item = 'tablet',
-            price = math.random(50, 100)
+            item = 'diamond',
+            price = 100
         },
         {
-            item = 'iphone',
-            price = math.random(50, 100)
+            item = 'markedbills',
+            price = 300
         },
-        {
-            item = 'samsungphone',
-            price = math.random(50, 100)
-        },
-        {
-            item = 'laptop',
-            price = math.random(50, 100)
-        }
+        { item = 'stolen_goods', price = 25 }
     },
     meltingItems = { -- meltTime is amount of time in minutes per item
@@ -86,18 +83,6 @@
             meltTime = 0.15
         },
-        {
-            item = '10kgoldchain',
-            rewards = {
-                {
-                    item = 'diamond',
-                    amount = 5
-                },
-                {
-                    item = 'goldbar',
-                    amount = 1
-                }
-            },
-            meltTime = 0.15
-        },
+        -- BESTRP: 10kgoldchain removed, no such item
     }
 }
+
```
