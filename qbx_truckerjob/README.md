# qbx_truckerjob

The truck driver.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_truckerjob/tree/305ab83c507e8c5fc91f7ecc6d95f6082418b422
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/main.lua`

Changed on 2026-10-22, line 31. Original:

```
boxObject = CreateObject(boxModel, coords.x, coords.y, coords.z, true, true, false)
```

Ours:

```
boxObject = CreateObject(boxModel, coords.x, coords.y, coords.z, false, true, false) --[[bestrp:tb1]]
```

Changed on 2026-10-22, line 334. Original:

```
duration = 3000,
        position = 'bottom',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            mouse = false,
            combat = true,
            move = true,
        },
        anim = {
            dict = 'anim@gangops@facility@servers@',
            clip = 'hotwire'
```

Ours:

```
duration = 1500,
        position = 'bottom',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            mouse = false,
            combat = true,
            move = true,
        },
        anim = {
            dict = 'pickup_object',
            clip = 'putdown_low', flag = 0 --[[bestrp:tb2]]
```

Changed on 2026-10-24, line 332. Original:

```
local function deliver()
```

Ours:

```
local function deliver() ClearPedSecondaryTask(cache.ped) StopAnimTask(cache.ped, boxAnimDict, 'idle', 8.0) lib.requestAnimDict('pickup_object') --[[bestrp:tb3]]
```

Changed on 2026-12-24, line 180. Original:

```
marker:draw()
```

Ours:

```
--[[bestrp:tb5]]
```

Changed on 2026-12-24, line 238. Original:

```
marker:draw()
```

Ours:

```
--[[bestrp:tb6]]
```

Changed on 2026-12-26, line 501. Original:

```
    getNewLocation(location, drop)
```

Ours:

```
    stopCarryingBox() returningToStation = false if currentLocation.zoneCombo then currentLocation.zoneCombo:remove() end if DoesBlipExist(currentBlip) then RemoveBlip(currentBlip) end --[[bestrp:od26]] getNewLocation(location, drop)
```
