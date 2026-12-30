# qbx_core

The framework. With pieces of ox_target and ox_core (MIT, `../LICENSES/MIT-ox_target.txt` and `../LICENSES/MIT-ox_core.txt`), ox_inventory (GPL-3.0) and ox_lib (LGPL-3.0): Copyright (c) 2021-2023 Linden, Dunak, Luke, Overextended.

- Made by: Jérémie N'gadi (ESX, Copyright (C) 2015-2021), QBCore, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_core/tree/v1.24.0
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-30

## What we changed

### `client/character.lua`

Changed on 2026-12-25, line 259. Original:

```
return str:gsub("(%w)([%w']*)", function(first, rest)
```

Ours:

```
do return str end --[[bestrp:nc1]] return str:gsub("(%w)([%w']*)", function(first, rest)
```

Changed on 2026-12-25, line 329. Original:

```
if GetResourceState('qbx_spawn') == 'missing' then
```

Ours:

```
if not newData then DoScreenFadeIn(500) Notify('That did not work. Check the names and try again.', 'error', 10000) goto noMatch end --[[bestrp:nc2]] if GetResourceState('qbx_spawn') == 'missing' then
```

Changed on 2026-12-25, line 464. Original:

```
title = locale('info.multichar_title'),
```

Ours:

```
title = 'Your character', --[[bestrp:nc3]]
```

Changed on 2026-12-25, line 297. Original:

```
spawnAt(QBX.PlayerData.position)
```

Ours:

```
local at = QBX.PlayerData.position for _, room in ipairs(config.characters.locations) do local p = room.pedCoords if math.abs(at.x - p.x) + math.abs(at.y - p.y) + math.abs(at.z - p.z) < 15.0 then at = defaultSpawn end end spawnAt(at) --[[bestrp:nc7]]
```

Changed on 2026-12-25, line 3. Original:

```
local defaultSpawn = require 'config.shared'.defaultSpawn
```

Ours:

```
local defaultSpawn = require 'config.shared'.defaultSpawn do local n = (cache.serverId or 0) % 12 defaultSpawn = vec4(defaultSpawn.x - 2.1 + n % 3 * 1.4, defaultSpawn.y - 2.1 + n // 3 * 1.4, defaultSpawn.z, defaultSpawn.w) end --[[bestrp:nc8]]
```

Changed on 2026-12-30, line 346. Original:

```
local firstCharacterCitizenId = characters[1] and characters[1].citizenid
```

Ours:

```
if not characters[1] then --[[bestrp:ar1]] local was, done = QBX.PlayerData.citizenid for _ = 1, 80 do if GetResourceState('bestrp_arrival') == 'started' then break end Wait(100) end CreateThread(function() local ok, got = pcall(function() return exports.bestrp_arrival:Newcomer() end) done = ok and got or false end) while done == nil and GetResourceState('bestrp_arrival') == 'started' do Wait(0) end if done then return end if QBX.PlayerData.citizenid ~= was then return spawnDefault() end end local firstCharacterCitizenId = characters[1] and characters[1].citizenid
```

Changed on 2026-12-25, line 442. Original:

```
content = locale('info.confirm_delete'),
```

Ours:

```
content = 'Everything this character owns is gone for good, and the next one starts without any money. Are you sure?', --[[bestrp:fh6]]
```

### `client/events.lua`

Changed on 2026-12-23, line 190. Original:

```
local displayTime = config.meCommand.displayTime + GetGameTimer()
        while displayTime > GetGameTimer() do
```

Ours:

```
local mine = {} --[[bestrp:me1]] bestrpMe = bestrpMe or {} bestrpMe[playerId] = mine value = tostring(value):sub(1, 200) local displayTime = config.meCommand.displayTime + GetGameTimer() while bestrpMe[playerId] == mine and displayTime > GetGameTimer() do
```

Changed on 2026-12-24, line 192. Original:

```
qbx.drawText3d({text = value, coords = GetEntityCoords(playerPed)})
```

Ours:

```
qbx.drawText3d({text = value, coords = GetEntityCoords(playerPed), --[[bestrp:look5]] entity = playerPed, up = 1.25, plain = true})
```

### `config/client.lua`

Changed on 2026-12-25, line 56. Original:

```
enabled = true, -- This will enable or disable the built in discord rich presence.
```

Ours:

```
enabled = false, --[[bestrp:dc1]]
```

### `config/shared.lua`

Changed on 2026-10-23, line 8. Original:

```
        { name = 'phone', amount = 1 },
```

Ours:

```
        --[[bestrp:nr38s]]
```

Changed on 2026-10-24, line 9. Original:

```
        { name = 'id_card', amount = 1, metadata = function(source)
                assert(GetResourceState('qbx_idcard') == 'started', 'qbx_idcard resource not found. Required to give an id_card as a starting item')
                return exports.qbx_idcard:GetMetaLicense(source, {'id_card'})
            end
        },
        { name = 'driver_license', amount = 1, metadata = function(source)
                assert(GetResourceState('qbx_idcard') == 'started', 'qbx_idcard resource not found. Required to give an id_card as a starting item')
                return exports.qbx_idcard:GetMetaLicense(source, {'driver_license'})
            end
        },
```

Ours:

```
        --[[bestrp:nr48s]]
```

Changed on 2026-12-25, line 4. Original:

```
defaultSpawn = vec4(-540.58, -212.02, 37.65, 208.88),
```

Ours:

```
defaultSpawn = vec4(-240.6, -981.2, 29.29, 184.0), --[[bestrp:nc4]]
```

Changed on 2026-12-25, line 3. Original:

```
serverName = 'Server',
```

Ours:

```
serverName = 'BestRP', --[[bestrp:nc5]]
```

### `modules/lib.lua`

Changed on 2026-12-24, line 408. Original:

```
function qbx.drawText2d(params)
```

Ours:

```
local bestrpSeen, bestrpCount = {}, 0 --[[bestrp:look1]] local function bestrpText(kind, id, params, order) local now, was = GetGameTimer(), bestrpSeen[id] if was and now - was.at < (was.text == params.text and 200 or 100) then return was.ok end local ok, took = false, nil if GetResourceState("bestrp_ui") == "started" then ok, took = pcall(function() return exports.bestrp_ui[kind](exports.bestrp_ui, id, { text = params.label or params.text, icon = params.icon, order = params.order or order, until_ = params.until_, coords = params.coords, entity = params.entity, up = params.up, plain = params.plain, ttl = 500 }) end) end if not was then bestrpCount = bestrpCount + 1 if bestrpCount > 200 then bestrpSeen, bestrpCount = {}, 1 end end bestrpSeen[id] = { at = now, text = params.text, ok = ok and took == true } return bestrpSeen[id].ok end qbx.bestrpText = bestrpText function qbx.drawText2d(params) if bestrpText("Line", params.line or ("%.3f %.3f"):format(params.coords.x, params.coords.y), params, 60 + params.coords.y) then return end
```

Changed on 2026-12-24, line 442. Original:

```
function qbx.drawText3d(params)
```

Ours:

```
function qbx.drawText3d(params) --[[bestrp:look2]] if bestrpText("Label", params.entity and "e" .. params.entity or ("%.2f %.2f %.2f"):format(params.coords.x, params.coords.y, params.coords.z), params) then return end
```

### `shared/jobs.lua`

Changed on 2026-12-30, line 4. Original:

```
return {
```

Ours:

```
return {
    --[[bestrp:nr58j]]
    ['mining'] = { label = 'Miner', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
    ['woodcutting'] = { label = 'Lumberjack', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
    ['washing'] = { label = 'Pressure Washer', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
    ['carwash'] = { label = 'Car Washer', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
    ['cleaning'] = { label = 'House Cleaner', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
    ['parcel'] = { label = 'Courier', defaultDuty = true, grades = { [0] = { name = 'Worker', payment = 0 } } },
```

### `shared/main.lua`

Changed on 2026-12-25, line 5. Original:

```
require 'shared.vehicles'
```

Ours:

```
require 'shared.vehicles' --[[bestrp:gb1]] if (IsDuplicityVersion() and tonumber(GetConvar('sv_enforceGameBuild', '')) or not IsDuplicityVersion() and GetGameBuildNumber() or 0) < 3889 then for m in ('banshee3 cargobob5 chavosv6 cheetah3 coquette6 driftchavosv6 driftcheburek driftdominator10 driftfuto2 driftgauntlet4 drifthardy driftjester3 driftl352 duster2 everon3 firebolt flatbed2 freightcar3 hardy jester5 l352 maverick2 minimus polcaracara polcoquette4 polfaction2 policeb2 polterminus rapidgt4 sentinel5 stockade4 suzume tampa4 titan2 uranus woodlander youga5'):gmatch('%S+') do qbShared.Vehicles[m] = nil end else for r in ('astrale,Pfister,Astrale,81900,sportsclassics|cartuccia,Grotti,Cartuccia GT,87900,sports|estride,Ocelot,E-Stride,47500,suvs|fmj2,Vapid,FMJ MK V,89900,super|gt750,Grotti,GT750,82400,sportsclassics|horus,Pegassi,Horus,90400,super|itali2,Grotti,Itali Classic,81200,sportsclassics|keitora,Shitzu,Keitora,21900,vans|laufer,Benefactor,L\195\164ufer,65900,vans|lrcgt,Benefactor,LRC GT,88600,super|luiva,Progen,Luiva,91500,super|merula,Albany,Merula,79800,sedans|sentinel6,\195\156bermacht,Sentinel XS4,78900,sedans|velenogt,Grotti,Veleno GT,92000,super|warden,Gallivanter,Warden,78400,suvs|xtreme,Pfister,X-treme,84500,super|driftcoquette,Invetero,Coquette (Drift),83674,sports|driftdominator8,Vapid,Dominator GTT (Drift),76296,muscle|driftdominator9,Vapid,Dominator GT (Drift),82702,muscle|driftelegy,Annis,Elegy Retro Custom (Drift),78735,sports|driftkeitora,Shitzu,Keitora (Drift),24900,vans|driftrt3000,Dinka,RT3000 (Drift),80216,sports|driftsentinel2,\195\156bermacht,Sentinel XS (Drift),75585,coupes'):gmatch('[^|]+') do local m, b, n, p, c = r:match('^([^,]+),([^,]+),([^,]+),(%d+),(%w+)') qbShared.Vehicles[m] = qbShared.Vehicles[m] or { name = n, brand = b, model = m, price = tonumber(p), category = c, type = 'automobile', hash = joaat(m) } end end for _, v in pairs(qbShared.Vehicles) do if v.model == 'maverick2' then v.type = 'heli' end local b, n = v.brand or '', v.name or '' if b ~= '' and n:sub(1, #b + 1) == b .. ' ' then v.name = n:sub(#b + 2) end end --[[bestrp:oa1]] qbShared.Vehicles.bestrpgt = { name = 'GT', brand = 'BestRP', model = 'bestrpgt', price = 0, category = 'oneofone', type = 'automobile', hash = joaat('bestrpgt'), class = 6 }
```
