# qbx_scoreboard

The list of players. `html/jquery.js` is jQuery 3.6.0, unchanged (MIT, `../LICENSES/MIT-jquery.txt`); the maker's page fetched it from jquery.com, ours has it beside it.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_scoreboard/tree/7fe041f64039ce5dd8baa3afea8d5424836ecc89
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/main.lua`

Changed on 2026-12-24, line 36. Original:

```
coords = vec3(pedCoords.x, pedCoords.y, pedCoords.z + 1.0),
```

Ours:

```
coords = vec3(pedCoords.x, pedCoords.y, pedCoords.z + 1.0), --[[bestrp:look4]] entity = player.ped, up = 1.0,
```

Changed on 2026-12-30, line 53. Original:

```
maxPlayers = config.maxPlayers,
```

Ours:

```
maxPlayers = GlobalState.MaxPlayers or config.maxPlayers, --[[bestrp:look7]]
```

Changed on 2026-12-30, line 48. Original:

```
onDutyAdmins = admins
```

Ours:

```
onDutyAdmins = admins --[[bestrp:look8]] local rows = {} for k, v in pairs(GlobalState.illegalActions or {}) do rows[k] = v.label end SendNUIMessage({ action = "setup", items = rows })
```

### `html/style.css`

Changed on 2026-12-25, line 2. Original:

```
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200&display=swap');
```

Ours:

```
/*bestrp:own*/
```

### `html/ui.html`

Changed on 2026-12-23, line 13. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/qbx_scoreboard.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 9. Original:

```
https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.11.2/css/all.css"
```

Ours:

```
https://cfx-nui-bestrp_ui/web/icons.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"
```

Changed on 2026-12-25, line 8. Original:

```
https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj+3OJU5yExlq6GSYGSHk7tPXikynS7ogEvDej/m4=" crossorigin="anonymous"
```

Ours:

```
jquery.js"
```
