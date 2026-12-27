# qbx_prison

The prison.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_prison/tree/977634bbaf1757dba3e6d95f0b7dd3be693e11ae
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client/jobs.lua`

Changed on 2026-12-23, line 43. Original:

```
JailTime -= math.random(1, 2)
```

Ours:

```
JailTime = math.max(1, JailTime - math.random(1, 2)) --[[bestrp:jt1]]
```

Changed on 2026-12-24, line 22. Original:

```
function CreateJobBlip()
```

Ours:

```
RegisterNetEvent("qbx_prison:client:bestrpLess", function(n) if not GetInvokingResource() and InJail and type(n) == "number" and n > 0 then JailTime = math.max(1, JailTime - n) end end) function CreateJobBlip() CurrentJob = nil SetTimeout(2000, function() if InJail and IsScreenFadedOut() then DoScreenFadeIn(1000) end end) do return end --[[bestrp:jt2]]
```

### `client/main.lua`

Changed on 2026-10-22, line 143. Original:

```
TriggerServerEvent('qb-clothes:loadPlayerSkin')
```

Ours:

```
TriggerServerEvent('qb-clothes:loadPlayerSkin') TriggerEvent('illenium-appearance:client:reloadSkin', true) --[[bestrp:pr1]]
```

Changed on 2026-12-23, line 233. Original:

```
TriggerServerEvent("prison:server:SetJailStatus", JailTime)
```

Ours:

```
if bestrpClock ~= BestRPClock then JailTime = JailTime + 1 return end TriggerServerEvent("prison:server:SetJailStatus", JailTime) if JailTime <= 0 then TriggerServerEvent('qbx_prison:server:playerAsksToLeave') end --[[bestrp:pr3]]
```

Changed on 2026-11-01, line 127. Original:

```
DoScreenFadeOut(1100)
```

Ours:

```
DoScreenFadeOut(1100) Wait(1200) local bestrpCell = config.locations.spawns[math.random(1, #config.locations.spawns)] SetEntityCoords(cache.ped, bestrpCell.coords.x, bestrpCell.coords.y, bestrpCell.coords.z - 0.9, false, false, false, false) SetEntityHeading(cache.ped, bestrpCell.coords.w) RequestCollisionAtCoord(bestrpCell.coords.x, bestrpCell.coords.y, bestrpCell.coords.z - 0.9) local bestrpCollisionEnd = GetGameTimer() + 4000 while not HasCollisionLoadedAroundEntity(cache.ped) and GetGameTimer() < bestrpCollisionEnd do RequestCollisionAtCoord(bestrpCell.coords.x, bestrpCell.coords.y, bestrpCell.coords.z - 0.9) Wait(50) end --[[bestrp:pr6]]
```

Changed on 2026-11-01, line 131. Original:

```
local function release()
```

Ours:

```
local function release() BestRPReleased = (BestRPReleased or 0) + 1 --[[bestrp:pr5a]]
```

Changed on 2026-12-23, line 210. Original:

```
local function initPrison(time)
```

Ours:

```
local function initPrison(time) local bestrpReleased, bestrpClock = BestRPReleased or 0, (BestRPClock or 0) + 1 InJail, BestRPClock = false, bestrpClock --[[bestrp:pr5b]]
```

Changed on 2026-11-08, line 214. Original:

```
FreezeEntityPosition(cache.ped, false)
```

Ours:

```
if (BestRPReleased or 0) ~= bestrpReleased then return end --[[bestrp:pr5c]] FreezeEntityPosition(cache.ped, false)
```

Changed on 2026-11-08, line 101. Original:

```
local function takePhoto()
```

Ours:

```
local function takePhoto() local bestrpRel, bestrpWait = BestRPReleased or 0, Wait local function Wait(ms) local bestrpEnd = GetGameTimer() + ms repeat bestrpWait(ms > 100 and 100 or ms) if (BestRPReleased or 0) ~= bestrpRel then error('bestrp:photo', 0) end until GetGameTimer() >= bestrpEnd end --[[bestrp:pr7]]
```

Changed on 2026-11-08, line 212. Original:

```
        takePhoto()
```

Ours:

```
local bestrpOk, bestrpErr = pcall(takePhoto) if not bestrpOk then FreezeEntityPosition(cache.ped, false) if bestrpErr ~= 'bestrp:photo' then error(bestrpErr, 0) end end --[[bestrp:pr8]]
```

Changed on 2026-12-24, line 281. Original:

```
exports.qbx_core:Notify( locale("error.do_some_work", "Electrician"), "error")
```

Ours:

```
--[[bestrp:pr10]]
```

### `config/shared.lua`

Changed on 2026-12-25, line 78. Original:

```
spawns = {
```

Ours:

```
spawns = { { coords = vec4(1765.67, 2565.91, 46.46, 87.2), animation = 'smoke' }, { coords = vec4(1766.00, 2563.00, 46.47, 84.9), animation = 'smoke' }, { coords = vec4(1763.00, 2564.00, 46.47, 85.5), animation = 'smoke' }, { coords = vec4(1769.00, 2564.00, 46.47, 85.8), animation = 'smoke' }, { coords = vec4(1761.00, 2566.00, 46.47, 87.0), animation = 'smoke' }, { coords = vec4(1764.00, 2561.00, 46.47, 83.1), animation = 'smoke' }, { coords = vec4(1768.00, 2561.00, 46.47, 83.5), animation = 'smoke' }, { coords = vec4(1761.00, 2562.00, 46.47, 83.7), animation = 'smoke' }, { coords = vec4(1771.00, 2562.00, 46.49, 84.5), animation = 'smoke' }, { coords = vec4(1766.00, 2559.00, 46.47, 81.8), animation = 'smoke' }, { coords = vec4(1759.00, 2564.00, 46.47, 85.2), animation = 'smoke' }, { coords = vec4(1758.00, 2567.00, 46.47, 87.8), animation = 'smoke' } }, bestrpCellSpawns = { --[[bestrp:pr11]]
```

### `locales/en.json`

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-11-01; GPL-3.0, like the original.

Changed on 2026-10-22, line 9. Original:

```
in jail for %s months
```

Ours:

```
in jail for %s minutes
```

Changed on 2026-10-22, line 33. Original:

```
to... %s months
```

Ours:

```
to... %s minutes
```

Changed on 2026-11-01, line 41. Original:

```
Your time is up! Check yourself out at the visitors center
```

Ours:

```
Your time is up! You are being released.
```
