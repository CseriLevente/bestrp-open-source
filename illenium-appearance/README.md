# illenium-appearance

Clothes, hair and faces.

- Made by: snakewiz (Copyright (c) 2021 snakewiz) and iLLeniumStudios, https://github.com/iLLeniumStudios
- Original: https://github.com/iLLeniumStudios/illenium-appearance/tree/v5.7.0
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-23
- Finished page: `web/dist/index.html`. We changed the finished file, as shown below.

## What we changed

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

Changed on 2026-12-23, line 11. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/appearance.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```
