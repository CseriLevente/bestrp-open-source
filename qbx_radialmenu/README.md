# qbx_radialmenu

The wheel menu.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_radialmenu/tree/828b3d5529c3923522ab102123265c56340c8c7a
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-27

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

Changed on 2026-12-25, line 7. Original:

```
local disabledTrunk = {
```

Ours:

```
local disabledTrunk = { [`bestrpgt`] = "bestrpgt", --[[bestrp:tr5]]
```

### `config/client.lua`

Changed on 2026-10-22, line 235. Original:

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

Changed on 2026-12-27, line 26. Original:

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
--[[bestrp:cs1]] { id = 'crew', icon = 'people-group', label = 'Crew', event = 'bestrp_life:client:crewOpen' },
```

Changed on 2026-12-25, line 2. Original:

```
local bags = {[40] = true, [41] = true, [44] = true, [45] = true}
```

Ours:

```
--[[bestrp:cl1]] local function piece(id, icon, label) return { id = id, icon = icon, label = label, event = 'bestrp_life:client:clothes', args = id } end
```

Changed on 2026-12-25, line 73. Original: not printed here. A clothing menu and its settings stood there, from dpClothing by Dullpear, https://github.com/andristum/dpclothing, which names no licence. They are not on our server any more; `bestrp_life`, a script of our own, does that now.

Ours:

```
{   --[[bestrp:cl2]]
            id = 'clothing',
            icon = 'shirt',
            label = 'Clothing',
            items = {
                piece('mask', 'masks-theater', 'Mask'), piece('hat', 'hat-cowboy-side', 'Hat'), piece('glasses', 'glasses', 'Glasses'),
                piece('vest', 'vest', 'Vest'), piece('bag', 'bag-shopping', 'Bag'), piece('top', 'shirt', 'Top'), piece('gloves', 'mitten', 'Gloves'),
                piece('pants', 'user', 'Pants'), piece('shoes', 'shoe-prints', 'Shoes'), piece('neck', 'user-tie', 'Neck'), piece('ear', 'ear-deaf', 'Ear Piece'),
                piece('watch', 'stopwatch', 'Watch'), piece('bracelet', 'user', 'Bracelet'), piece('jacket', 'shirt', 'Open / Close Jacket'),
                piece('visor', 'hat-cowboy-side', 'Visor'), piece('dress', 'user', 'Put All On'),
            },
        },
    },

    jobItems = {
```

Changed on 2026-12-25, line 472. Original: not printed here. A clothing menu and its settings stood there, from dpClothing by Dullpear, https://github.com/andristum/dpclothing, which names no licence. They are not on our server any more; `bestrp_life`, a script of our own, does that now.

Ours:

```
--[[bestrp:cl3]]
}
```

Changed on 2026-12-25, line 68. Original:

```
{
                            id = 'takeHostage',
                            icon = 'child',
                            label = 'Take Hostage',
                            event = 'police:client:TakeHostage',
                        },
```

Ours:

```
--[[bestrp:fh4]]
```

Changed on 2026-12-26, line 95. Original:

```
{
                id = 'resetHouse',
                icon = 'key',
                label = 'Reset House Lock',
                event = 'qb-houses:client:ResetHouse',
            },
            {
                id = 'revokeDriversLicense',
                icon = 'id-card',
                label = 'Revoke Drivers License',
                event = 'police:client:SeizeDriverLicense',
            },
```

Ours:

```
{ id = 'fine', icon = 'file-invoice-dollar', label = 'Fine', command = 'fine', args = '' }, { id = 'seizeCar', icon = 'warehouse', label = 'Seize Car', command = 'impound', args = '' }, --[[bestrp:od9]]
```

Changed on 2026-12-26, line 253. Original:

```
gangItems = {},
```

Ours:

```
gangItems = (function() local items = {} for _, gang in ipairs({ 'ballas', 'cartel', 'families', 'lostmc', 'triads', 'vagos' }) do items[gang] = { { id = 'gangMenu', icon = 'users', label = 'Gang Menu', event = 'bestrp:client:gangMenu' } } end return items end)(), --[[bestrp:od12]]
```

### Taken out

These files of the original are not on our server: `client/clothing.lua`.
