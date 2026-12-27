# qbx_adminmenu

The menu of the staff.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_adminmenu/tree/48ebe7bbd154f8423211b4591dae0137ed3ea919
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/admin.lua`

Changed on 2026-12-26, line 226. Original:

```
ExecuteCommand('setmodel ' .. input)
```

Ours:

```
ExecuteCommand('setmodel ' .. tostring(input[1])) --[[bestrp:od41]]
```

Changed on 2026-12-26, line 228. Original:

```
ExecuteCommand('refreshskin')
```

Ours:

```
ExecuteCommand('reloadskin') --[[bestrp:od42]]
```

### `client/player.lua`

Changed on 2026-12-26, line 287. Original:

```
exports.ox_inventory:openInventory('player', selectedPlayer.id)
```

Ours:

```
ExecuteCommand('viewinv ' .. selectedPlayer.id) --[[bestrp:od38]]
```

### `client/server.lua`

Changed on 2026-12-26, line 20. Original:

```
TriggerServerEvent('inventory:server:OpenInventory', 'stash', input[1])
        TriggerEvent('inventory:client:SetCurrentStash', input[1])
```

Ours:

```
ExecuteCommand('viewinv ' .. input[1]) --[[bestrp:od39]]
```

Changed on 2026-12-26, line 4. Original:

```
function(time) TriggerServerEvent('qb-weathersync:server:setTime', time) end,
```

Ours:

```
function(time) if GlobalState.bestrpAlwaysDay then return exports.qbx_core:Notify('It is always day in this city: the settings file keeps the clock at noon.', 'error') end TriggerServerEvent('qb-weathersync:server:setTime', time) end, --[[bestrp:od40]]
```

### `client/vehicle.lua`

Changed on 2026-12-26, line 107. Original:

```
ExecuteCommand('fix')
```

Ours:

```
if cache.vehicle and cache.seat == -1 then SetVehicleFixed(cache.vehicle) SetVehicleDeformationFixed(cache.vehicle) SetVehicleEngineHealth(cache.vehicle, 1000.0) SetVehicleBodyHealth(cache.vehicle, 1000.0) exports.qbx_core:Notify('The vehicle is as good as new.', 'success') else exports.qbx_core:Notify('Sit at the wheel of it first.', 'error') end --[[bestrp:od37]]
```
