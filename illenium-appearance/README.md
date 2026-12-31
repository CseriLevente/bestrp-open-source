# illenium-appearance

Clothes, hair and faces.

- Made by: snakewiz (Copyright (c) 2021 snakewiz) and iLLeniumStudios, https://github.com/iLLeniumStudios
- Original: https://github.com/iLLeniumStudios/illenium-appearance/tree/v5.7.0
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-31
- Finished page: `web/dist/index.html`. We changed the finished file, as shown below.

## What we changed

### `client/client.lua`

Changed on 2026-12-31, line 93. Original:

```
config.components   = Config.NewCharacterSections.Components
```

Ours:

```
config.components = Config.NewCharacterSections.Components local parts = config.componentConfig parts.masks, parts.bags, parts.bodyArmor = false, false, false --[[bestrp:fh9]]
```

### `client/stats.lua`

Changed on 2026-12-26, line 19. Original:

```
Wait(1000) -- Safety Delay
```

Ours:

```
local h, a = GetEntityHealth(cache.ped), GetPedArmour(cache.ped) Wait(1000) local now = GetEntityHealth(cache.ped) stats.health = now > 100 and stats.health - math.max(0, h - now) or now stats.armour = math.max(0, stats.armour - math.max(0, a - GetPedArmour(cache.ped))) --[[bestrp:od55]] -- Safety Delay
```

### `client/zones.lua`

Changed on 2026-12-30, line 151. Original:

```
sleep = 5
```

Ours:

```
sleep = 0 --[[bestrp:mi4]]
```

### `game/customization.lua`

Changed on 2026-12-30, line 590. Original:

```
RestorePlayerStats()

    if callback then
        callback(appearance)
    end

    callback = nil
    config = nil
    playerAppearance = nil
    playerCoords = nil
    cameraHandle = nil
    currentCamera = nil
    reverseCamera = nil
    isCameraInterpolating = nil
```

Ours:

```
--[[bestrp:mi2]] local told = callback; callback, config, playerAppearance, playerCoords, cameraHandle, currentCamera, reverseCamera, isCameraInterpolating = nil; RestorePlayerStats() if told then told(appearance) end
```

### `game/nui.lua`

Changed on 2026-12-30, line 4. Original:

```
RegisterNUICallback("appearance_get_locales"
```

Ours:

```
RegisterNUICallback("bestrp_hands", function(style, cb) if client.getConfig() and not IsNuiFocused() then SetNuiFocus(true, true) end cb({ clothing = Config.ClothingCost, barber = Config.BarberCost, surgeon = Config.SurgeonCost, tattoo = Config.TattooCost, each = Config.ChargePerTattoo, base = constants.HAIR_DECORATIONS[client.getPedDecorationType()][style] }) end) --[[bestrp:mi1]] RegisterNUICallback("appearance_get_locales"
```

### `locales/en.lua`

Changed on 2026-12-26, line 325. Original:

```
tattoo = "Tattoo Shop - Price: $%d",
```

Ours:

```
tattoo = "Tattoo Shop - \36%d for each tattoo", --[[bestrp:od28]]
```

Changed on 2026-12-26, line 362. Original:

```
title = "Exploit!",
                description = "You didn't have enough money! Tried to exploit the system!"
```

Ours:

```
title = "Not enough cash", description = "This costs more cash than you carry." --[[bestrp:od29]]
```

Changed on 2026-12-30, line 161. Original:

```
title = "Cancelled Customization",
        description = "Customization not saved"
```

Ours:

```
title = "Nothing changed", description = "You look as you came in." --[[bestrp:mi3]]
```

### `shared/config.lua`

Changed on 2026-12-25, line 61. Original:

```
Tattoos = true
```

Ours:

```
Tattoos = false --[[bestrp:fh3]]
```

Changed on 2026-12-29, line 55. Original:

```
Ped = true,
```

Ours:

```
Ped = false, --[[bestrp:fh8]]
```

Changed on 2026-12-26, line 561. Original:

```
Config.ClothingRooms = {
```

Ours:

```
Config.ClothingRooms = { { job = "ambulance", coords = vector4(308.26, -602.24, 43.29, 160.0), size = vector3(1.1, 1.2, 4), rotation = 340, usePoly = false, points = {} }, --[[bestrp:od23]]
```

### `shared/theme.lua`

Changed on 2026-12-23, line 3. Original:

```
currentTheme = "qb-core"
```

Ours:

```
currentTheme = "default" --[[bestrp:look]]
```

### `web/dist/index.html`

Changed on 2026-12-30, line 11. Original:

```
</head>
```

Ours:

```
<script>addEventListener("message",function(e){window.bestrpLook&&bestrpLook(e)})</script><script src="https://cfx-nui-bestrp_ui/web/mirror.js" onerror="var l=this;setTimeout(function(){document.head.append(Object.assign(document.createElement('script'),{src:l.src,onerror:l.onerror}))},3000)"></script><link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/appearance.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```
