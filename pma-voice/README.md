# pma-voice

Voice.

- Made by: Dillon Skaggs (AvarianKnight), https://github.com/AvarianKnight/pma-voice (Copyright (c) 2021 Dillon Skaggs)
- Original: https://github.com/AvarianKnight/pma-voice/tree/6c9d96ed7a02e30912f1a0ce92629bf9afbbca8c
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-31
- Finished pages: `ui/index.html`, `ui/js/app.js`. Their source code is in the folder `voice-ui/` at the address above; we changed the finished files, as shown below.

## What we changed

### `client/module/radio.lua`

Changed on 2026-12-26, line 56. Original:

```
playMicClicks(enabled)
```

Ours:

```
if plySource ~= playerServerId then playMicClicks(enabled) end --[[bestrp:snd4]]
```

### `fxmanifest.lua`

Changed on 2026-12-23, line 27. Original:

```
server_scripts {
```

Ours:

```
server_scripts { "@ox_lib/init.lua", --[[bestrp:pv1]]
```

Changed on 2026-12-31, line 29. Original:

```
'server/**/*.js'
```

Ours:

```
--[[bestrp:mp6]]
```

Changed on 2026-12-25, line 32. Original:

```

	'ui/*.ogg',
```

Ours:

```
 --[[bestrp:snd3]]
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

Changed on 2026-12-25, line 2. Original:

```
"mic_click_on.ogg"
```

Ours:

```
"https://cfx-nui-bestrp_ui/web/sounds/radio-on.wav"/*bestrp:snd1*/
```

Changed on 2026-12-25, line 2. Original:

```
"mic_click_off.ogg"
```

Ours:

```
"https://cfx-nui-bestrp_ui/web/sounds/radio-off.wav"/*bestrp:snd2*/
```

### Taken out

These files of the original are not on our server: `ui/mic_click_off.ogg`, `ui/mic_click_on.ogg`.
