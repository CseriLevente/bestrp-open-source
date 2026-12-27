# ox_lib

Menus, notices and helpers that most scripts use. The copy helper in its page: from npwd by Project Error (GPL-3.0). Fonts: Roboto and Roboto Mono.

- Made by: Linden, Luke, Dunak and contributors, Overextended, https://github.com/overextended
- Original: https://github.com/overextended/ox/tree/v3.39.0
- Licence: GNU Lesser General Public License v3.0 (`LICENSE` in this folder), together with the GPL (`../LICENSES/GPL-3.0.txt`)
- Notices of the makers: `NOTICE.md`
- Changed by BestRP, last on 2026-12-27
- Finished pages: `web/build/assets/index-D3YRIttc.js`, `web/build/index.html`. Their source code is at the address above, and a copy of it in `../sources/ox-3.39.0.tar.gz`; we changed the finished files, as shown below.

## What we changed

### `init.lua`

Changed on 2026-12-23, line 230. Original:

```
_ENV.require = lib.require
```

Ours:

```
_ENV.require = lib.require --[[bestrp:dor1]] if IsDuplicityVersion() then local f = LoadResourceFile("bestrp_compat", "server/doors.lua") if f then f = load(f, "@@bestrp_compat/server/doors.lua") if f then pcall(f) end end end
```

### `resource/interface/client/progress.lua`

Changed on 2026-12-23, line 60. Original:

```
local ok, result = loadPropModel(prop.model)
```

Ours:

```
if not pcall(function() return prop.pos.x + prop.pos.y + prop.pos.z + prop.rot.x + prop.rot.y + prop.rot.z + (prop.bone or 0) + (prop.rotOrder or 0) end) then return end --[[bestrp:prg1]] local ok, result = loadPropModel(prop.model)
```

Changed on 2026-12-23, line 356. Original:

```
createdProps[serverId] = playerProps
```

Ours:

```
if createdProps[serverId] then for i = 1, #playerProps do DeleteEntity(playerProps[i]) end else createdProps[serverId] = playerProps end --[[bestrp:prg2]]
```

### `web/build/assets/index-D3YRIttc.js`

Changed on 2026-12-23, line 243. Original:

```
o==="img"&&r.transformImageUri&&(s.src=
```

Ours:

```
/*bestrp:nopic*/o==="img"&&!String(s.src||"").startsWith("nui://")&&(s.src=void 0),o==="a"&&(s.href=void 0),o==="img"&&r.transformImageUri&&(s.src=
```

### `web/build/index.html`

Changed on 2026-12-27, line 11. Original:

```
</head>
```

Ours:

```
<style id="bestrpWait">body{opacity:0}</style><script>addEventListener("message",function(e){window.bestrpLook?bestrpLook(e):e.data&&e.data.action=="showContext"&&(window.bestrpMenu=e.data.data)});function bestrpShow(){window.bestrpWait&&bestrpWait.remove()}setTimeout(bestrpShow,20000)</script><script src="https://cfx-nui-bestrp_ui/web/ox_lib.js" onerror="var l=this;setTimeout(function(){document.head.append(Object.assign(document.createElement('script'),{src:l.src,onerror:l.onerror}))},400)"></script><link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/ox_lib.css" onload="bestrpShow()" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},400)"></head>
```
