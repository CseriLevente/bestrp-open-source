-- Changed by BestRP, last on 2026-12-27; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_radialmenu/tree/828b3d5529c3923522ab102123265c56340c8c7a - what was changed: README.md of this folder.
--[[bestrp:cl1]] local function piece(id, icon, label) return { id = id, icon = icon, label = label, event = 'bestrp_life:client:clothes', args = id } end

return {
    enableExtraMenu = true,
    flipTime = 15000,

    menuItems = {
        {
            id = 'citizen',
            icon = 'user',
            label = 'Citizen',
            items = {
                {
                    id = 'givenum',
                    icon = 'address-book',
                    label = 'Give Contact Details',
                    event = 'qb-phone:client:GiveContactDetails'
                },
                {
                    id = 'getintrunk',
                    icon = 'car',
                    label = 'Get In Trunk',
                    event = 'qb-trunk:client:GetIn'
                },
                --[[bestrp:cs1]] { id = 'crew', icon = 'people-group', label = 'Crew', event = 'bestrp_life:client:crewOpen' },
                {
                    id = 'interactions',
                    icon = 'exclamation-triangle',
                    label = 'Interaction',
                    items = {
                        {
                            id = 'handcuff',
                            icon = 'user-lock',
                            label = 'Cuff',
                            event = 'police:client:CuffPlayer',
                        },
                        {
                            id = 'playerInVehicle',
                            icon = 'car-side',
                            label = 'Put In Vehicle',
                            event = 'police:client:PutPlayerInVehicle',
                        },
                        {
                            id = 'playerOutVehicle',
                            icon = 'car-side',
                            label = 'Take Out Vehicle',
                            event = 'police:client:SetPlayerOutVehicle',
                        },
                        {
                            id = 'stealPlayer',
                            icon = 'mask',
                            label = 'Rob',
                            event = 'police:client:RobPlayer',
                        },
                        {
                            id = 'kidnapPlayer',
                            icon = 'user-group',
                            label = 'Kidnap',
                            event = 'police:client:KidnapPlayer',
                        },
                        {
                            id = 'escortPlayer',
                            icon = 'user-group',
                            label = 'Escort',
                            event = 'police:client:EscortPlayer',
                        },
                        --[[bestrp:fh4]]
                    },
                },
            },
        },
        {   --[[bestrp:cl2]]
            id = 'clothing',
            icon = 'shirt',
            label = 'Clothing',
            items = {
                piece('mask', 'masks-theater', 'Mask'), piece('hat', 'hat-cowboy-side', 'Hat'), piece('glasses', 'glasses', 'Glasses'),
                piece('vest', 'vest', 'Vest'), piece('bag', 'bag-shopping', 'Bag'), piece('top', 'shirt', 'Top'), piece('gloves', 'mitten', 'Gloves'),
                piece('pants', 'user', 'Pants'), piece('shoes', 'shoe-prints', 'Shoes'), piece('neck', 'user-tie', 'Neck'), piece('ear', 'ear-deaf', 'Ear Piece'),
                piece('watch', 'stopwatch', 'Watch'), piece('bracelet', 'user', 'Bracelet'), piece('jacket', 'shirt', 'Open / Close Jacket'),
                piece('visor', 'hat-cowboy-side', 'Visor'), piece('dress', 'user', 'Put All On'),
            },
        },
    },

    jobItems = {
        police = {
            {
                id = 'emergencyButton',
                icon = 'bell',
                label = 'Emergency Button',
                event = 'police:client:SendPoliceEmergencyAlert',
            },
            { id = 'fine', icon = 'file-invoice-dollar', label = 'Fine', command = 'fine', args = '' }, { id = 'seizeCar', icon = 'warehouse', label = 'Seize Car', command = 'impound', args = '' }, --[[bestrp:od9]]
            {
                id = 'policeInteractions',
                icon = 'list-check',
                label = 'Police Interactions',
                items = {
                    {
                        id = 'statusCheck',
                        icon = 'heart-pulse',
                        label = 'Check Health Status',
                        event = 'hospital:client:CheckStatus',
                    },
                    {
                        id = 'escort',
                        icon = 'user-group',
                        label = 'Escort',
                        event = 'police:client:EscortPlayer',
                    },
                    {
                        id = 'search',
                        icon = 'magnifying-glass',
                        label = 'Search',
                        event = 'police:client:SearchPlayer',
                    },
                    {
                        id = 'jail',
                        icon = 'user-lock',
                        label = 'Jail',
                        event = 'police:client:JailPlayer',
                    },
                },
            },
            {
                id = 'policeObjects',
                icon = 'road',
                label = 'Police Objects',
                items = {
                    {
                        id = 'cone',
                        icon = 'triangle-exclamation',
                        label = 'Cone',
                        event = 'police:client:spawnPObj',
                        args = 'cone',
                    },
                    {
                        id = 'gate',
                        icon = 'torii-gate',
                        label = 'Gate',
                        event = 'police:client:spawnPObj',
                        args = 'barrier',
                    },
                    {
                        id = 'speedSign',
                        icon = 'sign-hanging',
                        label = 'Speed Limit Sign',
                        event = 'police:client:spawnPObj',
                        args = 'roadsign',
                    },
                    {
                        id = 'tent',
                        icon = 'campground',
                        label = 'Tent',
                        event = 'police:client:spawnPObj',
                        args = 'tent',
                    },
                    {
                        id = 'lighting',
                        icon = 'lightbulb',
                        label = 'Lighting',
                        event = 'police:client:spawnPObj',
                        args = 'light',
                    },
                    {
                        id = 'spikeStrip',
                        icon = 'caret-up',
                        label = 'Spikestrip',
                        event = 'police:client:SpawnSpikeStrip',
                    },
                    {
                        id = 'deleteObject',
                        icon = 'trash',
                        label = 'Delete Object',
                        event = 'police:client:deleteObject',
                    },
                },
            },
        },
        ambulance = {
            {
                id = 'statusCheck',
                icon = 'heart-pulse',
                label = 'Check Health Status',
                event = 'hospital:client:CheckStatus',
            },
            {
                id = 'revive',
                icon = 'user-doctor',
                label = 'Revive',
                event = 'hospital:client:RevivePlayer',
            },
            {
                id = 'treatWounds',
                icon = 'bandage',
                label = 'Heal Wounds',
                event = 'hospital:client:TreatWounds',
            },
            {
                id = 'emergencyButton',
                icon = 'bell',
                label = 'Emergency Button',
                serverEvent = 'hospital:server:emergencyAlert',
            },
            {
                id = 'escort',
                icon = 'user-group',
                label = 'Escort',
                event = 'police:client:EscortPlayer',
            },
        },
        mechanic = {
            {
                id = 'towVehicle',
                icon = 'truck-pickup',
                label = 'Tow Vehicle',
                event = 'qb-tow:client:TowVehicle',
            },
        },
        taxi = {
            {
                id = 'togglemeter',
                icon = 'eye-slash',
                label = 'Show/Hide Meter',
                event = 'qb-taxi:client:toggleMeter',
            },
            {
                id = 'togglemouse',
                icon = 'hourglass-start',
                label = 'Start/Stop Meter',
                event = 'qb-taxi:client:enableMeter',
            },
            --[[bestrp:tx1]]
        },
        tow = {
            {
                id = 'togglenpc',
                icon = 'toggle-on',
                label = 'Toggle NPC',
                event = 'jobs:client:ToggleNpc',
            },
            {
                id = 'towVehicle',
                icon = 'truck-pickup',
                label = 'Tow Vehicle',
                event = 'qb-tow:client:TowVehicle',
            },
        },
    },

    gangItems = (function() local items = {} for _, gang in ipairs({ 'ballas', 'cartel', 'families', 'lostmc', 'triads', 'vagos' }) do items[gang] = { { id = 'gangMenu', icon = 'users', label = 'Gang Menu', event = 'bestrp:client:gangMenu' } } end return items end)(), --[[bestrp:od12]]

    vehicleDoors = {
        id = 'vehicleDoors',
        icon = 'car-side',
        label = 'Vehicle Doors',
        items = {
            {
                id = 'door0',
                icon = 'car-side',
                label = 'Driver\'s Door',
                event = 'qb-radialmenu:client:openDoor',
                args = 0,
            },
            {
                id = 'door1',
                icon = 'car-side',
                label = 'Passenger\'s Door',
                event = 'qb-radialmenu:client:openDoor',
                args = 1,
            },
            {
                id = 'door2',
                icon = 'car-side',
                label = 'Back Left Door',
                event = 'qb-radialmenu:client:openDoor',
                args = 2,
            },
            {
                id = 'door3',
                icon = 'car-side',
                label = 'Back Right Door',
                event = 'qb-radialmenu:client:openDoor',
                args = 3,
            },
            {
                id = 'door4',
                icon = 'car-side',
                label = 'Hood',
                event = 'qb-radialmenu:client:openDoor',
                args = 4,
            },
            {
                id = 'door5',
                icon = 'car-side',
                label = 'Trunk',
                event = 'qb-radialmenu:client:openDoor',
                args = 5,
            },
        },
    },

    vehicleWindows = {
        id = 'vehicleWindows',
        icon = 'car-side',
        label = 'Vehicle Windows',
        items = {
            {
                id = 'window0',
                icon = 'car-side',
                label = 'Driver\'s Window',
                event = 'qbx_radialmenu:client:toggleWindows',
                args = 0,
            },
            {
                id = 'window1',
                icon = 'car-side',
                label = 'Passenger\'s Window',
                event = 'qbx_radialmenu:client:toggleWindows',
                args = 1,
            },
            {
                id = 'window2',
                icon = 'car-side',
                label = 'Back Left Window',
                event = 'qbx_radialmenu:client:toggleWindows',
                args = 2,
            },
            {
                id = 'window3',
                icon = 'car-side',
                label = 'Back Right Window',
                event = 'qbx_radialmenu:client:toggleWindows',
                args = 3,
            },
        },
    },

    vehicleSeats = {
        id = 'vehicleSeats',
        icon = 'chair',
        label = 'Vehicle Seats',
        menu = 'vehicleSeatsMenu'
    },

    vehicleExtras = {
        id = 'vehicleExtras',
        icon = 'plus',
        label = 'Vehicle Extras',
        items = {
            {
                id = 'extra1',
                icon = 'box-open',
                label = 'Extra 1',
                event = 'radialmenu:client:setExtra',
                args = 1,
            },
            {
                id = 'extra2',
                icon = 'box-open',
                label = 'Extra 2',
                event = 'radialmenu:client:setExtra',
                args = 2,
            },
            {
                id = 'extra3',
                icon = 'box-open',
                label = 'Extra 3',
                event = 'radialmenu:client:setExtra',
                args = 3,
            },
            {
                id = 'extra4',
                icon = 'box-open',
                label = 'Extra 4',
                event = 'radialmenu:client:setExtra',
                args = 4,
            },
            {
                id = 'extra5',
                icon = 'box-open',
                label = 'Extra 5',
                event = 'radialmenu:client:setExtra',
                args = 5,
            },
            {
                id = 'extra6',
                icon = 'box-open',
                label = 'Extra 6',
                event = 'radialmenu:client:setExtra',
                args = 6,
            },
            {
                id = 'extra7',
                icon = 'box-open',
                label = 'Extra 7',
                event = 'radialmenu:client:setExtra',
                args = 7,
            },
            {
                id = 'extra8',
                icon = 'box-open',
                label = 'Extra 8',
                event = 'radialmenu:client:setExtra',
                args = 8,
            },
            {
                id = 'extra9',
                icon = 'box-open',
                label = 'Extra 9',
                event = 'radialmenu:client:setExtra',
                args = 9,
            },
            {
                id = 'extra10',
                icon = 'box-open',
                label = 'Extra 10',
                event = 'radialmenu:client:setExtra',
                args = 10,
            },
            {
                id = 'extra11',
                icon = 'box-open',
                label = 'Extra 11',
                event = 'radialmenu:client:setExtra',
                args = 11,
            },
            {
                id = 'extra12',
                icon = 'box-open',
                label = 'Extra 12',
                event = 'radialmenu:client:setExtra',
                args = 12,
            },
            {
                id = 'extra13',
                icon = 'box-open',
                label = 'Extra 13',
                event = 'radialmenu:client:setExtra',
                args = 13,
            },
        },
    },

    trunkClasses = {
        [0] = {allowed = true, x = 0.0, y = -1.5, z = 0.0}, -- Coupes
        [1] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sedans
        [2] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- SUVs
        [3] = {allowed = true, x = 0.0, y = -1.5, z = 0.0}, -- Coupes
        [4] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Muscle
        [5] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sports Classics
        [6] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Sports
        [7] = {allowed = true, x = 0.0, y = -2.0, z = 0.0}, -- Super
        [8] = {allowed = false, x = 0.0, y = -1.0, z = 0.25}, -- Motorcycles
        [9] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Off-road
        [10] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Industrial
        [11] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Utility
        [12] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Vans
        [13] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Cycles
        [14] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Boats
        [15] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Helicopters
        [16] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Planes
        [17] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Service
        [18] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Emergency
        [19] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Military
        [20] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Commercial
        [21] = {allowed = true, x = 0.0, y = -1.0, z = 0.25}, -- Trains
    },

    --[[bestrp:cl3]]
}
