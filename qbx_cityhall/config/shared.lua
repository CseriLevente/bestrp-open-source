-- Changed by BestRP, last on 2026-12-30; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_cityhall/tree/9c1cd7aefdc65c844b3b97199398f0e73bdbc644 - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_cityhall@9c1cd7ae config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: employment.jobs without reporter = 'News Reporter' (no qbx_newsjob installed), without tow / bus (jobs removed before R1, D53) and without garbage (qbx_garbagejob removed 2026-10-07, D55); licenses without the 'id' and 'driver' rows (NR-48, 2026-10-24: the ID card and the driver licence are a phone app of bestrp_core, not items; only 'weapon' stays) and with the four BestRP work jobs in employment.jobs (NR-58, 2026-11-03). Everything else verbatim.
return {
    cityhalls = {
        {
            coords = vec3(-265.0, -963.6, 31.2),
            showBlip = true,
            blip = {
                label = 'City Services',
                shortRange = true,
                sprite = 487,
                display = 4,
                scale = 0.65,
                colour = 0,
            },
            licenses = {
                ['weapon'] = {
                    item = 'weaponlicense',
                    label = 'Weapon License',
                    cost = 50,
                },
            },
        },
    },

    employment = {
        enabled = true, -- Set to false to disable the employment menu
        jobs = {
            unemployed = 'Unemployed',
            trucker = 'Trucker',
            taxi = 'Taxi',
            mining = 'Miner',
            woodcutting = 'Lumberjack',
            washing = 'Pressure Washer',
            carwash = 'Car Washer',
            cleaning = 'House Cleaner',
            parcel = 'Courier',
        },
    },
}
