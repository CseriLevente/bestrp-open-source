-- Changed by BestRP, last on 2026-12-26; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_ambulancejob/tree/0c2ca3c291300f2d171049742dcf515df6b01415 - what was changed: README.md of this folder.
local config = require 'config.client'
local painkillerAmount = 0

lib.callback.register('hospital:client:UseIfaks', function()
    if lib.progressCircle({
        duration = 3000,
        position = 'bottom',
        label = locale('progress.ifaks'),
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = false,
            car = false,
            combat = true,
            mouse = false,
        },
        anim = {
            dict = 'mp_suicide',
            clip = 'pill',
        },
    })
    then
        TriggerServerEvent('hud:server:RelieveStress', math.random(12, 24))
        SetEntityHealth(cache.ped, GetEntityHealth(cache.ped) + 10)
        OnPainKillers = true
        exports.qbx_medical:DisableDamageEffects()
        if painkillerAmount < 3 then
            painkillerAmount += 1
        end
        if math.random(1, 100) < 50 then
            exports.qbx_medical:RemoveBleed(1)
        end
        return true
    else
        exports.qbx_core:Notify(locale('error.canceled'), 'error')
        return false
    end
end)

lib.callback.register('hospital:client:UseBandage', function() --[[bestrp:od49]] if IsPedSwimming(cache.ped) then exports.qbx_core:Notify('Get out of the water first.', 'error') return false end if lib.progressCircle({ allowRagdoll = true,
        duration = 4000,
        position = 'bottom',
        label = locale('progress.bandage'),
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = false,
            car = false,
            combat = true,
            mouse = false,
        },
        anim = {
            dict = 'mp_suicide',
            clip = 'pill',
        },
    })
    then
        SetEntityHealth(cache.ped, GetEntityHealth(cache.ped) + 10)
        local bled = LocalPlayer.state['qbx_medical:bleedLevel'] or 0 exports.qbx_medical:RemoveBleed(1) if bled > 0 and (LocalPlayer.state['qbx_medical:bleedLevel'] or 0) == 0 then lib.notify({ id = 'bleeding', type = 'success', description = 'The bleeding has stopped.' }) end if exports.qbx_medical:EaseInjuries() then exports.qbx_core:Notify('Nothing hurts any more.', 'success') end --[[bestrp:od46]]
        return true
    else
        exports.qbx_core:Notify(locale('error.canceled'), 'error')
        return false
    end
end)

lib.callback.register('hospital:client:UsePainkillers', function()
    if lib.progressCircle({
        duration = 3000,
        position = 'bottom',
        label = locale('progress.painkillers'),
        useWhileDead = false,
        canCancel = true,
        disable = {
            move = false,
            car = false,
            combat = true,
            mouse = false,
        },
        anim = {
            dict = 'mp_suicide',
            clip = 'pill',
        },
    })
    then
        OnPainKillers = true
        exports.qbx_medical:DisableDamageEffects()
        if painkillerAmount < 3 then
            painkillerAmount += 1
        end
        return true
    else
        exports.qbx_core:Notify(locale('error.canceled'), 'error')
        return false
    end
end)

local function consumePainKiller()
    painkillerAmount -= 1
    Wait(config.painkillerInterval * 1000)
    if painkillerAmount > 0 then return end
    painkillerAmount = 0
    OnPainKillers = false
    exports.qbx_medical:EnableDamageEffects()
end

CreateThread(function()
    while true do
        Wait(1)
        if OnPainKillers then
            consumePainKiller()
        else
            Wait(3000)
        end
    end
end)