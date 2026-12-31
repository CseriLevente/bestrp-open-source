# qbx_vehicleshop

The car dealer.

- Made by: QBCore, https://github.com/qbcore-fivem, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_vehicleshop/tree/3d9ed8a5befbea788f12a06ca078ddfe20a07455
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/main.lua`

Changed on 2026-12-25, line 425. Original:

```
size = shop.zone.size,
        rotation = coords.w,
```

Ours:

```
size = (function(size, lo, hi) return vec3(math.max(size.x, hi.x - lo.x + 1.2), size.y, size.z) end)(shop.zone.size, GetModelDimensions(joaat(shop.showroomVehicles[targetVehicle].vehicle))), rotation = shop.showroomVehicles[targetVehicle].coords.w, --[[bestrp:pd3]]
```

Changed on 2026-12-23, line 597. Original:

```
while not accepted do
```

Ours:

```
while accepted == nil do --[[bestrp:vs2]]
```

Changed on 2026-12-24, line 536. Original:

```
coords = vec2(1.0, 1.38),
```

Ours:

```
coords = vec2(1.0, 1.38), --[[bestrp:look3]] line = "testdrive", label = "Test drive", until_ = gameTimer + time * 1000, icon = "car", order = 40,
```

Changed on 2026-12-25, line 573. Original:

```
if vehPoint.currentDistance <= vehPoint.distance then
```

Ours:

```
if (vehPoint.currentDistance or math.huge) <= vehPoint.distance then --[[bestrp:fh2]]
```

### `config/shared.lua`

Changed on 2026-10-24, line 264. Original:

```
limit = 5.0,
```

Ours:

```
limit = 1.5, --[[bestrp:vs1]]
```

Changed on 2026-12-25, line 261. Original:

```
cycles = 'Bicycles'
```

Ours:

```
cycles = 'Bicycles', sports = 'Sports', super = 'Super', bestrpcars = 'BestRP Cars' --[[bestrp:lf3]]
```

Changed on 2026-12-25, lines 30, 32, 33, 34, 35, 36, 37, 38 and 122 more. Original:

```
= 'luxury',
```

Ours:

```
= 'pdm', --[[bestrp:pd1]]
```

Changed on 2026-12-25, line 222. Original:

```
'police4',
```

Ours:

```
'police4', 'oppressor', 'vigilante', 'scramjet', 'voltic2', 'paragon2', 'kuruma2', 'zr380', 'zr3802', 'zr3803', 'bestrpgt', --[[bestrp:pd2]]
```

Changed on 2026-12-24, line 4. Original:

```
minimumDown = 10,
```

Ours:

```
minimumDown = 40, --[[bestrp:vs3]]
```

Changed on 2026-12-25, line 282. Original:

```
52.5), vehicle = 'bati' },
                { coords = vec4(-50.66, -1093.05, 25.44, 222.5), vehicle = 'bati'
```

Ours:

```
52.5), vehicle = 'bmx' }, { coords = vec4(-50.66, -1093.05, 25.44, 222.5), vehicle = 'faggio2' --[[bestrp:fh1]]
```

Changed on 2026-12-30, line 362. Original:

```
vec3(-714.34, -1343.31, 0.0)
```

Ours:

```
vec3(-738.25, -1334.38, 1.6) --[[bestrp:vs4]]
```
