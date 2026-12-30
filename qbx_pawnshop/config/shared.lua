-- Changed by BestRP, last on 2026-12-30; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_pawnshop/tree/7ced9287b20fbb1e11c713884f5f2e811452a30e - what was changed: README.md of this folder.
-- BestRP override of Qbox-project/qbx_pawnshop@7ced9287 config/shared.lua (upstream GPL-3.0; this file stays GPL-3.0).
-- The recipe's BestRP layer writes it after the download, replacing the upstream file. Keep it in sync when the pin moves.
-- Changes vs upstream: pawnItems = fixed-price rows for items that exist, melting row 10kgoldchain removed (K-D9),
-- no weed rows: the fence is gone (owner 2026-10-21).
return {
    pawnLocation = {
        {
            coords = vector3(412.34, 314.81, 103.13),
            size = vector3(1.5, 1.8, 2.0),
            heading = 207.0,
            debugPoly = false,
            distance = 3.0
        }
    },
    pawnItems = { -- BESTRP K-D9: items that exist in the pinned items.lua plus the PK-K items; fixed PLACEHOLDER prices (docs/14 A2)
        {
            item = 'goldchain',
            price = 80
        },
        {
            item = 'diamond_ring',
            price = 90
        },
        {
            item = 'rolex',
            price = 120
        },
        {
            item = 'goldbar',
            price = 150
        },
        {
            item = 'diamond',
            price = 100
        },
        {
            item = 'markedbills',
            price = 300
        },
        { item = 'stolen_goods', price = 25 }
    },
    meltingItems = { -- meltTime is amount of time in minutes per item
        {
            item = 'goldchain',
            rewards = {
                {
                    item = 'goldbar',
                    amount = 2
                }
            },
            meltTime = 0.15
        },
        {
            item = 'diamond_ring',
            rewards = {
                {
                    item = 'diamond',
                    amount = 1
                },
                {
                    item = 'goldbar',
                    amount = 1
                }
            },
            meltTime = 0.15
        },
        {
            item = 'rolex',
            rewards = {
                {
                    item = 'diamond',
                    amount = 1
                },
                {
                    item = 'goldbar',
                    amount = 1
                },
                {
                    item = 'electronickit',
                    amount = 1
                }
            },
            meltTime = 0.15
        },
        -- BESTRP: 10kgoldchain removed, no such item
    }
}
