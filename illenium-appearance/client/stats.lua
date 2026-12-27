-- Changed by BestRP, last on 2026-12-26; MIT, like the original. Original: https://github.com/iLLeniumStudios/illenium-appearance/tree/v5.7.0 - what was changed: README.md of this folder.
local stats = nil

local function ResetRechargeMultipliers()
    SetPlayerHealthRechargeMultiplier(cache.playerId, 0.0)
    SetPlayerHealthRechargeLimit(cache.playerId, 0.0)
end

function BackupPlayerStats()
    stats = {
        health = GetEntityHealth(cache.ped),
        armour = GetPedArmour(cache.ped)
    }
end

function RestorePlayerStats()
    if stats then
        SetEntityMaxHealth(cache.ped, 200)
        local h, a = GetEntityHealth(cache.ped), GetPedArmour(cache.ped) Wait(1000) local now = GetEntityHealth(cache.ped) stats.health = now > 100 and stats.health - math.max(0, h - now) or now stats.armour = math.max(0, stats.armour - math.max(0, a - GetPedArmour(cache.ped))) --[[bestrp:od55]] -- Safety Delay
        SetEntityHealth(cache.ped, stats.health)
        SetPedArmour(cache.ped, stats.armour)
        ResetRechargeMultipliers()
        stats = nil
        return
    end

    -- If no stats are backed up, restore from the framework
    Framework.RestorePlayerArmour()
end
