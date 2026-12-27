# qbx_police

The police. `html/jquery.js` is jQuery 3.6.0, unchanged (MIT, `../LICENSES/MIT-jquery.txt`); the maker's page fetched it from jquery.com, ours has it beside it. `html/vue.min.js` is Vue 2.5.13, unchanged (MIT, `../LICENSES/MIT-vue.txt`).

- Made by: QBCore, https://github.com/qbcore-fivem, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_police/tree/7fa438fc175443692e87739a9140f0c6b770f98f
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/interactions.lua`

Changed on 2026-12-26, line 139. Original:

```
if not (IsEntityPlayingAnim(playerPed, 'missminuteman_1ig_2', 'handsup_base', 3)
```

Ours:

```
if not (IsEntityPlayingAnim(playerPed, 'missminuteman_1ig_2', 'handsup_base', 3) or IsEntityPlayingAnim(playerPed, 'random@mugging3', 'handsup_standing_base', 3) --[[bestrp:od10]]
```

Changed on 2026-12-26, line 336. Original:

```
if not QBX.PlayerData.metadata.ishandcuffed then
        TriggerServerEvent('police:server:SetHandcuffStatus', true)
```

Ours:

```
if not QBX.PlayerData.metadata.ishandcuffed then if lib.progressActive() then lib.cancelProgress() Wait(100) end --[[bestrp:od48]] TriggerServerEvent('police:server:SetHandcuffStatus', true)
```

### `client/job.lua`

Changed on 2026-12-24, line 339. Original:

```
local vehicle = lib.getClosestVehicle(coords)
```

Ours:

```
local vehicle = lib.getClosestVehicle(coords, 5.0) if not vehicle then return exports.qbx_core:Notify('No vehicle near you.', 'error') end --[[bestrp:im1]]
```

Changed on 2026-10-12, line 66. Original:

```
lib.callback.await('qbx_policejob:server:spawnVehicle', false, vehicle.vehicle, coords, vehicle.plate, vehicle.id)
```

Ours:

```
lib.callback.await('qbx_policejob:server:spawnVehicle', false, vehicle.vehicle, coords, vehicle.plate, true, vehicle.id) --[[bestrp:nr25p]]
```

Changed on 2026-12-26, line 223. Original:

```
local function uiPrompt(promptType, id)
```

Ours:

```
local function DeleteVehicle(veh) --[[bestrp:od7]] if inImpound then return exports.qbx_core:Notify('To seize this car get out, stand beside it and type /impound. After /depot <price> the owner can buy it back at the impound lot of the city.', 'inform', 12000) end local plate = qbx.getVehiclePlate(veh) or '' if plate:find(sharedConfig.policePlatePrefix, 1, true) ~= 1 and plate:find('ZULU', 1, true) ~= 1 then return exports.qbx_core:Notify('Only cars and helicopters of the police go in here. Your own car belongs into a garage.', 'error', 8000) end return _G.DeleteVehicle(veh) end local function uiPrompt(promptType, id)
```

Changed on 2026-12-26, line 145. Original:

```
if not result then
```

Ours:

```
if not result or not next(result) then return exports.qbx_core:Notify(locale('error.no_impound'), 'error') end if not result then --[[bestrp:od8]]
```

### `client/main.lua`

Changed on 2026-11-01, line 142. Original:

```
PulseBlip(blip2)
```

Ours:

```
PulseBlip(blip2) SetTimeout(185000, function() if DoesBlipExist(blip2) then RemoveBlip(blip2) end end) --[[bestrp:ab1]]
```

Changed on 2026-12-26, line 84. Original:

```
RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
```

Ours:

```
RegisterNetEvent('QBCore:Client:SetDuty', function(on) if not on then removeBlips() end end) --[[bestrp:od43]] RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
```

### `config/shared.lua`

Changed on 2026-10-12, line 49. Original:

```
vec3(460.9667, -989.180, 24.92),
```

Ours:

```
--[[bestrp:nr21f]] -- BestRP: no fingerprint scanner (NR-21; was: vec3(460.9667, -989.180, 24.92),)
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 31. Original:

```
'html/vue.min.js',
```

Ours:

```
'html/vue.min.js',
    'html/jquery.js',
```

Changed on 2026-12-25, line 34. Original:

```
'html/fingerprint.png',
```

Ours:

```
--[[bestrp:pic2]]
```

### `html/index.html`

Changed on 2026-12-23, line 7. Original:

```
</head>
```

Ours:

```
<link rel="stylesheet" href="https://cfx-nui-bestrp_ui/web/qbx_police.css" onerror="var l=this;setTimeout(function(){l.replaceWith(l.cloneNode())},3000)"></head>
```

Changed on 2026-12-25, line 6. Original:

```
https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj+3OJU5yExlq6GSYGSHk7tPXikynS7ogEvDej/m4=" crossorigin="anonymous"
```

Ours:

```
jquery.js"
```

Changed on 2026-12-25, line 5. Original:

```
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css" integrity="sha384-MCw98/SFnGE8fJT3GXwEOngsV7Zt27NXFoaoApmYm81iuXoPkFOJwJ8ERdknLPMO" crossorigin="anonymous">
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 47. Original:

```
<script src="https://cdnjs.cloudflare.com/ajax/libs/popper.js/1.14.3/umd/popper.min.js" integrity="sha384-ZMP7rVo3mIykV+2+9J3UJ46jBk0WLaUAdn689aCwoqbBJiSnjAK/l8WvCWPIPm49" crossorigin="anonymous"></script>
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 48. Original:

```
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.1.3/js/bootstrap.min.js" integrity="sha384-ChfqqxuZUCnJSK3+MXmPNIyE6ZbWh2IMqE241rYiqJxyMiZ6OW/JmZQ5stwEULTy" crossorigin="anonymous"></script>
```

Ours:

```
<!--bestrp:own-->
```

Changed on 2026-12-25, line 19. Original:

```
<img src="./fingerprint.png" alt="fingerprint" class="fingerprint-frame">
```

Ours:

```
<!--bestrp:pic1-->
```

Changed on 2026-12-23, line 39. Original:

```
420 KM/U</p>
```

Ours:

```
420 km/h</p><!--bestrp:look-->
```

### `html/main.css`

Changed on 2026-12-25, line 2. Original:

```
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@100&display=swap');
```

Ours:

```
/*bestrp:own*/
```

### `html/script.js`

Changed on 2026-12-23, line 75. Original:

```
" KM/U"
```

Ours:

```
" km/h"/*bestrp:look*/
```

### `locales/en.json`

This kind of file has no room for a note, so it stands here: changed by BestRP, last on 2026-11-01; GPL-3.0, like the original.

Changed on 2026-11-01, line 92. Original:

```
"Time in Months"
```

Ours:

```
"Time in Minutes"
```

Changed on 2026-11-01, line 87. Original:

```
You sent the person to prison for %s months
```

Ours:

```
You sent the person to prison for %s minutes
```

### Taken out

These files of the original are not on our server: `client/evidence.lua`, `html/fingerprint.png`.
