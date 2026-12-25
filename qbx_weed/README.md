# qbx_weed

Plants.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_weed/tree/04fe6bac0fdbfce9224f3f848ee30cde933f60ae
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-11-03

## What we changed

### `client/main.lua`

Changed on 2026-10-22, lines 191, 236. Original:

```
    LocalPlayer.state:set('invBusy', true, true)
```

Ours:

```
    LocalPlayer.state:set('invBusy', true, true) local bestrpBusy <close> = setmetatable({}, { __close = function() LocalPlayer.state:set('invBusy', false, true) end }) --[[bestrp:wd1]]
```

Changed on 2026-10-22, line 305. Original:

```
RegisterNetEvent('qbx_weed:client:refreshPlantStats', function()
```

Ours:

```
RegisterNetEvent('qbx_weed:client:refreshPlantStats', function() if not currentProperty then return end --[[bestrp:wd2]]
```

Changed on 2026-10-22, line 322. Original:

```
    if source == '' or GetInvokingResource() then return end
```

Ours:

```
    if source == '' or GetInvokingResource() then return end bestrpKeepOutside = not currentProperty --[[bestrp:wd3a]]
```

Changed on 2026-11-03, line 81. Original:

```
local function despawnOutsidePlants(property)
```

Ours:

```
local bestrpKeepOutside = false local function bestrpRefresh(fresh) fresh = fresh or {} local keep, todo, gone = {}, {}, false for i = 1, #fresh do local p = fresh[i] local r = bestrpPots[p.id] if r and r.s == p.stage and r.o == p.sort and DoesEntityExist(r.h) and GetEntityModel(r.h) == r.m then keep[p.id] = true else todo[#todo + 1] = p end end for id, r in pairs(bestrpPots) do if not keep[id] then if DoesEntityExist(r.h) and GetEntityModel(r.h) == r.m then DeleteObject(r.h) gone = true end bestrpPots[id] = nil end end if gone then Wait(200) end if currentProperty then return end plantsSpawned = false outsidePlants = todo spawnOutsidePlants() outsidePlants = fresh end local function despawnOutsidePlants(property) if bestrpKeepOutside then bestrpKeepOutside = false return end --[[bestrp:wd3b]]
```

Changed on 2026-11-03, line 344. Original:

```
    outsidePlants = lib.callback.await('qbx_weed:server:getOutsidePlants', false, closePlants)
```

Ours:

```
    local bestrpFresh = lib.callback.await('qbx_weed:server:getOutsidePlants', false, closePlants) bestrpRefresh(bestrpFresh) --[[bestrp:wd3c]]
```

Changed on 2026-10-24, line 178. Original:

```
local function placePlant(type, item)
```

Ours:

```
local function placePlant(type, item) if GetResourceState('bestrp_core') == 'started' then local bestrpOk, bestrpAllowed = pcall(lib.callback.await, 'bestrp_core:weedZoneCheck', false) if bestrpOk and bestrpAllowed == false then return end end --[[bestrp:wd5]]
```

Changed on 2026-11-03, line 16. Original:

```
local function spawnPropertyPlants()
```

Ours:

```
local bestrpPots = {} local function bestrpGround(prop, plant) pcall(function() if plant.id then bestrpPots[plant.id] = { h = prop, m = GetEntityModel(prop), s = plant.stage, o = plant.sort } end end) pcall(function() local c = plant.coords local pz = c.z - 1.0 local found, gz = GetGroundZFor_3dCoord(c.x, c.y, c.z + 1.0, false) if found and math.abs(gz - pz) <= 1.5 then pz = gz end print(("[bestrp] weed pot: stage %s, snap %.2f over the planting ground, probe moved it %.2f"):format(plant.stage, GetEntityCoords(prop).z - pz, pz - (c.z - 1.0))) local cur = GetEntityCoords(prop) if math.abs(cur.z - pz) > 0.15 then local off = 0.0 local okd, mn = pcall(GetModelDimensions, GetEntityModel(prop)) if okd and mn and math.abs(mn.z) <= 0.3 then off = -mn.z end SetEntityCoordsNoOffset(prop, c.x, c.y, pz + off, false, false, false) end FreezeEntityPosition(prop, true) end) end local function spawnPropertyPlants() --[[bestrp:wd6a]]
```

Changed on 2026-10-24, lines 26, 45. Original:

```
        PlaceObjectOnGroundProperly(plantProp)
```

Ours:

```
        PlaceObjectOnGroundProperly(plantProp) bestrpGround(plantProp, plant) --[[bestrp:wd6b]]
```
