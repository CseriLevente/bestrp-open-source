# ox_target

The eye.

- Made by: Overextended, https://github.com/overextended (Copyright (c) 2022 Overextended)
- Original: https://github.com/overextended/ox_target/tree/v1.18.1
- Licence: MIT License (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `web/index.html`

Changed on 2026-12-23, line 6. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/ox_target.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 4. Original:

```
https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free/css/all.min.css"
```

Ours:

```
https://cfx-nui-bestrp_ui/web/icons.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"
```

### `web/style.css`

Changed on 2026-12-25, line 2. Original:

```
@import url("https://fonts.googleapis.com/css2?family=Nunito:wght@300;400;500;600;700&display=swap");
```

Ours:

```
/*bestrp:own*/
```
