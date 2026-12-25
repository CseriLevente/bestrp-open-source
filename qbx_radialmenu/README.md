# qbx_radialmenu

The wheel menu. Clothing menu: from dpClothing by Dullpear.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_radialmenu/tree/828b3d5529c3923522ab102123265c56340c8c7a
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client/main.lua`

Changed on 2026-10-04, line 113. Original:

```
{{
        id = 'vehicle-flip',
        label = locale('options.flip'),
        icon = 'car-burst',
        onSelect = function()
            TriggerEvent('radialmenu:flipVehicle')
            lib.hideRadial()
        end
    }}
```

Ours:

```
{}
```

### `client/trunk.lua`

Changed on 2026-12-25, line 29. Original:

```
local function DrawText3Ds(x, y, z, text)
```

Ours:

```
local function DrawText3Ds(x, y, z, text) --[[bestrp:look6]] local bestrpOut = text == locale("general.get_out_trunk_button") if bestrpOut then for _, k in ipairs({ 21, 22, 23, 24, 25, 140, 141, 142, 257 }) do DisableControlAction(0, k, true) end end if qbx.bestrpText and qbx.bestrpText("Line", bestrpOut and "out" or "lid", { text = text, icon = "car" }, bestrpOut and 50 or 51) then return end
```

Changed on 2026-12-25, line 69. Original:

```
local function getClosestPlayer(distance)
```

Ours:

```
local bestrpCar, bestrpAt --[[bestrp:tr1]] local function bestrpOut(car) local ped = cache.ped if IsEntityAttached(ped) and not IsPedInAnyVehicle(ped, true) then DetachEntity(ped, true, true) end ClearPedTasks(ped) SetEntityCollision(ped, true, true) bestrpCar = nil if car and DoesEntityExist(car) then local min, max = GetModelDimensions(GetEntityModel(car)) local from = GetOffsetFromEntityInWorldCoords(car, 0.0, min.y + 0.9, max.z + 0.1) for _, o in ipairs({ { 0.0, min.y - 0.7 }, { max.x + 0.6, min.y + 0.9 }, { min.x - 0.6, min.y + 0.9 }, { 0.0, max.y + 0.7 }, { 0.0, 0.0 } }) do local to = GetOffsetFromEntityInWorldCoords(car, o[1], o[2], 0.3) local _, hit = GetShapeTestResult(StartExpensiveSynchronousShapeTestLosProbe(from.x, from.y, from.z, to.x, to.y, to.z, 1 + 16, ped, 4)) if hit ~= 1 and hit ~= true or o[2] == 0.0 then local ok, z = GetGroundZFor_3dCoord(to.x, to.y, to.z + 0.5, false) if o[2] == 0.0 then ok, z = true, GetEntityCoords(car).z + max.z end SetEntityCoords(ped, to.x, to.y, ok and z or to.z - 0.8, false, false, false, false) return end end elseif bestrpAt then local ok, z = GetGroundZFor_3dCoord(bestrpAt.x, bestrpAt.y, bestrpAt.z + 0.8, false) SetEntityCoords(ped, bestrpAt.x, bestrpAt.y, ok and z or bestrpAt.z - 0.5, false, false, false, false) end end local function bestrpIn(car) local ped, class = cache.ped, GetVehicleClass(car) local min, axle = GetModelDimensions(GetEntityModel(car)), GetEntityBoneIndexByName(car, "wheel_lr") local at = GetWorldPositionOfEntityBone(car, axle) local z = axle ~= -1 and GetOffsetFromEntityGivenWorldCoords(car, at.x, at.y, at.z).z or min.z + 0.3 local function hold() SetEntityCollision(ped, false, false) AttachEntityToEntity(ped, car, 0, 0.0, min.y + 1.0, z + ((class == 2 or class >= 9 and class <= 12) and 0.5 or 0.3), 0.0, 0.0, 90.0, false, false, false, true, 2, true) end hold() bestrpCar, bestrpAt = car, GetEntityCoords(ped) local plate = qbx.getVehiclePlate(car) CreateThread(function() for _ = 1, 12 do Wait(100) if inTrunk and bestrpCar == car and DoesEntityExist(car) and not IsEntityAttached(ped) and not LocalPlayer.state.isDead then hold() end end while inTrunk and bestrpCar == car do local there = DoesEntityExist(car) and IsEntityAttachedToEntity(ped, car) and not IsPedInAnyVehicle(ped, true) and not LocalPlayer.state.isDead if not there then inTrunk, isKidnapped = false, false TriggerServerEvent("qb-trunk:server:setTrunkBusy", plate, false) TrunkCam(false) if IsPedInAnyVehicle(ped, true) then SetEntityCollision(ped, true, true) else bestrpOut(car) end return end bestrpAt = GetEntityCoords(ped) Wait(250) end end) end AddEventHandler("onResourceStop", function(name) if name == GetCurrentResourceName() and inTrunk then TrunkCam(false) bestrpOut(bestrpCar) end end) local function getClosestPlayer(distance)
```

Changed on 2026-12-25, lines 116, 175. Original:

```
AttachEntityToEntity(cache.ped, closestVehicle, 0, offset.x, offset.y, offset.z, 0, 0, 40.0, true, true, true, true, 1, true)
```

Ours:

```
bestrpIn(closestVehicle) --[[bestrp:tr2]]
```

Changed on 2026-12-25, lines 136, 238. Original:

```
SetEntityCoords(cache.ped, vehCoords.x, vehCoords.y, vehCoords.z, false, false, false, false)
```

Ours:

```
bestrpOut(vehicle) --[[bestrp:tr3]]
```

### `config/client.lua`

A part of this file, the clothing menu, is from dpClothing by Dullpear (https://github.com/andristum/dpclothing), which names no licence. So the whole file is not here, only what we changed in it.

Changed on 2026-10-22, line 371. Original:

```
{
                id = 'npcMission',
                icon = 'taxi',
                label = 'NPC Mission',
                event = 'qb-taxi:client:DoTaxiNpc',
            },
```

Ours:

```
--[[bestrp:tx1]]
```

Changed on 2026-10-22, line 25. Original:

```
{
                    id = 'cornerselling',
                    icon = 'cannabis',
                    label = 'Corner Selling',
                    event = 'qb-drugs:client:cornerselling'
                },
```

Ours:

```
--[[bestrp:cs1]]
```
