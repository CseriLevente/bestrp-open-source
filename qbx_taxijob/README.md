# qbx_taxijob

The taxi. `html/jquery.js` is jQuery 3.6.0, unchanged (MIT, `../LICENSES/MIT-jquery.txt`); the maker's page fetched it from jquery.com, ours has it beside it.

- Made by: QBCore, https://github.com/qbcore-fivem (Copyright (C) 2021 Joshua Eger), and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_taxijob/tree/f386f56bd3e07e1dd0123dd2fd3e476726513919
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client/main.lua`

Changed on 2026-10-22, line 506. Original:

```
RegisterNetEvent('qb-taxi:client:DoTaxiNpc', function()
```

Ours:

```
RegisterNetEvent('qb-taxi:client:DoTaxiNpc', function() do return end --[[bestrp:tx3]]
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 26. Original:

```
'html/meter.js',
```

Ours:

```
'html/meter.js',
    'html/jquery.js',
```

### `html/meter.css`

Changed on 2026-12-25, line 2. Original:

```
@import url("https://fonts.googleapis.com/css2?family=Exo+2:wght@300;400;500;600;700&display=swap");
```

Ours:

```
/*bestrp:own*/
```

### `html/meter.html`

Changed on 2026-12-23, line 12. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/qbx_taxijob.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 8. Original:

```
https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj+3OJU5yExlq6GSYGSHk7tPXikynS7ogEvDej/m4=" crossorigin="anonymous"
```

Ours:

```
jquery.js"
```

Changed on 2026-12-25, line 9. Original:

```
<script src="https://code.jquery.com/ui/1.13.0/jquery-ui.min.js" integrity="sha256-hlKLmzaRlE8SCJC1Kw8zoUbU8BxA+8kR3gseuKfMjxA=" crossorigin="anonymous"></script>
```

Ours:

```
<!--bestrp:own-->
```
