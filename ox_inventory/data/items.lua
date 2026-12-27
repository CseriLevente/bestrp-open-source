-- Changed by BestRP, last on 2026-12-27; GPL-3.0, like the original. Original: https://github.com/overextended/ox_inventory/tree/v2.47.9 - what was changed: README.md of this folder.
-- Every item of the server. This file takes the place of data/items.lua of ox_inventory v2.47.9.
-- Licence: GPL-3.0, like ox_inventory. The entries with the mark "-- ox" come from its own list (Copyright (C) Overextended and contributors,
-- https://github.com/overextended/ox_inventory), some of them changed; all others were written for BestRP.
-- A new item is one new entry here. Its picture is web/images/<name>.png, or what client.image names. Weights are in grams.
return { --[[bestrp:items]]

    -- money, papers, phone and radio
    ['money'] = { -- ox
        label = 'Money',
    },
    ['black_money'] = { -- ox
        label = 'Dirty Money',
    },
    ['phone'] = { -- ox
        label = 'Phone',
        weight = 190,
        stack = false,
        consume = 0,
        client = {
            add = function(total)
                if total > 0 then
                    pcall(function() return exports.npwd:setPhoneDisabled(false) end)
                end
            end,

            remove = function(total)
                if total < 1 then
                    pcall(function() return exports.npwd:setPhoneDisabled(false --[[everybody has a phone, with the item or without]]) end)
                end
            end
        }
    },
    ['radio'] = { -- ox
        label = 'Radio',
        weight = 1000,
        allowArmed = true,
        consume = 0,
        client = { event = 'mm_radio:client:use' }
    },
    ['radiocell'] = { label = 'AAA Cells', weight = 1000, allowArmed = true, client = { event = 'mm_radio:client:recharge' } },
    ['jammer'] = { label = 'Radio Jammer', weight = 10000, allowArmed = true, client = { event = 'mm_radio:client:usejammer' } },
    ['id_card'] = { label = 'Identification Card' },
    ['driver_license'] = { label = 'Driver\'s License' },
    ['weaponlicense'] = { label = 'Weapon License' },
    ['lawyerpass'] = { label = 'Lawyer Pass' },
    ['clothing'] = { -- ox
        label = 'Clothing',
        consume = 0,
    },

    -- food and drink
    ['burger'] = { -- ox
        label = 'Burger',
        weight = 220,
        client = {
            status = { hunger = 200000 },
            anim = 'eating',
            prop = 'burger',
            usetime = 2500,
            notification = 'You ate a delicious burger'
        },
    },
    ['water'] = { -- ox
        label = 'Water',
        weight = 500,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_ld_flow_bottle`, pos = vec3(0.03, 0.03, 0.02), rot = vec3(0.0, 0.0, -1.5) },
            usetime = 2500,
            cancel = true,
            notification = 'You drank some refreshing water'
        }
    },
    ['sprunk'] = { -- ox
        label = 'Sprunk',
        weight = 350,
        client = {
            status = { thirst = 200000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_ld_can_01`, pos = vec3(0.01, 0.01, 0.06), rot = vec3(5.0, 5.0, -180.5) },
            usetime = 2500,
            notification = 'You quenched your thirst with a sprunk'
        }
    },
    ['mustard'] = { -- ox
        label = 'Mustard',
        weight = 500,
        client = {
            status = { hunger = 25000, thirst = 25000 },
            anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
            prop = { model = `prop_food_mustard`, pos = vec3(0.01, 0.0, -0.07), rot = vec3(1.0, 1.0, -1.5) },
            usetime = 2500,
            notification = 'You... drank mustard'
        }
    },
    ['sandwich'] = { label = 'Sandwich', weight = 200 },
    ['coffee'] = { label = 'Coffee', weight = 200 },
    ['beer'] = { label = 'Beer', weight = 200 },
    ['whiskey'] = { label = 'Whiskey', weight = 200 },
    ['vodka'] = { label = 'Vodka', weight = 500 },

    -- health and protection (the hospital script answers when one is used)
    ['bandage'] = { label = 'Bandage', weight = 115, allowArmed = true, description = 'Makes the bleeding and every injury one step better and gives back a little health. Takes four seconds.' },
    ['painkillers'] = { label = 'Painkillers', weight = 400 },
    ['firstaid'] = { label = 'First Aid', weight = 2500 },
    ['ifaks'] = { label = 'Individual First Aid Kit', weight = 2500 },
    ['armour'] = { -- ox
        label = 'Bulletproof Vest',
        weight = 3000,
        stack = false,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 3500
        }
    },

    -- tools
    ['lockpick'] = { label = 'Lockpick', weight = 160 }, -- ox
    ['advancedlockpick'] = { label = 'Advanced Lockpick', weight = 500 },
    ['gatecrack'] = { label = 'Gatecrack', weight = 1000 },
    ['drill'] = { label = 'Drill', weight = 5000, stack = false, description = 'Opens cash machines and deposit boxes. The police hear of it at once.' },
    ['electronickit'] = { label = 'Electronic Kit', weight = 500, description = 'Opens the lock of a bank vault, once. The police hear of it at once.' },
    ['nitrous'] = { label = 'Nitrous', weight = 1000 },
    ['harness'] = { label = 'Harness', weight = 200 },
    ['parachute'] = { -- ox
        label = 'Parachute',
        weight = 8000,
        stack = false,
        client = {
            anim = { dict = 'clothingshirt', clip = 'try_shirt_positive_d' },
            usetime = 1500
        }
    },
    ['paperbag'] = { -- ox
        label = 'Paper Bag',
        weight = 1,
        stack = false,
        close = false,
        consume = 0
    },
    ['handcuffs'] = { label = 'Handcuffs', weight = 200 },

    -- police work
    ['mdt_tablet'] = {
        label = 'Police Tablet',
        weight = 500,
        stack = false,
        close = true,
        consume = 0,
        description = 'Mobile Data Terminal (BestRP MDT)',
        client = {
            image = 'phone.png',
            export = 'bestrp_mdt.useTablet',
        },
    },
    ['empty_evidence_bag'] = { label = 'Empty Evidence Bag', weight = 200 },
    ['filled_evidence_bag'] = { label = 'Filled Evidence Bag', weight = 200 },
    ['stickynote'] = { label = 'Sticky Note', weight = 0 },

    -- loot, and what the pawnshop makes of it
    ['markedbills'] = {
        label = 'Marked Bills',
        weight = 1000,
        stack = true,
        description = 'Marked money from a robbery. Sell it at the pawnshop (BestRP)',
        client = { image = 'money.png' },
    },
    ['diamond'] = {
        label = 'Cut Diamond',
        weight = 100,
        description = 'Cut diamond melted out of jewellery (BestRP)',
    },
    ['diamond_ring'] = { label = 'Diamond Ring', weight = 1500 },
    ['goldchain'] = { label = 'Golden Chain', weight = 1500 },
    ['rolex'] = { label = 'Golden Watch', weight = 1500 },
    ['goldbar'] = { label = 'Gold Bar', weight = 1500 },
    ['cryptostick'] = { label = 'Crypto Stick', weight = 100 },

    -- materials
    ['metalscrap'] = { label = 'Metal Scrap', weight = 100 },
    ['copper'] = { label = 'Copper', weight = 100 },
    ['aluminum'] = { label = 'Aluminium', weight = 100 },
    ['iron'] = { label = 'Iron', weight = 100 },
    ['steel'] = { label = 'Steel', weight = 100 },
    ['plastic'] = { label = 'Plastic', weight = 100 },

    -- weed (the labels are those of the plants in qbx_weed)
    ['weed_white-widow'] = { label = 'White Widow 2g', weight = 200 },
    ['weed_skunk'] = { label = 'Skunk 2g', weight = 200 },
    ['weed_purple-haze'] = { label = 'Purple Haze 2g', weight = 200 },
    ['weed_og-kush'] = { label = 'OGKush 2g', weight = 200 },
    ['weed_amnesia'] = { label = 'Amnesia 2g', weight = 200 },
    ['weed_ak47'] = { label = 'AK47 2g', weight = 200 },
    ['weed_white-widow_seed'] = { label = 'White Widow Seed', weight = 1 },
    ['weed_skunk_seed'] = { label = 'Skunk Seed', weight = 1 },
    ['weed_purple-haze_seed'] = { label = 'Purple Haze Seed', weight = 1 },
    ['weed_og-kush_seed'] = { label = 'OGKush Seed', weight = 1 },
    ['weed_amnesia_seed'] = { label = 'Amnesia Seed', weight = 1 },
    ['weed_ak47_seed'] = { label = 'AK47 Seed', weight = 1 },
    ['weed_nutrition'] = { label = 'Plant Fertilizer', weight = 2000 },
    ['empty_weed_bag'] = { label = 'Empty Weed Bag', weight = 0 },
    ['joint'] = { label = 'Joint', weight = 200 },

    -- other drugs
    ['cokebaggy'] = { label = 'Bag of Coke', weight = 100 },
    ['crack_baggy'] = { label = 'Crack Baggy', weight = 100 },
    ['xtcbaggy'] = { label = 'Bag of Ecstasy', weight = 100 },
    ['oxy'] = { label = 'Oxycodone', weight = 100 },
    ['meth'] = { label = 'Methamphetamine', weight = 100 },

    -- found in bins and boots
    ['garbage'] = { -- ox
        label = 'Garbage',
    },

    -- work: mine, forest, washing, parcels (label and weight as in bestrp_work/shared/itemlist.lua, here and below)
    ['work_pickaxe'] = {
        label = 'Pickaxe',
        weight = 2500,
        stack = false,
        description = 'Mining tool (BestRP)',
    },
    ['work_axe'] = {
        label = 'Woodcutting Axe',
        weight = 2200,
        stack = false,
        description = 'Tree cutting tool (BestRP)',
    },
    ['work_washer'] = {
        label = 'Pressure Washer',
        weight = 3500,
        stack = false,
        description = 'Pressure washing tool (BestRP)',
    },
    ['ore_stone'] = {
        label = 'Raw Ore',
        weight = 700,
        description = 'Mined ore. Sell it or smelt 4 into an ingot (BestRP)',
    },
    ['ore_ingot'] = {
        label = 'Metal Ingot',
        weight = 1200,
        description = 'Smelted metal (BestRP)',
    },
    ['wood_log'] = {
        label = 'Log',
        weight = 1800,
        description = 'A cut log. Sell it or saw 2 into a plank (BestRP)',
    },
    ['wood_plank'] = {
        label = 'Plank',
        weight = 900,
        description = 'A sawn plank (BestRP)',
    },
    ['parcel'] = {
        label = 'Parcel',
        weight = 1500,
        stack = false,
        degrade = 45,
        decay = true,
        description = 'A parcel for delivery. The label names the address (BestRP)',
    },
    ['ore_copper'] = {
        label = 'Copper Ore',
        weight = 700,
        description = 'Mined copper ore (BestRP)',
    },
    ['ore_silver'] = {
        label = 'Silver Ore',
        weight = 700,
        description = 'Mined silver ore (BestRP)',
    },
    ['ore_gold'] = {
        label = 'Gold Ore',
        weight = 700,
        description = 'Mined gold ore (BestRP)',
    },

    -- work: gun parts
    ['gp_spring'] = {
        label = 'Spring Set',
        weight = 40,
        description = 'Spring set for a weapon (BestRP gun parts)',
    },
    ['gp_grip'] = {
        label = 'Weapon Grip',
        weight = 120,
        description = 'Grip for a pistol or SMG (BestRP gun parts)',
    },
    ['gp_trigger'] = {
        label = 'Trigger Group',
        weight = 80,
        description = 'Trigger group for a weapon (BestRP gun parts)',
    },
    ['gp_barrel'] = {
        label = 'Short Barrel',
        weight = 350,
        description = 'Short barrel for a pistol or SMG (BestRP gun parts)',
    },
    ['gp_stock'] = {
        label = 'Weapon Stock',
        weight = 500,
        description = 'Stock for a rifle (BestRP gun parts)',
    },
    ['gp_longbarrel'] = {
        label = 'Long Barrel',
        weight = 700,
        description = 'Long barrel for a rifle (BestRP gun parts)',
    },
    ['gp_frame'] = {
        label = 'Pistol Frame',
        weight = 400,
        description = 'Frame for a pistol (BestRP gun parts)',
    },
    ['gp_receiver'] = {
        label = 'Receiver',
        weight = 600,
        description = 'Receiver for an SMG or rifle (BestRP gun parts)',
    },
    ['gp_bolt'] = {
        label = 'Rifle Bolt Assembly',
        weight = 300,
        description = 'Bolt assembly for a rifle (BestRP gun parts, very rare)',
    },

    -- work: drugs
    ['coca_leaf'] = {
        label = 'Coca Leaf',
        weight = 150,
        description = 'Picked coca leaves. 15 leaves and some cash make 2 bags of coke at a lab (BestRP)',
    },
    ['opium_pod'] = {
        label = 'Opium Pod',
        weight = 200,
        description = 'Harvested opium pods. 20 pods and some cash make 2 bags of heroin at a lab (BestRP)',
    },
    ['heroin_bag'] = {
        label = 'Heroin Bag',
        weight = 60,
        description = 'A bag of heroin (BestRP)',
    },
    ['meth_pseudo'] = {
        label = 'Pseudoephedrine Pills',
        weight = 100,
        stack = true,
        close = true,
        description = 'Cold medicine in bulk. Bought from the chemical supplier (BestRP)',
    },
    ['meth_kit'] = {
        label = 'Chemical Kit',
        weight = 1500,
        stack = false,
        close = true,
        description = 'Glassware and reagents for a cook in a van, eight cooks per kit (BestRP)',
    },
    ['meth_bag'] = {
        label = 'Meth Bag',
        weight = 60,
        stack = true,
        close = true,
        description = 'A bag of crystal. Sold at the drop-off (BestRP)',
    },

    -- work: fishing
    ['work_rod'] = {
        label = 'Fishing Rod',
        weight = 1500,
        stack = false,
        description = 'For fishing at the pier. Good for 150 casts (BestRP)',
    },
    ['fish_bait'] = {
        label = 'Bait',
        weight = 10,
        description = 'One for each cast (BestRP)',
    },
    ['fish_mackerel'] = {
        label = 'Mackerel',
        weight = 400,
        description = 'A small fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_bass'] = {
        label = 'Sea Bass',
        weight = 800,
        description = 'A fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_snapper'] = {
        label = 'Red Snapper',
        weight = 1200,
        description = 'A fine fish from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_tuna'] = {
        label = 'Tuna',
        weight = 3000,
        description = 'A big catch from the sea. The fish stand buys it (BestRP)',
    },
    ['fish_trout'] = {
        label = 'Trout',
        weight = 500,
        description = 'A small fish from the lake. The fish stand buys it (BestRP)',
    },
    ['fish_catfish'] = {
        label = 'Catfish',
        weight = 1200,
        description = 'A fine fish from the lake. The fish stand buys it (BestRP)',
    },
    ['fish_sturgeon'] = {
        label = 'Sturgeon',
        weight = 3000,
        description = 'A big catch from the lake. The fish stand buys it (BestRP)',
    },
}
