# qbx_storerobbery

Store robberies.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_storerobbery/tree/9ba1cc7f76644a98d0819a8c2bb22aa6f3310822
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/main.lua`

Changed on 2026-10-03, line 66. Original:

```
TriggerServerEvent('police:server:policeAlert')
```

Ours:

```
if GetResourceState('ps-dispatch') == 'started' then exports['ps-dispatch']:StoreRobbery() else TriggerServerEvent('police:server:policeAlert', 'Store robbery in progress') end -- BESTRP K-D6
```

Changed on 2026-12-26, line 49. Original:

```
local leoCount = lib.callback.await('qbx_storerobbery:server:leoCount', false)
```

Ours:

```
do return true end --[[bestrp:od16]] local leoCount = lib.callback.await('qbx_storerobbery:server:leoCount', false)
```

### `config/shared.lua`

Changed on 2026-10-03, line 3. Original:

```
    minimumCops = 0,
```

Ours:

```
    minimumCops = GetConvarInt('bestrp:crime:storeMinCops', 2), -- BESTRP K-D4: replicated convar (setr), see bestrp.cfg
```

Changed on 2026-10-03, lines 90, 91, 92, 93, 94, 112, 113, 114 and 3 more. Original:

```
type = "padlock"
```

Ours:

```
type = "keypad"
```

Changed on 2026-12-23, line 34. Original:

```
safeKey = 16, camId = 29},
        [30] = {coords = vec3(-1486.26, -378.0, 40.16), robbed = false, time = 0, safeKey = 17, camId = 30},
        [31] = {coords = vec3(1134.15, -982.53, 46.41), robbed = false, time = 0, safeKey = 18, camId = 31},
        [32] = {coords = vec3(1165.9, 2710.81, 38.15), robbed = false, time = 0, safeKey = 19, camId = 32},
        [33] = {coords = vec3(-2966.46, 390.89, 15.04), robbed = false, time = 0, safeKey = 21, camId = 33}
```

Ours:

```
safeKey = 15, camId = 29}, [30] = {coords = vec3(-1486.26, -378.0, 40.16), robbed = false, time = 0, safeKey = 16, camId = 30}, [31] = {coords = vec3(1134.15, -982.53, 46.41), robbed = false, time = 0, safeKey = 17, camId = 31}, [32] = {coords = vec3(1165.9, 2710.81, 38.15), robbed = false, time = 0, safeKey = 18, camId = 32}, [33] = {coords = vec3(-2966.46, 390.89, 15.04), robbed = false, time = 0, safeKey = 19, camId = 33} --[[bestrp:sk5]]
```

Changed on 2026-12-30, line 78. Original:

```
31.19, -1339.27, 29.5), type = "keypad", robbed = false, camId = 4},
        [3] = {coords = vec3(28.15, -1339.23, 29.5)
```

Ours:

```
28.15, -1339.23, 29.5), type = "keypad", robbed = false, camId = 4}, [3] = {coords = --[[bestrp:sk6]] vec3(-43.43, -1748.3, 29.42)
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 25. Original:

```
'html/index.html',
    'html/script.js',
    'html/style.css',
    'html/reset.css'
```

Ours:

```
'html/index.html' --[[bestrp:lk1]]
```

### `html/index.html`

Written by us, 2026-12-30. It stands in this folder and takes the place of the original's file.

### Taken out

These files of the original are not on our server: `html/reset.css`, `html/script.js`, `html/style.css`.
