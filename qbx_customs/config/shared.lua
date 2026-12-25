-- Changed by BestRP, last on 2026-10-26; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_customs/tree/31d6c96e5a1ea5a885fbd110267f7d5e164fb32f - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_customs@31d6c96e config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: only the Burton zone is kept (upstream label 'Vinewood'; mechanic-only, freeRepair for mechanics, new label; owner 2026-10-21: every other LS Customs is closed and removed); prices verbatim. PK-M: freeMods for mechanics; freeRepair kept (rev 2, DM-11: mechanics never pay the game, the customer pays the invoice).
return {
    -- If you experience issues with your zones not working, please ensure the Z value of your vec3 points match. Using different heights may cause problems.
    ---@type ZoneOptions[]
    zones = {
        --  Benny's Example Zone
        --     {
        --         freeRepair = { 'police' }, -- Provides free repairs to specified job
        --         freeMods = { 'police' }, -- provides free modifications to specified job
        --         job = { 'police' }, -- Restricts customs access to a specific job (useful for restricting to mechanics, police, ambulance, etc)
        --         hideBlip = false, -- When true, the blip for this location is hidden
        --         blip = {
        --             sprite = 72, -- https://docs.fivem.net/docs/game-references/blips/#blips
        --             color = 3,   -- https://docs.fivem.net/docs/game-references/blips/#blip-colors
        --             scale = 0.8,
        --             label = "EXAMPLE ZONE",
        --         },
        --         points = {
        --             vec3(-344.36, -121.92, 38.60),
        --             vec3(-319.43, -130.65, 38.60),
        --             vec3(-324.77, -147.93, 38.60),
        --             vec3(-348.59, -139.1, 38.60),
        --         }
        --     },
        -- Default GTA 5 Customs and Benny's Locations
        {
            freeRepair = { 'mechanic' },
            freeMods = { 'mechanic' },
            job = { 'mechanic' },
            hideBlip = false,
            blip = {
                sprite = 72,
                color = 3,
                scale = 0.8,
                label = 'Los Santos Customs - Burton (mechanic workshop)',
            },
            points = {
                vec3(-344.36, -121.92, 38.60),
                vec3(-319.43, -130.65, 38.60),
                vec3(-324.77, -147.93, 38.60),
                vec3(-348.59, -139.1, 38.60),
            }
        },
    },

    prices = {
        ['cosmetic'] = 500,
        ['colors'] = 1000,
        [11] = { 0, 10000, 20000, 30000, 40000 },     -- Engine
        [12] = { 0, 2500, 5000, 7500 },               -- Brakes
        [13] = { 0, 5000, 10000, 15000, 20000 },      -- Transmission
        [15] = { 0, 3000, 6000, 9000, 12000, 15000 }, -- Suspension
        [18] = 10000                                  -- Turbo
    }
}
