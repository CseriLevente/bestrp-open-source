# qbx_idcard

The identity card. The flag: Copyright (c) 2017 Go Squared Ltd. (MIT, `../LICENSES/MIT-flags.txt`).

- Made by: uyuyorum, https://github.com/alp1x/um-idcard, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_idcard/tree/d7594012d398bad6b0726e59cf45ea67fda3f67c
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `config/shared.lua`

Changed on 2026-12-25, lines 16, 22, 28, 34. Original:

```
https://i.ibb.co/vxvGzg1/card.png
```

Ours:

```

```

### `fxmanifest.lua`

Changed on 2026-12-25, line 40. Original:

```
'web/badges/*.png',
```

Ours:

```
--[[bestrp:pic4]]
```

### `main/client.lua`

Changed on 2026-11-01, line 88. Original:

```
exports.ox_inventory:displayMetadata({
    firstname = 'Firstname',
    lastname = 'Lastname',
    nationality = 'Nationality',
    birthdate = 'Birthdate',
    citizenid = 'eID'
})
```

Ours:

```
--[[bestrp:idcard-wait]] local function bestrpIdcardMeta()
    CreateThread(function()
        for _ = 1, 20 do
            if GetResourceState('ox_inventory') == 'started' and pcall(function()
                exports.ox_inventory:displayMetadata({
                    firstname = 'Firstname',
                    lastname = 'Lastname',
                    nationality = 'Nationality',
                    birthdate = 'Birthdate',
                    citizenid = 'eID'
                })
            end) then return end
            Wait(500)
        end
        print('[bestrp] qbx_idcard: ox_inventory export displayMetadata not available after 10 s (ID card tooltips unlabeled)')
    end)
end
bestrpIdcardMeta()
AddEventHandler('onClientResourceStart', function(res) if res == 'ox_inventory' then bestrpIdcardMeta() end end)
```

### `web/css/style.css`

Changed on 2026-12-25, line 2. Original:

```
@import url("https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap");
```

Ours:

```
/*bestrp:own*/
```

Changed on 2026-12-25, line 3. Original:

```
@import url('https://fonts.googleapis.com/css2?family=Alex+Brush&family=Inter:wght@100&display=swap');
```

Ours:

```
/*bestrp:own*/
```

### `web/index.html`

Changed on 2026-12-23, line 10. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/qbx_idcard.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 8. Original:

```
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
```

Ours:

```
<!--bestrp:own-->
```

### `web/js/config.js`

Changed on 2026-12-25, lines 15, 21, 27, 33. Original:

```
https://i.ibb.co/vxvGzg1/card.png
```

Ours:

```

```

### Taken out

These files of the original are not on our server: `web/badges/examplebadge.png`.
