# qbx_medical

Health, injuries and bleeding. Injuries: from mythic_hospital by Alzar (GPL-3.0).

- Made by: QBCore, https://github.com/qbcore-fivem, and Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_medical/tree/d042aa77f467033b3defc1200c5d232b92b04e2a
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-26

## What we changed

### `client/main.lua`

Changed on 2026-12-26, line 198. Original:

```
if type == 'full' then
```

Ours:

```
if type == 'full' then if DeathState == sharedConfig.deathState.ALIVE then SetEntityMaxHealth(cache.ped, 200) SetEntityHealth(cache.ped, 200) end --[[bestrp:od19]]
```

Changed on 2026-12-26, line 177. Original:

```
exports.qbx_core:Notify(locale('info.bleed_alert', sharedConfig.bleedingStates[BleedLevel]), 'inform')
```

Ours:

```
lib.notify({ id = 'bleeding', type = 'inform', duration = 8000, description = locale('info.bleed_alert', sharedConfig.bleedingStates[BleedLevel]) .. ' It does not stop by itself. A medic (text 912) or a bandage from a 24/7 store helps.' }) --[[bestrp:od20]]
```

Changed on 2026-12-26, line 125. Original:

```
if not isInjuryCausingLimp() then return end
```

Ours:

```
if not isInjuryCausingLimp() then if BestrpLimps then BestrpLimps = nil SetPlayerSprint(cache.playerId, true) local walk = LocalPlayer.state.walkstyle if walk then pcall(lib.requestAnimSet, walk, 1000) SetPedMovementClipset(cache.ped, walk, 1.0) else ResetPedMovementClipset(cache.ped, 1.0) end end return end BestrpLimps = true --[[bestrp:od52]]
```

Changed on 2026-12-26, line 132. Original:

```
exports('MakePedLimp', MakePedLimp)
```

Ours:

```
exports('MakePedLimp', MakePedLimp) exports('EaseInjuries', function() local hurt, left = NumInjuries > 0, 0 for part, injury in pairs(Injuries) do if injury.severity > 1 then injury.severity = injury.severity - 1 SetInjury(part, injury) left = left + 1 else SetInjury(part, nil) Injuries[part] = nil end end NumInjuries = left MakePedLimp() doLimbAlert() return hurt and left == 0 end) --[[bestrp:od53]]
```

### `client/wounding.lua`

Changed on 2026-12-26, line 62. Original:

```
ApplyDamageToPed(cache.ped, bleedDamage, false)
```

Ours:

```
local left = GetEntityHealth(cache.ped) - bleedDamage SetEntityHealth(cache.ped, left > 100 and left or 0) --[[bestrp:od50]]
```

### `config/client.lua`

Changed on 2026-12-26, line 26. Original:

```
bleedMovementTick = 10, -- How many seconds is taken away from the bleed tick rate if the player is walking, jogging, or sprinting
    bleedMovementAdvance = 3, -- How much time moving while bleeding adds
    armorDamage = 5, -- Minumum damage done to armor before checking for injuries
    messageTimer = 12, -- How long it will take to display limb/bleed message
    alertShowInfo = 2, -- How many injuries a player must have before being alerted about them
    headInjuryTimer = 30, -- How much time, in seconds, do head injury effects chance occur
    armInjuryTimer = 30, -- How much time, in seconds, do arm injury effects chance occur
    legInjuryTimer = 15, --
```

Ours:

```
bleedMovementTick = 3, bleedMovementAdvance = 0, armorDamage = 5, messageTimer = 30, alertShowInfo = 2, headInjuryTimer = 300, armInjuryTimer = 30, legInjuryTimer = 150, --[[bestrp:od51]] --
```
