# MugShotBase64

The photo for a card or a file. The page that turns the picture into a file is ours; the maker's page and its four files of TensorFlow and BodyPix are not on our server.

- Made by: Mohammad amin Jafarian (BaziForYou), https://github.com/BaziForYou/MugShotBase64 (Copyright (c) 2023 Mohammad amin Jafarian)
- Original: https://github.com/BaziForYou/MugShotBase64/tree/9fac1e8783f447666710a6518d4adef08f9cf300
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client.lua`

Changed on 2026-12-25, line 38. Original:

```
RegisterNUICallback('Answer', function(data)
```

Ours:

```
RegisterNUICallback('Answer', function(data, cb) cb(1) --[[bestrp:ms1]]
```

Changed on 2026-12-25, line 58. Original:

```
RegisterCommand("base64mugshotNormal",function(source,args,rawCommand)
  print(GetMugShotBase64(GetPlayerPed(-1),false))
end,false)

RegisterCommand("base64mugshotTrasParent",function(source,args,rawCommand)
  print(GetMugShotBase64(GetPlayerPed(-1),true))
end,false)
```

Ours:

```
--[[bestrp:ms2]]
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 12. Original:

```

  "html/js/models/*",
```

Ours:

```
 --[[bestrp:ms4]]
```

### `html/index.html`

Written anew by us, 2026-12-25. It takes the place of the maker's file, which is at the address above.

### `html/js/script.js`

Written anew by us, 2026-12-25. It takes the place of the maker's file, which is at the address above.

### Taken out

These files of the original are not on our server: `html/js/body-pix@2.0`, `html/js/models/group1-shard1of1.bin`, `html/js/models/model-stride16.json`, `html/js/tfjs@1.2`.
