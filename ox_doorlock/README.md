# ox_doorlock

Doors with locks.

- Made by: Linden, Luke, Dunak and contributors, Overextended, https://github.com/overextended
- Original: https://github.com/overextended/ox_doorlock/tree/v1.22.1
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25
- Finished pages: `web/build/assets/index.0c702034.css`, `web/build/index.html`. Their source code is at the address above, and a copy of it in `../sources/ox_doorlock-1.22.1.tar.gz`; we changed the finished files, as shown below.

## What we changed

### `web/build/assets/index.0c702034.css`

Changed on 2026-12-25, line 2. Original:

```
@import"https://fonts.googleapis.com/css2?family=Nunito:wght@200;300;400;500;600;700&display=swap";
```

Ours:

```
/*bestrp:own*/
```

Changed on 2026-12-25, line 2. Original:

```
@import"https://use.typekit.net/qgr5ebd.css";
```

Ours:

```
/*bestrp:own*/
```

### `web/build/index.html`

Changed on 2026-12-23, line 11. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/doorlock.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```
