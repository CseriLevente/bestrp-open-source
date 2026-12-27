# scully_emotemenu

Emotes.

- Made by: Scully and Dullpear, https://github.com/Scullyy/scully_emotemenu
- Original: https://github.com/Scullyy/scully_emotemenu/tree/ed70967ad387efb7c30c6be009e5c54677ef2d0b
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/main.lua`

Changed on 2026-12-23, line 866. Original:

```
pedProps[serverId] = CreateProps(ped, value)
```

Ours:

```
local list = {} --[[bestrp:em5]] for i = 1, type(value) == "table" and math.min(#value, 8) or 0 do local p = value[i] local at = type(p) == "table" and p.placement if type(at) == "table" and type(at[1]) == "vector3" and type(at[2]) == "vector3" and type(p.hash) == "number" and type(p.bone) == "number" and (not p.variant or type(p.variant) == "number") and IsModelInCdimage(p.hash) then list[#list + 1] = p end end local props = CreateProps(ped, list) DeleteProps(serverId) pedProps[serverId] = props
```

Changed on 2026-12-23, line 598. Original:

```
props[i] = {
            entity = object,
```

Ours:

```
props[#props + 1] = { --[[bestrp:em6]] entity = object,
```

Changed on 2026-12-26, line 17. Original:

```
ExitEmotes = lib.load('shared.data.emotes.exit_emotes')
```

Ours:

```
ExitEmotes = lib.load("shared.data.emotes.exit_emotes") --[[bestrp:em8]] do local has = {} local function there(e) if e.Command == "sstickupscared" or e.Command == "scbdog2" then return false end for _, dict in ipairs(type(e.Dictionary) == "table" and e.Dictionary or { e.Dictionary }) do if not DoesAnimDictExist(dict) then return false end end for _, thing in ipairs(e.Options and e.Options.Props or {}) do if not IsModelInCdimage(joaat(thing.Name)) then return false end end return true end for round = 1, 2 do for _, menu in ipairs(Emotes) do menu.name = ({ synchronized_emotes = "Emotes for two", synchronized_dance_emotes = "Dances for two" })[menu.type] or menu.name local list = {} for _, e in ipairs(menu.options) do if e.Command == "spback3" then e.Options.Shared.OtherEmote = "spback4" elseif e.Command == "spback4" then e.Options.Shared.OtherEmote = "spback3" end local with = e.Options and e.Options.Shared and e.Options.Shared.OtherEmote if round == 1 and there(e) or round == 2 and (not with or has[with]) then list[#list + 1] = e has[e.Command] = true end end menu.options = list end end end
```

Changed on 2026-12-26, line 292. Original:

```
DetachEntity(cache.ped, true, false)
```

Ours:

```
if PlayerState.inSynchronizedEmote then DetachEntity(cache.ped, true, false) end --[[bestrp:od60]]
```

Changed on 2026-12-26, line 1189. Original:

```
hitTimeout -= 100
```

Ours:

```
hitTimeout = hitTimeout - 100 if hitTimeout <= 0 then hittingPed = false end --[[bestrp:od61]]
```

Changed on 2026-12-26, line 328. Original:

```
Wait(exitEmote.Options.Duration)
```

Ours:

```
local bestrpNow = PlayerState.emoteCooldown Wait(exitEmote.Options.Duration) if PlayerState.emoteCooldown ~= bestrpNow then return end --[[bestrp:od63]]
```

### `client/modules/stance.lua`

Changed on 2026-12-23, line 96. Original:

```
AddStateBagChangeHandler('stance', nil, function(_, _, value)
```

Ours:

```
AddStateBagChangeHandler("stance", ("player:%s"):format(cache.serverId), function(_, _, value) --[[bestrp:em7]]
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 63. Original:

```
data_file 'DLC_ITYP_REQUEST' 'bzzz_foodpack.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_prop_torch_fire001.ytyp'
data_file 'DLC_ITYP_REQUEST' 'natty_props_lollipops.ytyp'
data_file 'DLC_ITYP_REQUEST' 'scully_props.ytyp'
data_file 'DLC_ITYP_REQUEST' 'badges.ytyp'
data_file 'DLC_ITYP_REQUEST' 'lilflags_ytyp.ytyp'
data_file 'DLC_ITYP_REQUEST' 'prideprops_ytyp.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_food_icecream_pack.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_effect_cigarpack.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_murderpack.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_animal_fish002.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_food_dessert_a.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_prop_give_gift.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_package_pizzahut.ytyp'
data_file 'DLC_ITYP_REQUEST' 'ultra_ringcase.ytyp'
data_file 'DLC_ITYP_REQUEST' 'bzzz_food_xmas22.ytyp'
data_file 'DLC_ITYP_REQUEST' 'pprp_icefishing.ytyp'
```

Ours:

```
--[[bestrp:em9]]
```

### `shared/data/config.lua`

Changed on 2026-12-26, line 18. Original:

```
enableSynchronizedEmotes = GetConvar('scully_emotemenu:enableSynchronizedEmotes', 'false') == 'true',
```

Ours:

```
enableSynchronizedEmotes = GetConvar('scully_emotemenu:enableSynchronizedEmotes', 'true') == 'true', --[[bestrp:od59]]
```

### Taken out

These files of the original are not on our server: 289 files, all under `stream/`.
