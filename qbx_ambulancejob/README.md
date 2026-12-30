# qbx_ambulancejob

The medics. Injuries and beds: from mythic_hospital by Alzar (GPL-3.0).

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_ambulancejob/tree/0c2ca3c291300f2d171049742dcf515df6b01415
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-29

## What we changed

### `client/hospital.lua`

Changed on 2026-10-22, line 284. Original:

```
if IsInHospitalBed and CanLeaveBed then
```

Ours:

```
if IsInHospitalBed and CanLeaveBed and not exports.qbx_medical:IsDead() and not exports.qbx_medical:IsLaststand() then --[[bestrp:fe11]]
```

Changed on 2026-10-22, line 49. Original:

```
    if IsInHospitalBed then return end
```

Ours:

```
    if IsInHospitalBed and not isRevive then return end --[[bestrp:rb1]] if IsInHospitalBed and cam then DestroyCam(cam, false) cam = nil end -- BestRP: a hospital respawn may re-bed a patient already lying in a bed (no-EMS fallback, owner Q4)
```

Changed on 2026-11-01, line 26. Original:

```
SetEntityCoords(cache.ped, bedOccupyingData.coords.x, bedOccupyingData.coords.y, bedOccupyingData.coords.z + 0.02, true, true, true, false)
```

Ours:

```
local bx, by, bz = bedOccupyingData.coords.x, bedOccupyingData.coords.y, bedOccupyingData.coords.z SetFocusPosAndVel(bx, by, bz, 0.0, 0.0, 0.0) NewLoadSceneStartSphere(bx, by, bz, 60.0, 0) local sceneEnd = GetGameTimer() + 4000 while not IsNewLoadSceneLoaded() and GetGameTimer() < sceneEnd do RequestCollisionAtCoord(bx, by, bz) Wait(50) end NewLoadSceneStop() BestRPBedInterior = GetInteriorAtCoords(bx, by, bz) if BestRPBedInterior ~= 0 then PinInteriorInMemory(BestRPBedInterior) local interiorEnd = GetGameTimer() + 4000 while not IsInteriorReady(BestRPBedInterior) and GetGameTimer() < interiorEnd do Wait(50) end end SetEntityCoords(cache.ped, bedOccupyingData.coords.x, bedOccupyingData.coords.y, bedOccupyingData.coords.z + 0.02, true, true, true, false) --[[bestrp:rb2a]]
```

Changed on 2026-11-01, line 27. Original:

```
Wait(500)
```

Ours:

```
Wait(500) local collisionEnd = GetGameTimer() + 4000 while not HasCollisionLoadedAroundEntity(cache.ped) and GetGameTimer() < collisionEnd do local pedPos = GetEntityCoords(cache.ped) RequestCollisionAtCoord(pedPos.x, pedPos.y, pedPos.z) Wait(50) end ClearFocus() if BestRPBedInterior and BestRPBedInterior ~= 0 then UnpinInterior(BestRPBedInterior) end BestRPBedInterior = nil --[[bestrp:rb2b]]
```

Changed on 2026-11-01, line 70. Original:

```
if lib.callback.await('qbx_ambulancejob:server:completeTreatment') then
```

Ours:

```
local bestrpTreated = lib.callback.await('qbx_ambulancejob:server:completeTreatment') CanLeaveBed = true --[[bestrp:rb3]] if bestrpTreated then
```

Changed on 2026-12-26, line 74. Original:

```
else
            CanLeaveBed = true
```

Ours:

```
else if not skipOpenCheck then exports.qbx_core:Notify('The bed alone does not heal you. Text a medic (912), or use a bandage from a 24/7 store.', 'inform', 8000) end CanLeaveBed = true --[[bestrp:od54]]
```

Changed on 2026-12-29, line 290. Original:

```
OnKeyPress(leaveBed)
```

Ours:

```
if IsEntityAttached(cache.ped) then lib.hideTextUI() leaveBed() else OnKeyPress(leaveBed) end --[[bestrp:od64]]
```

### `client/job.lua`

Changed on 2026-10-23, line 446. Original:

```
local label = QBX.PlayerData.job.onduty and locale('text.onduty_button') or locale('text.offduty_button')
```

Ours:

```
local label = QBX.PlayerData.job.onduty and locale('text.offduty_button') or locale('text.onduty_button') --[[bestrp:fe12d]] -- BestRP: on duty offers "Go Off Duty" (F-EKST-12; upstream had the two swapped)
```

Changed on 2026-10-23, line 455. Original:

```
OnKeyPress(toggleDuty)
```

Ours:

```
OnKeyPress(function() BestRP_DutyWait = { was = QBX.PlayerData.job.onduty, at = GetGameTimer() } toggleDuty() end) local dutyNow = QBX.PlayerData.job.onduty local openDuty, shownDuty = lib.isTextUIOpen() local isDutyText = shownDuty == locale('text.onduty_button') or shownDuty == locale('text.offduty_button') local wantDuty = dutyNow and locale('text.offduty_button') or locale('text.onduty_button') if BestRP_DutyWait and (dutyNow ~= BestRP_DutyWait.was or GetGameTimer() - BestRP_DutyWait.at > 5000) then BestRP_DutyWait = nil if not openDuty or isDutyText then lib.showTextUI(wantDuty) end elseif not BestRP_DutyWait and isDutyText and shownDuty ~= wantDuty then lib.showTextUI(wantDuty) end --[[bestrp:fe12e]]
```

Changed on 2026-12-26, line 272. Original:

```
DeleteEntity(cache.vehicle)
```

Ours:

```
local plate = qbx.getVehiclePlate(cache.vehicle) or '' if plate:sub(1, 4) == locale('info.amb_plate') or plate:sub(1, 4) == locale('info.heli_plate') then DeleteEntity(cache.vehicle) else exports.qbx_core:Notify('Only the ambulances and the helicopter go away here. Any other car belongs in a garage.', 'error') end --[[bestrp:od21]]
```

### `client/laststand.lua`

Changed on 2026-10-22, line 25. Original:

```
return exports.qbx_medical:IsLaststand() and exports.qbx_medical:GetLaststandTime() <= 300
```

Ours:

```
return exports.qbx_medical:IsLaststand() --[[bestrp:fe9]] -- BestRP: firstaid helps any last-stand patient (F-EKST-9; was: and exports.qbx_medical:GetLaststandTime() <= 300)
```

### `client/main.lua`

Changed on 2026-11-01, line 36. Original:

```
PulseBlip(blip2)
```

Ours:

```
PulseBlip(blip2) SetTimeout(185000, function() if DoesBlipExist(blip2) then RemoveBlip(blip2) end end) --[[bestrp:ab2]]
```

### `client/setdownedstate.lua`

Changed on 2026-10-12, line 77. Original:

```
if deathState == deathStateCfg.LAST_STAND then
```

Ours:

```
if false then --[[bestrp:fe13a]] -- BestRP: bestrp_core draws the down countdown (was: if deathState == deathStateCfg.LAST_STAND then)
```

Changed on 2026-10-12, line 37. Original:

```
if not IsInHospitalBed then
```

Ours:

```
if false then --[[bestrp:fe13b]] -- BestRP: no hold-E / respawn text while dead (was: if not IsInHospitalBed then)
```

### `client/wounding.lua`

Changed on 2026-12-26, line 60. Original:

```
if math.random(1, 100) < 50 then
            exports.qbx_medical:RemoveBleed(1)
        end
        if math.random(1, 100) < 7 then
            exports.qbx_medical:ResetMinorInjuries()
        end
```

Ours:

```
local bled = LocalPlayer.state['qbx_medical:bleedLevel'] or 0 exports.qbx_medical:RemoveBleed(1) if bled > 0 and (LocalPlayer.state['qbx_medical:bleedLevel'] or 0) == 0 then lib.notify({ id = 'bleeding', type = 'success', description = 'The bleeding has stopped.' }) end if exports.qbx_medical:EaseInjuries() then exports.qbx_core:Notify('Nothing hurts any more.', 'success') end --[[bestrp:od46]]
```

Changed on 2026-12-26, line 41. Original:

```
lib.callback.register('hospital:client:UseBandage', function()
    if lib.progressCircle({
```

Ours:

```
lib.callback.register('hospital:client:UseBandage', function() --[[bestrp:od49]] if IsPedSwimming(cache.ped) then exports.qbx_core:Notify('Get out of the water first.', 'error') return false end if lib.progressCircle({ allowRagdoll = true,
```

### `config/shared.lua`

Changed on 2026-12-25. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,4 +1,8 @@
+-- BestRP override of Qbox-project/qbx_ambulancejob@0c2ca3c2 config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: checkInCost = 500 (upstream 2000; Q-E4; it is also the respawn bill); check-in points removed
+-- (NR-27, owner 2026-10-21: no AI-doctor check-in; upstream skips a hospital without checkIn). Everything else verbatim.
 return {
-    checkInCost = 2000, -- Price for using the hospital check-in system
+    checkInCost = 500, -- Price for using the hospital check-in system
     minForCheckIn = 2, -- Minimum number of people with the ambulance job to prevent the check-in system from being used
 
@@ -35,5 +39,5 @@
         },
         roof = {
-            vec3(338.54, -583.88, 74.17),
+            vec3(339.34, -584.19, 74.17),   -- 0.7 m before the lift door of our own outside (the maker's point, 338.54 -583.88, lies in it)
         },
         main = {
@@ -60,13 +64,12 @@
             pillbox = {
                 coords = vec3(350, -580, 43),
-                checkIn = vec3(308.19, -595.35, 43.29),
                 beds = {
-                    {coords = vec4(353.1, -584.6, 43.11, 152.08), model = 1631638868},
-                    {coords = vec4(356.79, -585.86, 43.11, 152.08), model = 1631638868},
-                    {coords = vec4(354.12, -593.12, 43.1, 336.32), model = 2117668672},
-                    {coords = vec4(350.79, -591.8, 43.1, 336.32), model = 2117668672},
-                    {coords = vec4(346.99, -590.48, 43.1, 336.32), model = 2117668672},
-                    {coords = vec4(360.32, -587.19, 43.02, 152.08), model = -1091386327},
-                    {coords = vec4(349.82, -583.33, 43.02, 152.08), model = -1091386327},
+                    {coords = vec4(353.1, -584.6, 43.11, 159.96 --[[bestrp:bed1]]), model = 1631638868},
+                    {coords = vec4(356.79, -585.86, 43.11, 159.96 --[[bestrp:bed1]]), model = 1631638868},
+                    {coords = vec4(354.12, -593.12, 43.1, 339.96 --[[bestrp:bed2]]), model = 2117668672},
+                    {coords = vec4(350.79, -591.8, 43.1, 339.96 --[[bestrp:bed2]]), model = 2117668672},
+                    {coords = vec4(346.99, -590.48, 43.1, 339.96 --[[bestrp:bed2]]), model = 2117668672},
+                    {coords = vec4(360.32, -587.19, 43.02, 159.96 --[[bestrp:bed1]]), model = -1091386327},
+                    {coords = vec4(349.82, -583.33, 43.02, 159.96 --[[bestrp:bed1]]), model = -1091386327},
                     {coords = vec4(326.98, -576.17, 43.02, 152.08), model = -1091386327},
                 },
@@ -74,5 +77,4 @@
             paleto = {
                 coords = vec3(-250, 6315, 32),
-                checkIn = vec3(-254.54, 6331.78, 32.43),
                 beds = {
                     {coords = vec4(-252.43, 6312.25, 32.34, 313.48), model = 2117668672},
@@ -97,2 +99,3 @@
     },
 }
+
```

### `locales/en.json`

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-12-27; GPL-3.0, like the original.

Changed on 2026-12-27, line 73. Original:

```
To lay in bed
```

Ours:

```
Lie down
```
