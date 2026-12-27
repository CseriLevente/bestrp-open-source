# mm_radio

The radio.

- Made by: Master Mind, https://github.com/SOH69/mm_radio, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/mm_radio/tree/a78f350d8925a46eedd91550f8d42f96721067dc
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25
- Finished pages: `build/index.html`, `build/index.js`. Their source code is at the address above, and a copy of it in `../sources/mm_radio-a78f350d.zip`; we changed the finished files, as shown below.

## What we changed

### `build/index.html`

The original of this file: https://github.com/Qbox-project/mm_radio/tree/v0.2.1 (`release mm_radio.zip: mm_radio/build/index.html`).

Changed on 2026-12-23, line 12. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/radio.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 8. Original:

```
https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free/css/all.min.css"
```

Ours:

```
https://cfx-nui-bestrp_ui/web/icons.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"
```

### `build/index.js`

The original of this file: https://github.com/Qbox-project/mm_radio/tree/v0.2.1 (`release mm_radio.zip: mm_radio/build/index.js`).

Changed on 2026-12-25, line 5. Original:

```
""+new URL("overlay.webp",import.meta.url).href
```

Ours:

```
""/*bestrp:pic3*/
```

### `client/function.lua`

Changed on 2026-10-23, line 125. Original:

```
self.hasRadio = false
```

Ours:

```
self.hasRadio = true --[[bestrp:nr38c]]
```

Changed on 2026-10-24, line 94. Original:

```
if not self.userData[self.identifier].enableClicks then
```

Ours:

```
if self.userData[self.identifier].enableClicks == nil then self.userData[self.identifier].enableClicks = true end --[[bestrp:nr46]] exports["pma-voice"]:setVoiceProperty("micClicks", self.userData[self.identifier].enableClicks) if not self.userData[self.identifier].enableClicks then
```

### Taken out

These files of the original are not on our server: `build/overlay.webp`.
