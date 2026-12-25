# ox_inventory

The bag, shops and lockers. Item pictures: yaroph. The copy helper in its page: from npwd by Project Error (GPL-3.0).

- Made by: Linden, Luke, Dunak and contributors, Overextended, https://github.com/overextended
- Original: https://github.com/overextended/ox_inventory/tree/v2.47.9
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Notices of the makers: `web/build/LICENSE`, `NOTICE.md`
- Changed by BestRP, last on 2026-12-25
- Finished pages: `web/build/assets/index.js`, `web/build/index.html`. Their source code is at the address above, and a copy of it in `../sources/ox_inventory-2.47.9.tar.gz`; we changed the finished files, as shown below.
- `data/crafting.lua` reads two lists from `bestrp_work`, a script of our own. These lists belong to that script and are no part of ox_inventory.

## What we changed

### `client.lua`

Changed on 2026-12-24, line 1306. Original:

```
hasTextUi = point
```

Ours:

```
hasTextUi = point point.onExit = function() if hasTextUi == point then hasTextUi = nil lib.hideTextUI() end end --[[bestrp:nh2]]
```

Changed on 2026-12-24, line 1299. Original:

```
DrawMarker(2, point.coords.x, point.coords.y, point.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 30, 150, 30, 222, false, false, 0, true, false, false, false)
```

Ours:

```
local ok, drawn = pcall(function() return exports.bestrp_compat:Sign(point.inv, point.coords) end) --[[bestrp:sg2]]
        if not (ok and drawn) then
            DrawMarker(2, point.coords.x, point.coords.y, point.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.3, 0.2, 0.15, 30, 150, 30, 222, false, false, 0, true, false, false, false)
        end
```

### `data/crafting.lua`

Changed on 2026-11-01. Lines with `-` are the original's, lines with `+` ours.

```diff
--- original
+++ ours
@@ -1,36 +1,38 @@
-return {
-	{
-        name = 'debug_crafting',
-		items = {
-			{
-				name = 'lockpick',
-				ingredients = {
-					scrapmetal = 5,
-					WEAPON_HAMMER = 0.05
-				},
-				duration = 5000,
-				count = 2,
-			},
-		},
-		points = {
-			vec3(-1147.083008, -2002.662109, 13.180260),
-			vec3(-345.374969, -130.687088, 39.009613)
-		},
-		zones = {
-			{
-				coords = vec3(-1146.2, -2002.05, 13.2),
-				size = vec3(3.8, 1.05, 0.15),
-				distance = 1.5,
-				rotation = 315.0,
-			},
-			{
-				coords = vec3(-346.1, -130.45, 39.0),
-				size = vec3(3.8, 1.05, 0.15),
-				distance = 1.5,
-				rotation = 70.0,
-			},
-		},
-		blip = { id = 566, colour = 31, scale = 0.8 },
-	},
-}
+-- BestRP override of overextended/ox_inventory@v2.47.9 data/crafting.lua (upstream GPL-3.0; this file stays GPL-3.0).
+-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
+-- Changes vs upstream: the upstream debug_crafting example bench (it needs a non-Qbox item and prints a start-up warning) is removed. bestrp:work-bench = this file merges the bench files of bestrp_work (NR-50..53, L2) instead: one pcall per file, a missing resource or a broken file gives a yellow line and {} for that file, never a start-up error. A future bench (the mechanic's) is one more entry in FILES. It runs on the server AND the client (the client reads the files through bestrp_work's files{}). A bench with hidden = true loses its points and blip on the CLIENT copy only (ox_inventory draws a marker for every client point; the server keeps the points for its distance check); bestrp_work/client/points.lua draws the E prompt for it.
+local FILES = { 'shared/bench_guns.lua', 'shared/bench_labs.lua' }
+local out = {}
+local onClient = type(IsDuplicityVersion) == 'function' and not IsDuplicityVersion()   -- never a start-up error: unknown = server
 
+local function yellow(text)
+    print(('^3[bestrp_work] crafting.lua: %s^0'):format(text))
+end
+
+for _, file in ipairs(FILES) do
+    local ok, res = pcall(function()
+        if GetResourceState('bestrp_work') == 'missing' then error('bestrp_work is not in this deploy', 0) end
+        local src = LoadResourceFile('bestrp_work', file)
+        if not src then error('cannot read bestrp_work/' .. file, 0) end
+        local fn, err = load(src, '@bestrp_work/' .. file)
+        if not fn then error(err, 0) end
+        local tbl = fn()
+        if type(tbl) ~= 'table' then error('bestrp_work/' .. file .. ' returned ' .. type(tbl), 0) end
+        return tbl
+    end)
+    if ok then
+        for id, bench in pairs(res) do
+            if out[id] ~= nil then yellow('bench ' .. tostring(id) .. ' is defined twice, the later one wins') end
+            if onClient and type(bench) == 'table' and bench.hidden == true then
+                bench.points = nil
+                bench.blip = nil
+            end
+            out[id] = bench
+        end
+    else
+        yellow(tostring(res))
+    end
+end
+
+return out
+
```

### `data/items.lua`

It comes from https://github.com/Qbox-project/txAdminRecipe/tree/a4be9fc715a2c749819f5a89b2c56c98289472a2 (`items.lua`), a place without a licence. So the whole file is not here, only what we changed in it.

Changed on 2026-12-25, line 2. Original:

```
    ['testburger'] = {
```

Ours:

```
    ['markedbills'] = {
        label = 'Marked Bills',
        weight = 1000,
        stack = true,
        description = 'Marked money from a robbery. Sell it at the pawnshop (BestRP)',
        client = { image = 'money.png' },
    },
    ['diamond'] = {
        label = 'Cut Diamond',
        weight = 100,
        description = 'Cut diamond melted out of jewellery (BestRP)',
    },

    ['testburger'] = {
```

Changed on 2026-10-24, line 587. Original:

```
    ['weed_white-widow'] = {
        label = 'OGKush 2g',
```

Ours:

```
    ['weed_white-widow'] = { label = 'White Widow 2g', --[[bestrp:it1]]
```

Changed on 2026-10-01, line 15. Original:

```
    ['testburger'] = {
```

Ours:

```
    ['mdt_tablet'] = {
        label = 'Police Tablet',
        weight = 500,
        stack = false,
        close = true,
        consume = 0,
        description = 'Mobile Data Terminal (BestRP MDT)',
        client = {
            image = 'phone.png',
            export = 'bestrp_mdt.useTablet',
        },
    },

    ['testburger'] = {
```

Changed on 2026-11-15, line 28. Original:

```
    ['testburger'] = {
```

Ours:

```
    --[[bestrp:nr50i]]
    ['work_pickaxe'] = {
        label = 'Pickaxe',
        weight = 2500,
        stack = false,
        description = 'Mining tool (BestRP)',
    },
    ['work_axe'] = {
        label = 'Woodcutting Axe',
        weight = 2200,
        stack = false,
        description = 'Tree cutting tool (BestRP)',
    },
    ['work_washer'] = {
        label = 'Pressure Washer',
        weight = 3500,
        stack = false,
        description = 'Pressure washing tool (BestRP)',
    },
    ['ore_stone'] = {
        label = 'Raw Ore',
        weight = 700,
        description = 'Mined ore. Sell it or smelt 4 into an ingot (BestRP)',
    },
    ['ore_ingot'] = {
        label = 'Metal Ingot',
        weight = 1200,
        description = 'Smelted metal (BestRP)',
    },
    ['wood_log'] = {
        label = 'Log',
        weight = 1800,
        description = 'A cut log. Sell it or saw 2 into a plank (BestRP)',
    },
    ['wood_plank'] = {
        label = 'Plank',
        weight = 900,
        description = 'A sawn plank (BestRP)',
    },
    ['parcel'] = {
        label = 'Parcel',
        weight = 1500,
        stack = false,
        degrade = 45,
        decay = true,
        description = 'A parcel for delivery. The label names the address (BestRP)',
    },
    ['ore_copper'] = {
        label = 'Copper Ore',
        weight = 700,
        description = 'Mined copper ore (BestRP)',
    },
    ['ore_silver'] = {
        label = 'Silver Ore',
        weight = 700,
        description = 'Mined silver ore (BestRP)',
    },
    ['ore_gold'] = {
        label = 'Gold Ore',
        weight = 700,
        description = 'Mined gold ore (BestRP)',
    },

    ['testburger'] = {
```

Changed on 2026-11-01, line 91. Original:

```
    ['testburger'] = {
```

Ours:

```
    --[[bestrp:nr51i]]

    ['gp_spring'] = {
        label = 'Spring Set',
        weight = 40,
        description = 'Spring set for a weapon (BestRP gun parts)',
    },
    ['gp_grip'] = {
        label = 'Weapon Grip',
        weight = 120,
        description = 'Grip for a pistol or SMG (BestRP gun parts)',
    },
    ['gp_trigger'] = {
        label = 'Trigger Group',
        weight = 80,
        description = 'Trigger group for a weapon (BestRP gun parts)',
    },
    ['gp_barrel'] = {
        label = 'Short Barrel',
        weight = 350,
        description = 'Short barrel for a pistol or SMG (BestRP gun parts)',
    },
    ['gp_stock'] = {
        label = 'Weapon Stock',
        weight = 500,
        description = 'Stock for a rifle (BestRP gun parts)',
    },
    ['gp_longbarrel'] = {
        label = 'Long Barrel',
        weight = 700,
        description = 'Long barrel for a rifle (BestRP gun parts)',
    },
    ['gp_frame'] = {
        label = 'Pistol Frame',
        weight = 400,
        description = 'Frame for a pistol (BestRP gun parts)',
    },
    ['gp_receiver'] = {
        label = 'Receiver',
        weight = 600,
        description = 'Receiver for an SMG or rifle (BestRP gun parts)',
    },
    ['gp_bolt'] = {
        label = 'Rifle Bolt Assembly',
        weight = 300,
        description = 'Bolt assembly for a rifle (BestRP gun parts, very rare)',
    },

    ['testburger'] = {
```

Changed on 2026-12-25, line 741. Original:

```
    ['drill'] = {
        label = 'Drill',
```

Ours:

```
    ['drill'] = { label = 'Drill', description = 'Opens cash machines and deposit boxes. The police hear of it at once.', stack = false, --[[bestrp:rob2]]
```

Changed on 2026-12-25, line 473. Original:

```
    ['electronickit'] = {
        label = 'Electronic Kit',
```

Ours:

```
    ['electronickit'] = { label = 'Electronic Kit', description = 'Opens the lock of a bank vault, once. The police hear of it at once.', --[[bestrp:rob3]]
```

Changed on 2026-10-23, line 364. Original:

```
exports.npwd:setPhoneDisabled(true)
```

Ours:

```
exports.npwd:setPhoneDisabled(false --[[bestrp:nr38a]])
```

Changed on 2026-11-01, line 139. Original:

```
    ['testburger'] = {
```

Ours:

```
    --[[bestrp:nr52i]]

    ['coca_leaf'] = {
        label = 'Coca Leaf',
        weight = 150,
        description = 'Picked coca leaves. 15 leaves and some cash make 2 bags of coke at a lab (BestRP)',
    },
    ['opium_pod'] = {
        label = 'Opium Pod',
        weight = 200,
        description = 'Harvested opium pods. 20 pods and some cash make 2 bags of heroin at a lab (BestRP)',
    },
    ['heroin_bag'] = {
        label = 'Heroin Bag',
        weight = 60,
        description = 'A bag of heroin (BestRP)',
    },

    ['testburger'] = {
```

Changed on 2026-11-01, line 157. Original:

```
    ['testburger'] = {
```

Ours:

```
    --[[bestrp:nr53i]]
    ['meth_pseudo'] = {
        label = 'Pseudoephedrine Pills',
        weight = 100,
        stack = true,
        close = true,
        description = 'Cold medicine in bulk. Bought from the chemical supplier (BestRP)',
    },
    ['meth_kit'] = {
        label = 'Chemical Kit',
        weight = 1500,
        stack = false,
        close = true,
        description = 'Glassware and reagents for a cook in a van, eight cooks per kit (BestRP)',
    },
    ['meth_bag'] = {
        label = 'Meth Bag',
        weight = 60,
        stack = true,
        close = true,
        description = 'A bag of crystal. Sold at the drop-off (BestRP)',
    },

    ['testburger'] = {
```

Changed on 2026-12-24, line 180. Original:

```
    ['testburger'] = {
```

Ours:

```
    --[[bestrp:fishi]]
    ['work_rod'] = {
        label = 'Fishing Rod',
        weight = 1500,
        stack = false,
        description = 'For fishing at the pier. Good for 150 casts (BestRP)',
    },
    ['fish_bait'] = {
        label = 'Bait',
        weight = 10,
        description = 'One for each cast (BestRP)',
    },
    ['fish_mackerel'] = {
        label = 'Mackerel',
        weight = 400,
        description = 'A small fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_bass'] = {
        label = 'Sea Bass',
        weight = 800,
        description = 'A fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_snapper'] = {
        label = 'Red Snapper',
        weight = 1200,
        description = 'A fine fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_tuna'] = {
        label = 'Tuna',
        weight = 3000,
        description = 'A big catch from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_trout'] = {
        label = 'Trout',
        weight = 500,
        description = 'A small fish from the lake. The fish stand buys it (BestRP)',
    },
    ['fish_catfish'] = {
        label = 'Catfish',
        weight = 1200,
        description = 'A fine fish from the lake. The fish stand buys it (BestRP)',
    },
    ['fish_sturgeon'] = {
        label = 'Sturgeon',
        weight = 3000,
        description = 'A big catch from the lake. The fish stand buys it (BestRP)',
    },

    ['testburger'] = {
```

### `data/shops.lua`

Changed on 2026-11-02, line 119. Original:

```
{ name = 'WEAPON_CARBINERIFLE', price = 1000,
```

Ours:

```
{ name = 'ammo-shotgun', price = 10, grade = 4 }, { name = 'WEAPON_PUMPSHOTGUN', price = 2000, metadata = { registered = true, serial = 'POL' }, license = 'weapon', grade = 4 }, { name = 'WEAPON_CARBINERIFLE', price = 1000,
```

Changed on 2026-11-11, line 84. Original:

```
{ name = 'WEAPON_PISTOL', price = 1000, metadata = { registered = true }, license = 'weapon' }
```

Ours:

```
--[[bestrp:nr78]]
```

Changed on 2026-12-24, line 149. Original:

```
{ name = 'WEAPON_CERAMICPISTOL', price = 50000, metadata = { registered = false }, currency = 'black_money' },
```

Ours:

```
--[[bestrp:cer1]]
```

Changed on 2026-12-25, line 67. Original:

```
{ name = 'lockpick', price = 10 }
```

Ours:

```
{ name = 'lockpick', price = 10 }, { name = 'drill', price = 500 } --[[bestrp:rob1]]
```

Changed on 2026-12-25, lines 10, 42, 164. Original:

```
name = 'cola'
```

Ours:

```
name = 'sprunk' --[[bestrp:soda1]]
```

Changed on 2026-12-25, line 136. Original:

```
{ name = 'medikit', price = 26 }
```

Ours:

```
{ name = 'firstaid', price = 0 } --[[bestrp:aid1]]
```

### `data/stashes.lua`

Changed on 2026-11-19, line 38. Original:

```
{['ambulance'] = 0}
```

Ours:

```
{['bestrp_no_group'] = 0}--[[bestrp:f3a]]
```

### `modules/utils/client.lua`

Changed on 2026-12-25, line 209. Original:

```
hasTextUi = point
```

Ours:

```
hasTextUi = point point.onExit = function() if hasTextUi == point then hasTextUi = nil lib.hideTextUI() end end CreateThread(function() while hasTextUi == point do if lib.points.getAllPoints()[point.id] ~= point then point.onExit() end Wait(250) end end) --[[bestrp:nh1]]
```

Changed on 2026-12-24, line 207. Original:

```
point.currentDistance < 1.2 then
```

Ours:

```
point.currentDistance < 1.2 and not LocalPlayer.state.invOpen then --[[bestrp:nh3]]
```

Changed on 2026-12-24, line 200. Original:

```
DrawMarker(point.marker.type, point.coords.x, point.coords.y, point.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, point.marker.scale[1], point.marker.scale[2], point.marker.scale[3],
        ---@diagnostic disable-next-line: param-type-mismatch
        point.marker.colour[1], point.marker.colour[2], point.marker.colour[3], 222, false, false, 0, true, false, false, false)
```

Ours:

```
local ok, drawn = pcall(function() return exports.bestrp_compat:Sign(point.inv, point.coords) end) --[[bestrp:sg1]]
    if not (ok and drawn) then
        local at, size, colour = point.coords, point.marker.scale, point.marker.colour
        DrawMarker(point.marker.type, at.x, at.y, at.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, size[1], size[2], size[3],
            colour[1], colour[2], colour[3], 222, false, false, 0, true, false, false, false)
    end
```

### `web/build/assets/index.js`

Changed on 2026-12-23, line 74. Original:

```
Cv.sanitize(f_.parse(e,{async:!1}))
```

Ours:

```
Cv.sanitize(f_.parse(e,{async:!1}),{ALLOWED_TAGS:["p","br","b","strong","i","em","u","s","del","ul","ol","li","h1","h2","h3","h4","h5","h6","span","code","pre","hr","blockquote","small","table","thead","tbody","tr","th","td"],ALLOWED_ATTR:[]})/*bestrp:nopic2*/
```

### `web/build/index.html`

Changed on 2026-12-23, line 13. Original:

```
</head>
```

Ours:

```
<script>addEventListener("message",function(e){window.bestrpLook&&bestrpLook(e)})</script><script src="https://cfx-nui-bestrp_ui/web/ox_inventory.js" onerror="var l=this;setTimeout(function(){document.head.append(Object.assign(document.createElement('script'),{src:l.src,onerror:l.onerror}))},3000)"></script><link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/ox_inventory.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 7. Original:

```
<link rel="preconnect" href="https://fonts.googleapis.com" />
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 8. Original:

```
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 9. Original:

```
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet" />
```

Ours:

```
<!--bestrp:own-->
```
