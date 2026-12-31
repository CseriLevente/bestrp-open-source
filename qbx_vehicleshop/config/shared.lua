-- Changed by BestRP, last on 2026-12-30; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_vehicleshop/tree/3d9ed8a5befbea788f12a06ca078ddfe20a07455 - what was changed: README.md of this folder.
return {
    finance = {
        minimumDown = 40, --[[bestrp:vs3]] -- minimum percentage allowed down
        maximumPayments = 24, -- maximum payments allowed
        enable = true, -- Enables the financing system. Turning this off does not affect already financed vehicles
        zone = vec3(-29.53, -1103.67, 26.42), -- Where the finance menu is located
    },

    enableFreeUseBuy = true, -- Allows players to buy from NPC shops
    enableTestDrive = true,

    vehicles = {

        -- For the configuration below, it would first look for the vehicle in models.
        -- If not found, it would check for the category in categories.
        -- If the category is also not found, it would default to the default settings.
        -- To disable a vehicle from being sold, define it within the blocklist.
        default = 'pdm',

        categories = {
            boats = 'boats',
            air = 'air',
            -- super = { 'pdm', 'luxury' },
        },

        models = {
            -- zentorno = { 'pdm', 'luxury' },

            oppressor = 'pdm', --[[bestrp:pd1]]
            --- Sports
            alpha = 'pdm', --[[bestrp:pd1]]
            banshee = 'pdm', --[[bestrp:pd1]]
            bestiagts = 'pdm', --[[bestrp:pd1]]
            buffalo = 'pdm', --[[bestrp:pd1]]
            buffalo2 = 'pdm', --[[bestrp:pd1]]
            carbonizzare = 'pdm', --[[bestrp:pd1]]
            comet2 = 'pdm', --[[bestrp:pd1]]
            comet3 = 'pdm', --[[bestrp:pd1]]
            comet4 = 'pdm', --[[bestrp:pd1]]
            comet5 = 'pdm', --[[bestrp:pd1]]
            coquette = 'pdm', --[[bestrp:pd1]]
            coquette4 = 'pdm', --[[bestrp:pd1]]
            drafter = 'pdm', --[[bestrp:pd1]]
            deveste = 'pdm', --[[bestrp:pd1]]
            elegy = 'pdm', --[[bestrp:pd1]]
            elegy2 = 'pdm', --[[bestrp:pd1]]
            feltzer2 = 'pdm', --[[bestrp:pd1]]
            flashgt = 'pdm', --[[bestrp:pd1]]
            furoregt = 'pdm', --[[bestrp:pd1]]
            gb200 = 'pdm', --[[bestrp:pd1]]
            komoda = 'pdm', --[[bestrp:pd1]]
            imorgon = 'pdm', --[[bestrp:pd1]]
            italigto = 'pdm', --[[bestrp:pd1]]
            jugular = 'pdm', --[[bestrp:pd1]]
            jester = 'pdm', --[[bestrp:pd1]]
            jester2 = 'pdm', --[[bestrp:pd1]]
            jester3 = 'pdm', --[[bestrp:pd1]]
            khamelion = 'pdm', --[[bestrp:pd1]]
            kuruma = 'pdm', --[[bestrp:pd1]]
            kuruma2 = 'pdm', --[[bestrp:pd1]]
            locust = 'pdm', --[[bestrp:pd1]]
            lynx = 'pdm', --[[bestrp:pd1]]
            massacro = 'pdm', --[[bestrp:pd1]]
            massacro2 = 'pdm', --[[bestrp:pd1]]
            neo = 'pdm', --[[bestrp:pd1]]
            neon = 'pdm', --[[bestrp:pd1]]
            ninef = 'pdm', --[[bestrp:pd1]]
            ninef2 = 'pdm', --[[bestrp:pd1]]
            omnis = 'pdm', --[[bestrp:pd1]]
            paragon = 'pdm', --[[bestrp:pd1]]
            pariah = 'pdm', --[[bestrp:pd1]]
            penumbra = 'pdm', --[[bestrp:pd1]]
            penumbra2 = 'pdm', --[[bestrp:pd1]]
            rapidgt = 'pdm', --[[bestrp:pd1]]
            rapidgt2 = 'pdm', --[[bestrp:pd1]]
            raptor = 'pdm', --[[bestrp:pd1]]
            revolter = 'pdm', --[[bestrp:pd1]]
            ruston = 'pdm', --[[bestrp:pd1]]
            schafter3 = 'pdm', --[[bestrp:pd1]]
            schafter4 = 'pdm', --[[bestrp:pd1]]
            schlagen = 'pdm', --[[bestrp:pd1]]
            schwarzer = 'pdm', --[[bestrp:pd1]]
            seven70 = 'pdm', --[[bestrp:pd1]]
            specter = 'pdm', --[[bestrp:pd1]]
            streiter = 'pdm', --[[bestrp:pd1]]
            sugoi = 'pdm', --[[bestrp:pd1]]
            sultan = 'pdm', --[[bestrp:pd1]]
            sultan2 = 'pdm', --[[bestrp:pd1]]
            surano = 'pdm', --[[bestrp:pd1]]
            tropos = 'pdm', --[[bestrp:pd1]]
            verlierer2 = 'pdm', --[[bestrp:pd1]]
            vstr = 'pdm', --[[bestrp:pd1]]
            italirsx = 'pdm', --[[bestrp:pd1]]
            zr350 = 'pdm', --[[bestrp:pd1]]
            calico = 'pdm', --[[bestrp:pd1]]
            futo2 = 'pdm', --[[bestrp:pd1]]
            euros = 'pdm', --[[bestrp:pd1]]
            jester4 = 'pdm', --[[bestrp:pd1]]
            remus = 'pdm', --[[bestrp:pd1]]
            comet6 = 'pdm', --[[bestrp:pd1]]
            growler = 'pdm', --[[bestrp:pd1]]
            vectre = 'pdm', --[[bestrp:pd1]]
            cypher = 'pdm', --[[bestrp:pd1]]
            sultan3 = 'pdm', --[[bestrp:pd1]]
            rt3000 = 'pdm', --[[bestrp:pd1]]

            --- Sports Classic
            cheetah2 = 'pdm', --[[bestrp:pd1]]

            --- Super
            adder = 'pdm', --[[bestrp:pd1]]
            autarch = 'pdm', --[[bestrp:pd1]]
            banshee2 = 'pdm', --[[bestrp:pd1]]
            bullet = 'pdm', --[[bestrp:pd1]]
            cheetah = 'pdm', --[[bestrp:pd1]]
            corsita = 'pdm', --[[bestrp:pd1]]
            cyclone = 'pdm', --[[bestrp:pd1]]
            entity2 = 'pdm', --[[bestrp:pd1]]
            entityxf = 'pdm', --[[bestrp:pd1]]
            emerus = 'pdm', --[[bestrp:pd1]]
            fmj = 'pdm', --[[bestrp:pd1]]
            furia = 'pdm', --[[bestrp:pd1]]
            gp1 = 'pdm', --[[bestrp:pd1]]
            infernus = 'pdm', --[[bestrp:pd1]]
            italigtb = 'pdm', --[[bestrp:pd1]]
            italigtb2 = 'pdm', --[[bestrp:pd1]]
            krieger = 'pdm', --[[bestrp:pd1]]
            le7b = 'pdm', --[[bestrp:pd1]]
            lm87 = 'pdm', --[[bestrp:pd1]]
            nero = 'pdm', --[[bestrp:pd1]]
            nero2 = 'pdm', --[[bestrp:pd1]]
            omnisegt = 'pdm', --[[bestrp:pd1]]
            osiris = 'pdm', --[[bestrp:pd1]]
            penetrator = 'pdm', --[[bestrp:pd1]]
            pfister811 = 'pdm', --[[bestrp:pd1]]
            prototipo = 'pdm', --[[bestrp:pd1]]
            reaper = 'pdm', --[[bestrp:pd1]]
            s80 = 'pdm', --[[bestrp:pd1]]
            sc1 = 'pdm', --[[bestrp:pd1]]
            sentinel4 = 'pdm', --[[bestrp:pd1]]
            sheava = 'pdm', --[[bestrp:pd1]]
            sm722 = 'pdm', --[[bestrp:pd1]]
            sultanrs = 'pdm', --[[bestrp:pd1]]
            t20 = 'pdm', --[[bestrp:pd1]]
            taipan = 'pdm', --[[bestrp:pd1]]
            tempesta = 'pdm', --[[bestrp:pd1]]
            tenf = 'pdm', --[[bestrp:pd1]]
            tenf2 = 'pdm', --[[bestrp:pd1]]
            torero2 = 'pdm', --[[bestrp:pd1]]
            tezeract = 'pdm', --[[bestrp:pd1]]
            thrax = 'pdm', --[[bestrp:pd1]]
            tigon = 'pdm', --[[bestrp:pd1]]
            turismor = 'pdm', --[[bestrp:pd1]]
            tyrant = 'pdm', --[[bestrp:pd1]]
            tyrus = 'pdm', --[[bestrp:pd1]]
            vacca = 'pdm', --[[bestrp:pd1]]
            vagner = 'pdm', --[[bestrp:pd1]]
            visione = 'pdm', --[[bestrp:pd1]]
            voltic = 'pdm', --[[bestrp:pd1]]
            voltic2 = 'pdm', --[[bestrp:pd1]]
            xa21 = 'pdm', --[[bestrp:pd1]]
            zentorno = 'pdm', --[[bestrp:pd1]]
            zorrusso = 'pdm', --[[bestrp:pd1]]

            --- Boats
            squalo = 'boats',
            marquis = 'boats',
            seashark = 'boats',
            seashark2 = 'boats',
            seashark3 = 'boats',
            jetmax = 'boats',
            tropic = 'boats',
            tropic2 = 'boats',
            dinghy = 'boats',
            dinghy2 = 'boats',
            dinghy3 = 'boats',
            dinghy4 = 'boats',
            suntrap = 'boats',
            speeder = 'boats',
            speeder2 = 'boats',
            longfin = 'boats',
            toro = 'boats',
            toro2 = 'boats',

            --- Helicopters
            buzzard2 = 'air',
            frogger = 'air',
            frogger2 = 'air',
            maverick = 'air',
            swift = 'air',
            swift2 = 'air',
            seasparrow = 'air',
            seasparrow2 = 'air',
            seasparrow3 = 'air',
            supervolito = 'air',
            supervolito2 = 'air',
            volatus = 'air',
            havok = 'air',

            --- Planes
            duster = 'air',
            luxor = 'air',
            luxor2 = 'air',
            stunt = 'air',
            mammatus = 'air',
            velum = 'air',
            velum2 = 'air',
            shamal = 'air',
            vestra = 'air',
            dodo = 'air',
            howard = 'air',
            alphaz1 = 'air',
            nimbus = 'air',
            conada = 'air',
        },

        blocklist = {
            'police',
            'police2',
            'police3',
            'police4', 'oppressor', 'vigilante', 'scramjet', 'voltic2', 'paragon2', 'kuruma2', 'zr380', 'zr3802', 'zr3803', 'bestrpgt', --[[bestrp:pd2]]
        }
    },

    ---@type table<string, Dealership>
    shops = {
        pdm = {
            type = 'free-use',
            zone = {
                shape = {
                    vec3(-56.727394104004, -1086.2325439453, 26.0),
                    vec3(-60.612808227539, -1096.7795410156, 26.0),
                    vec3(-58.26834487915, -1100.572265625, 26.0),
                    vec3(-35.927803039551, -1109.0034179688, 26.0),
                    vec3(-34.427627563477, -1108.5111083984, 26.0),
                    vec3(-32.02657699585, -1101.5877685547, 26.0),
                    vec3(-33.342102050781, -1101.0377197266, 26.0),
                    vec3(-31.292987823486, -1095.3717041016, 26.0)
                },
                size = vec3(3, 3, 4),
                targetDistance = 1,
            },
            blip = {
                label = 'Premium Deluxe Motorsport',
                coords = vec3(-45.67, -1098.34, 26.42),
                show = true,
                sprite = 326,
                color = 3,
            },
            categories = {
                sportsclassics = 'Sports Classics',
                sedans = 'Sedans',
                coupes = 'Coupes',
                suvs = 'SUVs',
                offroad = 'Offroad',
                muscle = 'Muscle',
                compacts = 'Compacts',
                motorcycles = 'Motorcycles',
                vans = 'Vans',
                cycles = 'Bicycles', sports = 'Sports', super = 'Super', bestrpcars = 'BestRP Cars' --[[bestrp:lf3]]
            },
            testDrive = {
                limit = 1.5, --[[bestrp:vs1]]
                endBehavior = 'return'
            },
            returnLocation = vec3(-32.77, -1095.75, 26.42),
            vehicleSpawns = {
                vec4(-61.35, -1110.31, 25.86, 71.01),
                vec4(-59.61, -1104.74, 25.85, 70.13),
                vec4(-52.96, -1113.49, 25.87, 71.53),
                vec4(-52.34, -1107.93, 25.87, 71.63),
                vec4(-44.27, -1116.36, 25.87, 71.7),
                vec4(-41.75, -1111.49, 25.87, 71.5),
            },
            showroomVehicles = {
                { coords = vec4(-45.65, -1093.66, 25.44, 69.5), vehicle = 'asbo' },
                { coords = vec4(-48.27, -1101.86, 25.44, 294.5), vehicle = 'schafter2' },
                { coords = vec4(-39.6, -1096.01, 25.44, 66.5), vehicle = 'greenwood' },
                { coords = vec4(-51.21, -1096.77, 25.44, 254.5), vehicle = 'vigero' },
                { coords = vec4(-40.18, -1104.13, 25.44, 338.5), vehicle = 'impaler' },
                { coords = vec4(-43.31, -1099.02, 25.44, 52.5), vehicle = 'bmx' }, { coords = vec4(-50.66, -1093.05, 25.44, 222.5), vehicle = 'faggio2' --[[bestrp:fh1]] },
                { coords = vec4(-44.28, -1102.47, 25.44, 298.5), vehicle = 'bati' },
            },
        },

        -- an example of a managed dealership. You can only buy vehicles here if someone with the job "cardealer" is operating it.
        -- Coordinates are perfectly setup for https://forum.cfx.re/t/mlo-car-dealer/1983229
        -- luxury = {
        --     type = 'managed',
        --     job = 'cardealer',
        --     zone = {
        --         shape = {
        --             vec3(-1260.6973876953, -349.21334838867, 36.91),
        --             vec3(-1268.6248779297, -352.87365722656, 36.91),
        --             vec3(-1274.1533203125, -358.29794311523, 36.91),
        --             vec3(-1273.8425292969, -362.73715209961, 36.91),
        --             vec3(-1270.5701904297, -368.6716003418, 36.91),
        --             vec3(-1266.0561523438, -375.14080810547, 36.91),
        --             vec3(-1244.3684082031, -362.70278930664, 36.91),
        --             vec3(-1249.8704833984, -352.03326416016, 36.91),
        --             vec3(-1252.9503173828, -345.85726928711, 36.91)
        --         },
        --         size = vec3(3, 3, 4),
        --         targetDistance = 1,
        --     },
        --     blip = {
        --         label = 'Luxury Vehicle Shop',
        --         coords = vec3(-1255.6, -361.16, 36.91),
        --         show = true,
        --         sprite = 326,
        --         color = 3,
        --     },
        --     categories = {
        --         super = 'Super',
        --         sports = 'Sports'
        --     },
        --     testDrive = {
        --         limit = 5.0,
        --         endBehavior = 'return'
        --     },
        --     returnLocation = vec3(-1231.46, -349.86, 37.33),
        --     vehicleSpawns = {
        --         vec4(-1231.46, -349.86, 37.33, 26.61),
        --     },
        --     showroomVehicles = {
        --         { coords = vec4(-1265.31, -354.44, 35.91, 205.08), vehicle = 'italirsx' },
        --         { coords = vec4(-1270.06, -358.55, 35.91, 247.08), vehicle = 'italigtb' },
        --         { coords = vec4(-1269.21, -365.03, 35.91, 297.12), vehicle = 'nero' },
        --         { coords = vec4(-1252.07, -364.2, 35.91, 56.44), vehicle = 'nero2' },
        --         { coords = vec4(-1255.49, -365.91, 35.91, 55.63), vehicle = 'osiris' },
        --         { coords = vec4(-1249.21, -362.97, 35.91, 53.24), vehicle = 'penetrator' },
        --     }
        -- },

        boats = {
            type = 'free-use',
            zone = {
                shape = {
                    vec3(-729.39, -1315.84, 0),
                    vec3(-766.81, -1360.11, 0),
                    vec3(-754.21, -1371.49, 0),
                    vec3(-716.94, -1326.88, 0)
                },
                size = vec3(8, 8, 6),
                targetDistance = 10,
            },
            blip = {
                label = 'Marina Shop',
                coords = vec3(-738.25, -1334.38, 1.6),
                show = true,
                sprite = 410,
                color = 3,
            },
            categories = {
                boats = 'Boats'
            },
            testDrive = {
                limit = 5.0,
                endBehavior = 'return'
            },
            returnLocation = vec3(-738.25, -1334.38, 1.6) --[[bestrp:vs4]],
            vehicleSpawns = {
                vec4(-727.87, -1353.1, -0.17, 137.09),
            },
            showroomVehicles = {
                { coords = vec4(-727.05, -1326.59, -0.50, 229.5), vehicle = 'seashark' },
                { coords = vec4(-732.84, -1333.5, -0.50, 229.5), vehicle = 'dinghy' },
                { coords = vec4(-737.84, -1340.83, -0.50, 229.5), vehicle = 'speeder' },
                { coords = vec4(-741.53, -1349.7, -0.50, 229.5), vehicle = 'marquis' },
            },
        },

        air = {
            type = 'free-use',
            zone = {
                shape = {
                    vec3(-1607.58, -3141.7, 12.99),
                    vec3(-1672.54, -3103.87, 12.99),
                    vec3(-1703.49, -3158.02, 12.99),
                    vec3(-1646.03, -3190.84, 12.99)
                },
                size = vec3(10, 10, 8),
                targetDistance = 5,
            },
            blip = {
                label = 'Air Shop',
                coords = vec3(-1652.76, -3143.4, 13.99),
                show = true,
                sprite = 251,
                color = 3,
            },
            categories = {
                helicopters = 'Helicopters',
                planes = 'Planes'
            },
            testDrive = {
                limit = 5.0,
                endBehavior = 'return'
            },
            returnLocation = vec3(-1628.44, -3104.7, 13.94),
            vehicleSpawns = {
                vec4(-1617.49, -3086.17, 13.94, 329.2),
            },
            showroomVehicles = {
                { coords = vec4(-1651.36, -3162.66, 12.99, 346.89), vehicle = 'volatus' },
                { coords = vec4(-1668.53, -3152.56, 12.99, 303.22), vehicle = 'luxor2' },
                { coords = vec4(-1632.02, -3144.48, 12.99, 31.08), vehicle = 'nimbus' },
                { coords = vec4(-1663.74, -3126.32, 12.99, 275.03), vehicle = 'frogger' },
            },
        },
    },
}