# pma-voice

Voice.

- Made by: Dillon Skaggs (AvarianKnight), https://github.com/AvarianKnight/pma-voice (Copyright (c) 2021 Dillon Skaggs)
- Original: https://github.com/AvarianKnight/pma-voice/tree/6c9d96ed7a02e30912f1a0ce92629bf9afbbca8c
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-23
- Finished pages: `ui/index.html`, `ui/js/app.js`. Their source code is in the folder `voice-ui/` at the address above; we changed the finished files, as shown below.

## What we changed

### `fxmanifest.lua`

Changed on 2026-12-23, line 27. Original:

```
server_scripts {
```

Ours:

```
server_scripts { "@ox_lib/init.lua", --[[bestrp:pv1]]
```

### `ui/index.html`

Changed on 2026-12-23, line 2. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/pma_voice.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

### `ui/js/app.js`

Changed on 2026-12-23, line 2. Original:

```
+" [Range] "
```

Ours:

```
/*bestrp:look*/
```
