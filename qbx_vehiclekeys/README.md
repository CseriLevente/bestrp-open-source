# qbx_vehiclekeys

Car keys.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_vehiclekeys/tree/29bc1ee6b5500392b05c737934dec38756d75f3e
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client/main.lua`

Changed on 2026-12-25, line 262. Original:

```
local isLocked = not GetVehicleConfig(vehicle).noLock and 
```

Ours:

```
local isLocked = not GetIsVehicleAccessible(vehicle) and not GetVehicleConfig(vehicle).noLock and --[[bestrp:vk1]] 
```

### `config/shared.lua`

Changed on 2026-10-12, line 22. Original:

```
        findKeysChance = 0.5,
```

Ours:

```
        findKeysChance = 0.0, --[[bestrp:nr25]]
```
