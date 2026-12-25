-- Changed by BestRP, last on 2026-10-04; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_mechanicjob/tree/df4f23fcd0716a4e5e35c7ee6b39f48e93f232f9 - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_mechanicjob@df4f23fc config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: plates = {} - the upstream lift/plate flow is disabled: with a car on a plate, E opened the qbx_customs
-- menu and the mechanic 'Vehicle Options' together, 'Disconnect Vehicle' left the car in the air and plate 2 by the paint
-- booth put the car under the world (round B NR-7/NR-8, D53). The client prints 'No vehicle plates configured' once, by
-- design. Repairs run through bestrp_mechanic's bay terminals (PK-M). Everything else verbatim.
return {
    maxStatusValues = {
        engine = 1000.0,
        body = 1000.0,
        radiator = 100,
        axle = 100,
        brakes = 100,
        clutch = 100,
        fuel = 100,
    },
    repairCost = {
        body = 'plastic',
        radiator = 'plastic',
        axle = 'steel',
        brakes = 'iron',
        clutch = 'aluminum',
        fuel = 'plastic',
    },
    repairCostAmount = {
        engine = {
            item = 'metalscrap',
            costs = 2,
        },
        body = {
            item = 'plastic',
            costs = 3,
        },
        radiator = {
            item = 'steel',
            costs = 5,
        },
        axle = {
            item = 'aluminum',
            costs = 7,
        },
        brakes = {
            item = 'copper',
            costs = 5,
        },
        clutch = {
            item = 'copper',
            costs = 6,
        },
        fuel = {
            item = 'plastic',
            costs = 5,
        },
    },
    plates = {},
    locations = {
        exit = vec3(-339.04, -135.53, 39.00),
        duty = vec3(-323.30, -128.79, 39.02),
        stash = vec3(-319.19, -131.90, 37.98),
        vehicle = vec4(-370.51, -107.88, 38.35, 72.56),
    }
}
