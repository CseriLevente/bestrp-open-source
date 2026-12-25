# qbx_customs

Tuning. Its camera, `client/dragcam.lua`, is for the most part Copyright (c) 2023 Jorn (MIT, `../LICENSES/MIT-dragcam.txt`). Chameleon paints: WildBrick142, Disquse and Rockstar Games.

- Made by: Jorn, PrinceAlbert of Popcorn RP and Qbox, https://github.com/Qbox-project, one part by QBCore
- Original: https://github.com/Qbox-project/qbx_customs/tree/31d6c96e5a1ea5a885fbd110267f7d5e164fb32f
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-10-26

## What we changed

### `client/dragcam.lua`

Changed on 2026-10-07, line 22. Original:

```
local function setCamPosition()
```

Ours:

```
local function bestrpClampCam(origin, camPos) --[[bestrp:b224a]]
    local from = vec3(origin.x, origin.y, origin.z + 0.5)
    local probe = StartExpensiveSynchronousShapeTestLosProbe(from.x, from.y, from.z, camPos.x, camPos.y, camPos.z, 17, gEntity, 7)
    local _, hit, endCoords = GetShapeTestResult(probe)
    if hit ~= 1 and hit ~= true then return camPos end
    local dir = camPos - from
    local dist = #dir
    if dist <= 0.0 then return camPos end
    local clamped = #(endCoords - from) - 0.35
    if clamped < 1.6 then clamped = 1.6 end
    return from + dir / dist * clamped
end
local function setCamPosition()
```

Changed on 2026-10-07, line 54. Original:

```
    local camPos = vec3(entityCoords.x + offset.x, entityCoords.y + offset.y, entityCoords.z + offset.z)
```

Ours:

```
    local camPos = vec3(entityCoords.x + offset.x, entityCoords.y + offset.y, entityCoords.z + offset.z)
    camPos = bestrpClampCam(entityCoords, camPos) --[[bestrp:b224b]]
```

### `config/shared.lua`

Changed on 2026-10-26. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,2 +1,5 @@
+-- BestRP override of Qbox-project/qbx_customs@31d6c96e config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: only the Burton zone is kept (upstream label 'Vinewood'; mechanic-only, freeRepair for mechanics, new label; owner 2026-10-21: every other LS Customs is closed and removed); prices verbatim. PK-M: freeMods for mechanics; freeRepair kept (rev 2, DM-11: mechanics never pay the game, the customer pays the invoice).
 return {
     -- If you experience issues with your zones not working, please ensure the Z value of your vec3 points match. Using different heights may cause problems.
@@ -24,4 +27,7 @@
         -- Default GTA 5 Customs and Benny's Locations
         {
+            freeRepair = { 'mechanic' },
+            freeMods = { 'mechanic' },
+            job = { 'mechanic' },
             hideBlip = false,
             blip = {
@@ -29,5 +35,5 @@
                 color = 3,
                 scale = 0.8,
-                label = 'Los Santos Customs - Vinewood',
+                label = 'Los Santos Customs - Burton (mechanic workshop)',
             },
             points = {
@@ -38,83 +44,4 @@
             }
         },
-        {
-            hideBlip = false,
-            blip = {
-                sprite = 72,
-                color = 3,
-                scale = 0.8,
-                label = 'Los Santos Customs - Airport',
-            },
-            points = {
-                vec3(-1147.7, -1990.31, 13.15),
-                vec3(-1171.05, -2013.96, 13.15),
-                vec3(-1158.38, -2026.03, 13.15),
-                vec3(-1139.17, -2007.18, 13.15),
-                vec3(-1144.73, -1992.89, 13.15),
-            }
-        },
-        {
-            hideBlip = false,
-            blip = {
-                sprite = 72,
-                color = 3,
-                scale = 0.8,
-                label = 'Los Santos Customs - East',
-            },
-            points = {
-                vec3(724.93, -1092.04, 22.15),
-                vec3(738.52, -1094.83, 22.15),
-                vec3(737.36, -1064.56, 22.15),
-                vec3(724.14, -1063.71, 22.15),
-            }
-        },
-        {
-            hideBlip = false,
-            blip = {
-                sprite = 72,
-                color = 3,
-                scale = 0.8,
-                label = 'Los Santos Customs - Sandy Shores',
-            },
-            points = {
-                vec3(1172.12, 2644.76, 38.55),
-                vec3(1171.39, 2635.66, 38.55),
-                vec3(1189.77, 2636.08, 38.55),
-                vec3(1189.74, 2644.07, 38.55),
-            }
-        },
-        {
-            hideBlip = false,
-            blip = {
-                sprite = 72,
-                color = 3,
-                scale = 0.8,
-                label = 'Los Santos Customs - Paleto',
-            },
-            points = {
-                vec3(115.55, 6625.32, 31.75),
-                vec3(109.19, 6631.69, 31.75),
-                vec3(97.39, 6620.02, 31.75),
-                vec3(102.72, 6613.48, 31.75),
-            }
-        },
-        {
-            hideBlip = false,
-            blip = {
-                sprite = 72,
-                color = 3,
-                scale = 0.8,
-                label = "Benny's Motorworks",
-            },
-            blipColor = 5,
-            points = {
-                vec3(-203.55, -1311.26, 30.85),
-                vec3(-228.06, -1319.24, 30.85),
-                vec3(-228.25, -1334.25, 30.85),
-                vec3(-214.18, -1341.38, 30.85),
-                vec3(-195.42, -1321.19, 30.85),
-                vec3(-195.26, -1314.11, 30.85),
-            }
-        }
     },
 
@@ -129,2 +56,3 @@
     }
 }
+
```
