-- Item Definitions for QB-Core/QBox Inventory
-- Add these items to your shared/items.lua in qb-core or qbx_core

--[[
    INSTALLATION INSTRUCTIONS:
    
    For QB-Core:
    Add these items to qb-core/shared/items.lua
    
    For QBox:
    Add these items to qbx_core/shared/items.lua
    
    For ox_inventory:
    Add these items to ox_inventory/data/items.lua
]]

-- Items for QB-Core/QBox Format
local QBItems = {
    -- 🪴 CULTIVATION SUPPLIES (10)
    ['weed_seed'] = {
        name = 'weed_seed',
        label = 'Cannabis Seed',
        weight = 5,
        type = 'item',
        image = 'weed_seed.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to grow cannabis plants'
    },

    ['weed_seed_premium'] = {
        name = 'weed_seed_premium',
        label = 'Premium Seed',
        weight = 5,
        type = 'item',
        image = 'weed_seed_premium.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Higher yield strain seed'
    },

    ['weed_seed_medical'] = {
        name = 'weed_seed_medical',
        label = 'Medical Seed',
        weight = 5,
        type = 'item',
        image = 'weed_seed_medical.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Licensed medical strain'
    },

    ['weed_fertilizer_organic'] = {
        name = 'weed_fertilizer_organic',
        label = 'Organic Fertilizer',
        weight = 200,
        type = 'item',
        image = 'fertilizer_organic.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Increases plant quality'
    },

    ['weed_fertilizer_hydro'] = {
        name = 'weed_fertilizer_hydro',
        label = 'Hydro Fertilizer',
        weight = 200,
        type = 'item',
        image = 'fertilizer_hydro.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'For hydroponic setups'
    },

    ['watering_can'] = {
        name = 'watering_can',
        label = 'Water Can',
        weight = 500,
        type = 'item',
        image = 'watering_can.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Used to water plants'
    },

    ['grow_pot'] = {
        name = 'grow_pot',
        label = 'Grow Pot',
        weight = 300,
        type = 'item',
        image = 'grow_pot.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Container for growing plants'
    },

    ['grow_light'] = {
        name = 'grow_light',
        label = 'Grow Light',
        weight = 2000,
        type = 'item',
        image = 'grow_light.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Provides light indoors'
    },

    ['humidity_sensor'] = {
        name = 'humidity_sensor',
        label = 'Humidity Sensor',
        weight = 100,
        type = 'item',
        image = 'humidity_sensor.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Monitors air moisture'
    },

    ['temp_gauge'] = {
        name = 'temp_gauge',
        label = 'Temperature Gauge',
        weight = 100,
        type = 'item',
        image = 'temp_gauge.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Checks temperature in grow room'
    },

    -- 🌱 RAW & PROCESSED CANNABIS (12)
    ['weed_leaf'] = {
        name = 'weed_leaf',
        label = 'Cannabis Leaf',
        weight = 50,
        type = 'item',
        image = 'weed_leaf.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Raw leaves, low THC'
    },

    ['weed_bud'] = {
        name = 'weed_bud',
        label = 'Cannabis Bud',
        weight = 100,
        type = 'item',
        image = 'weed_bud.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'High-quality harvested bud'
    },

    ['weed_dried'] = {
        name = 'weed_dried',
        label = 'Dried Cannabis',
        weight = 80,
        type = 'item',
        image = 'weed_dried.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Dried weed ready for sale'
    },

    ['weed_ground'] = {
        name = 'weed_ground',
        label = 'Ground Cannabis',
        weight = 70,
        type = 'item',
        image = 'weed_ground.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Crushed cannabis for pre-rolls'
    },

    ['weed_medical'] = {
        name = 'weed_medical',
        label = 'Medical Cannabis',
        weight = 100,
        type = 'item',
        image = 'weed_medical.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Certified medical-use weed'
    },

    ['weed_organic'] = {
        name = 'weed_organic',
        label = 'Organic Cannabis',
        weight = 100,
        type = 'item',
        image = 'weed_organic.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Grown without chemicals'
    },

    ['weed_sativa'] = {
        name = 'weed_sativa',
        label = 'Sativa Bud',
        weight = 100,
        type = 'item',
        image = 'weed_sativa.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Energetic high strain'
    },

    ['weed_indica'] = {
        name = 'weed_indica',
        label = 'Indica Bud',
        weight = 100,
        type = 'item',
        image = 'weed_indica.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Relaxing strain'
    },

    ['weed_hybrid'] = {
        name = 'weed_hybrid',
        label = 'Hybrid Bud',
        weight = 100,
        type = 'item',
        image = 'weed_hybrid.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Balanced strain'
    },

    ['cbd_flower'] = {
        name = 'cbd_flower',
        label = 'CBD Flower',
        weight = 100,
        type = 'item',
        image = 'cbd_flower.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Non-psychoactive CBD strain'
    },

    ['thc_crystal'] = {
        name = 'thc_crystal',
        label = 'THC Crystal',
        weight = 50,
        type = 'item',
        image = 'thc_crystal.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Highly concentrated THC'
    },

    ['weed_trim'] = {
        name = 'weed_trim',
        label = 'Cannabis Trim',
        weight = 60,
        type = 'item',
        image = 'weed_trim.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Leftovers from bud processing'
    },

    -- 🚬 PRE-ROLLED & SMOKING ITEMS (15)
    ['rolling_paper'] = {
        name = 'rolling_paper',
        label = 'Rolling Paper',
        weight = 5,
        type = 'item',
        image = 'rolling_paper.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to roll joints'
    },

    ['preroll_tube'] = {
        name = 'preroll_tube',
        label = 'Pre-Roll Tube',
        weight = 10,
        type = 'item',
        image = 'preroll_tube.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'For storing joints'
    },

    ['joint_sativa'] = {
        name = 'joint_sativa',
        label = 'Joint (Sativa)',
        weight = 15,
        type = 'item',
        image = 'joint_sativa.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Pre-rolled sativa joint'
    },

    ['joint_indica'] = {
        name = 'joint_indica',
        label = 'Joint (Indica)',
        weight = 15,
        type = 'item',
        image = 'joint_indica.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Pre-rolled indica joint'
    },

    ['joint_hybrid'] = {
        name = 'joint_hybrid',
        label = 'Joint (Hybrid)',
        weight = 15,
        type = 'item',
        image = 'joint_hybrid.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Balanced pre-roll'
    },

    ['joint_cbd'] = {
        name = 'joint_cbd',
        label = 'CBD Joint',
        weight = 15,
        type = 'item',
        image = 'joint_cbd.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Non-psychoactive joint'
    },

    ['joint_pack_5'] = {
        name = 'joint_pack_5',
        label = 'Pre-Roll Pack (5)',
        weight = 100,
        type = 'item',
        image = 'joint_pack_5.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Pack of 5 pre-rolls'
    },

    ['blunt'] = {
        name = 'blunt',
        label = 'Blunt',
        weight = 20,
        type = 'item',
        image = 'blunt.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Rolled in tobacco leaf'
    },

    ['joint_king'] = {
        name = 'joint_king',
        label = 'King Size Joint',
        weight = 25,
        type = 'item',
        image = 'joint_king.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Large joint for group use'
    },

    ['joint_filter'] = {
        name = 'joint_filter',
        label = 'Cone Filter',
        weight = 5,
        type = 'item',
        image = 'joint_filter.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to roll perfect joints'
    },

    ['weed_grinder'] = {
        name = 'weed_grinder',
        label = 'Grinder',
        weight = 150,
        type = 'item',
        image = 'weed_grinder.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to grind weed'
    },

    ['weed_lighter'] = {
        name = 'weed_lighter',
        label = 'Lighter',
        weight = 10,
        type = 'item',
        image = 'weed_lighter.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to light joints'
    },

    ['ashtray'] = {
        name = 'ashtray',
        label = 'Ashtray',
        weight = 200,
        type = 'item',
        image = 'ashtray.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Clean RP prop'
    },

    ['vape_pen'] = {
        name = 'vape_pen',
        label = 'Vape Pen',
        weight = 100,
        type = 'item',
        image = 'vape_pen.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Cannabis vape device'
    },

    ['vape_cart'] = {
        name = 'vape_cart',
        label = 'Vape Cartridge',
        weight = 50,
        type = 'item',
        image = 'vape_cart.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Cartridge for vape pen'
    },

    -- 🍫 EDIBLES & DRINKS (18)
    ['weed_brownie'] = {
        name = 'weed_brownie',
        label = 'Cannabis Brownie',
        weight = 150,
        type = 'item',
        image = 'weed_brownie.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'THC-infused brownie'
    },

    ['weed_cookie'] = {
        name = 'weed_cookie',
        label = 'Weed Cookie',
        weight = 100,
        type = 'item',
        image = 'weed_cookie.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Sweet edible snack'
    },

    ['weed_muffin'] = {
        name = 'weed_muffin',
        label = 'Weed Muffin',
        weight = 120,
        type = 'item',
        image = 'weed_muffin.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Soft THC edible'
    },

    ['weed_gummy'] = {
        name = 'weed_gummy',
        label = 'Gummy Pack',
        weight = 80,
        type = 'item',
        image = 'weed_gummy.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Mixed flavor edibles'
    },

    ['weed_lollipop'] = {
        name = 'weed_lollipop',
        label = 'Lollipop',
        weight = 50,
        type = 'item',
        image = 'weed_lollipop.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Candy edible'
    },

    ['weed_choco'] = {
        name = 'weed_choco',
        label = 'Cannabis Chocolate Bar',
        weight = 150,
        type = 'item',
        image = 'weed_choco.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Premium edible bar'
    },

    ['weed_icecream'] = {
        name = 'weed_icecream',
        label = 'Cannabis Ice Cream',
        weight = 200,
        type = 'item',
        image = 'weed_icecream.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Cold edible dessert'
    },

    ['cbd_cookie'] = {
        name = 'cbd_cookie',
        label = 'CBD Cookie',
        weight = 100,
        type = 'item',
        image = 'cbd_cookie.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Non-psychoactive edible'
    },

    ['weed_tea'] = {
        name = 'weed_tea',
        label = 'Cannabis Tea',
        weight = 100,
        type = 'item',
        image = 'weed_tea.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Relaxing weed-infused drink'
    },

    ['weed_coffee'] = {
        name = 'weed_coffee',
        label = 'Cannabis Coffee',
        weight = 150,
        type = 'item',
        image = 'weed_coffee.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Energizing weed beverage'
    },

    ['weed_juice'] = {
        name = 'weed_juice',
        label = 'Cannabis Juice',
        weight = 200,
        type = 'item',
        image = 'weed_juice.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Fresh pressed juice with CBD'
    },

    ['weed_smoothie'] = {
        name = 'weed_smoothie',
        label = 'Cannabis Smoothie',
        weight = 250,
        type = 'item',
        image = 'weed_smoothie.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Tropical flavor CBD blend'
    },

    ['weed_energy'] = {
        name = 'weed_energy',
        label = 'Cannabis Energy Drink',
        weight = 300,
        type = 'item',
        image = 'weed_energy.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Legal THC micro-dose drink'
    },

    ['weed_candy'] = {
        name = 'weed_candy',
        label = 'Weed Candy',
        weight = 40,
        type = 'item',
        image = 'weed_candy.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Tiny edible bites'
    },

    ['weed_popcorn'] = {
        name = 'weed_popcorn',
        label = 'Cannabis Popcorn',
        weight = 100,
        type = 'item',
        image = 'weed_popcorn.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Movie snack style edible'
    },

    ['weed_chips'] = {
        name = 'weed_chips',
        label = 'Cannabis Chips',
        weight = 120,
        type = 'item',
        image = 'weed_chips.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Savory infused snack'
    },

    ['weed_gummy_strong'] = {
        name = 'weed_gummy_strong',
        label = 'Cannabis Gummies (Strong)',
        weight = 80,
        type = 'item',
        image = 'weed_gummy_strong.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Strong THC edible'
    },

    ['weed_syrup'] = {
        name = 'weed_syrup',
        label = 'Cannabis Syrup',
        weight = 200,
        type = 'item',
        image = 'weed_syrup.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Add to any drink'
    },

    -- 💧 OILS, EXTRACTS & MEDICAL PRODUCTS (10)
    ['cbd_oil'] = {
        name = 'cbd_oil',
        label = 'CBD Oil',
        weight = 100,
        type = 'item',
        image = 'cbd_oil.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Pain relief oil'
    },

    ['thc_oil'] = {
        name = 'thc_oil',
        label = 'THC Oil',
        weight = 100,
        type = 'item',
        image = 'thc_oil.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Psychoactive oil'
    },

    ['weed_lotion'] = {
        name = 'weed_lotion',
        label = 'Cannabis Lotion',
        weight = 150,
        type = 'item',
        image = 'weed_lotion.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Soothing skin product'
    },

    ['cbd_balm'] = {
        name = 'cbd_balm',
        label = 'CBD Balm',
        weight = 100,
        type = 'item',
        image = 'cbd_balm.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Pain relief balm'
    },

    ['weed_capsule'] = {
        name = 'weed_capsule',
        label = 'Cannabis Capsule',
        weight = 10,
        type = 'item',
        image = 'weed_capsule.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Medical dosage capsule'
    },

    ['cbd_capsule'] = {
        name = 'cbd_capsule',
        label = 'CBD Capsule',
        weight = 10,
        type = 'item',
        image = 'cbd_capsule.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Legal medical capsule'
    },

    ['weed_tincture'] = {
        name = 'weed_tincture',
        label = 'Cannabis Tincture',
        weight = 80,
        type = 'item',
        image = 'weed_tincture.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Fast-acting drops'
    },

    ['weed_spray'] = {
        name = 'weed_spray',
        label = 'Cannabis Spray',
        weight = 100,
        type = 'item',
        image = 'weed_spray.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Oral or topical spray'
    },

    ['weed_drops'] = {
        name = 'weed_drops',
        label = 'Cannabis Drops',
        weight = 60,
        type = 'item',
        image = 'weed_drops.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Medical liquid form'
    },

    ['weed_inhaler'] = {
        name = 'weed_inhaler',
        label = 'Cannabis Inhaler',
        weight = 120,
        type = 'item',
        image = 'weed_inhaler.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Medical inhaler device'
    },

    -- 🧾 PACKAGING, STORE & RP ITEMS (15)
    ['weed_jar'] = {
        name = 'weed_jar',
        label = 'Glass Jar',
        weight = 300,
        type = 'item',
        image = 'weed_jar.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used to store buds'
    },

    ['weed_bag'] = {
        name = 'weed_bag',
        label = 'Plastic Bag',
        weight = 10,
        type = 'item',
        image = 'weed_bag.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Small sale packaging'
    },

    ['weed_label'] = {
        name = 'weed_label',
        label = 'Label Sticker',
        weight = 5,
        type = 'item',
        image = 'weed_label.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Branding item'
    },

    ['weed_scale'] = {
        name = 'weed_scale',
        label = 'Scale',
        weight = 500,
        type = 'item',
        image = 'weed_scale.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used for weighing'
    },

    ['disp_case'] = {
        name = 'disp_case',
        label = 'Display Case',
        weight = 5000,
        type = 'item',
        image = 'disp_case.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Shop decoration item'
    },

    ['cash_register'] = {
        name = 'cash_register',
        label = 'Cash Register',
        weight = 3000,
        type = 'item',
        image = 'cash_register.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Used for billing'
    },

    ['card_reader'] = {
        name = 'card_reader',
        label = 'Credit Card Machine',
        weight = 500,
        type = 'item',
        image = 'card_reader.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'For legal transactions'
    },

    ['disp_license'] = {
        name = 'disp_license',
        label = 'Dispensary License',
        weight = 50,
        type = 'item',
        image = 'disp_license.png',
        unique = true,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Proof of legal operation'
    },

    ['disp_badge'] = {
        name = 'disp_badge',
        label = 'Staff Badge',
        weight = 50,
        type = 'item',
        image = 'disp_badge.png',
        unique = true,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'RP staff ID'
    },

    ['disp_catalog'] = {
        name = 'disp_catalog',
        label = 'Cannabis Catalog',
        weight = 200,
        type = 'item',
        image = 'disp_catalog.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Menu of available strains'
    },

    ['disp_receipt'] = {
        name = 'disp_receipt',
        label = 'Receipt',
        weight = 5,
        type = 'item',
        image = 'disp_receipt.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Printed sale receipt'
    },

    ['disp_cleaner'] = {
        name = 'disp_cleaner',
        label = 'Cleaning Spray',
        weight = 300,
        type = 'item',
        image = 'disp_cleaner.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Sanitation item'
    },

    ['jar_label'] = {
        name = 'jar_label',
        label = 'Jar Label',
        weight = 5,
        type = 'item',
        image = 'jar_label.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Label for jars'
    },

    ['disp_poster'] = {
        name = 'disp_poster',
        label = 'Cannabis Poster',
        weight = 100,
        type = 'item',
        image = 'disp_poster.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Decoration'
    },

    ['disp_uniform'] = {
        name = 'disp_uniform',
        label = 'Shop Uniform',
        weight = 500,
        type = 'item',
        image = 'disp_uniform.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Legal shop staff outfit'
    },

    -- LEGACY COMPATIBILITY (Keep old item names)
    ['wet_weed'] = {
        name = 'wet_weed',
        label = 'Wet Weed',
        weight = 100,
        type = 'item',
        image = 'weed_wet.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Freshly picked cannabis plant (Legacy)'
    },

    ['dried_weed'] = {
        name = 'dried_weed',
        label = 'Dried Weed',
        weight = 80,
        type = 'item',
        image = 'weed_dried.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Dried cannabis (Legacy - use weed_dried)'
    },

    ['joint'] = {
        name = 'joint',
        label = 'Joint',
        weight = 15,
        type = 'item',
        image = 'joint.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Basic joint (Legacy)'
    },

    ['weed_brick'] = {
        name = 'weed_brick',
        label = 'Weed Brick',
        weight = 1000,
        type = 'item',
        image = 'weed_brick.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Compressed brick of weed'
    },

    ['bong'] = {
        name = 'bong',
        label = 'Glass Bong',
        weight = 500,
        type = 'item',
        image = 'bong.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Glass water pipe for smoking'
    },

    ['vape_cartridge'] = {
        name = 'vape_cartridge',
        label = 'Vape Cartridge',
        weight = 50,
        type = 'item',
        image = 'vape_cartridge.png',
        unique = false,
        useable = true,
        shouldClose = true,
        combinable = nil,
        description = 'Filled vape cartridge (Legacy)'
    },

    ['grinder'] = {
        name = 'grinder',
        label = 'Herb Grinder',
        weight = 150,
        type = 'item',
        image = 'grinder.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Tool for grinding herbs (Legacy)'
    },

    ['lighter'] = {
        name = 'lighter',
        label = 'Lighter',
        weight = 10,
        type = 'item',
        image = 'lighter.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Disposable lighter (Legacy)'
    },

    ['empty_weed_bag'] = {
        name = 'empty_weed_bag',
        label = 'Empty Bag',
        weight = 5,
        type = 'item',
        image = 'empty_weed_bag.png',
        unique = false,
        useable = false,
        shouldClose = true,
        combinable = nil,
        description = 'Empty baggie for packaging (Legacy)'
    },
}

-- Items for ox_inventory Format
local OxItems = {
    ['wet_weed'] = {
        label = 'Wet Weed',
        weight = 100,
        stack = true,
        close = true,
        description = 'Freshly picked cannabis plant, needs to be dried'
    },
    
    ['dried_weed'] = {
        label = 'Dried Weed',
        weight = 80,
        stack = true,
        close = true,
        description = 'Properly dried cannabis, ready to be processed'
    },

    ['weed_bag'] = {
        label = 'Weed Bag',
        weight = 50,
        stack = true,
        close = true,
        description = 'A small bag of weed'
    },

    ['joint'] = {
        label = 'Joint',
        weight = 10,
        stack = true,
        close = true,
        consume = 1,
        description = 'A hand-rolled joint',
        client = {
            export = 'ez_weedshop.UseJoint'
        }
    },

    ['weed_brick'] = {
        label = 'Weed Brick',
        weight = 1000,
        stack = true,
        close = true,
        description = 'A compressed brick of weed (10 bags)'
    },

    ['bong'] = {
        label = 'Glass Bong',
        weight = 500,
        stack = false,
        close = true,
        consume = 0,
        description = 'A glass water pipe for smoking',
        client = {
            export = 'ez_weedshop.UseBong'
        }
    },

    ['vape_pen'] = {
        label = 'Vape Pen',
        weight = 100,
        stack = false,
        close = true,
        description = 'An empty vaporizer pen'
    },

    ['vape_cartridge'] = {
        label = 'Vape Cartridge',
        weight = 120,
        stack = true,
        close = true,
        consume = 1,
        description = 'A filled vape cartridge',
        client = {
            export = 'ez_weedshop.UseVape'
        }
    },

    ['grinder'] = {
        label = 'Herb Grinder',
        weight = 150,
        stack = false,
        close = true,
        description = 'A tool for grinding herbs'
    },

    ['rolling_paper'] = {
        label = 'Rolling Papers',
        weight = 5,
        stack = true,
        close = true,
        description = 'Papers for rolling joints'
    },

    ['lighter'] = {
        label = 'Lighter',
        weight = 10,
        stack = true,
        close = true,
        description = 'A disposable lighter'
    },

    ['empty_weed_bag'] = {
        label = 'Empty Bag',
        weight = 5,
        stack = true,
        close = true,
        description = 'An empty baggie for packaging'
    },
}

-- ESX Format (optional)
local ESXItems = {
    -- Add to your ESX database items table or items.lua
    -- Example:
    -- INSERT INTO `items` (`name`, `label`, `weight`, `rare`, `can_remove`) VALUES
    -- ('wet_weed', 'Wet Weed', 100, 0, 1),
    -- ('dried_weed', 'Dried Weed', 80, 0, 1),
    -- etc...
}

-- Return based on inventory system
if Config.Inventory == 'ox_inventory' then
    return OxItems
else
    return QBItems
end

--[[
    USEABLE ITEM HANDLERS (Add to qb-core/server/main.lua or qb-smallresources)
    
    QBCore.Functions.CreateUseableItem("joint", function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if Player.Functions.RemoveItem(item.name, 1) then
            TriggerClientEvent("ez_weedshop:client:UseJoint", source)
        end
    end)

    QBCore.Functions.CreateUseableItem("bong", function(source, item)
        TriggerClientEvent("ez_weedshop:client:UseBong", source)
    end)

    QBCore.Functions.CreateUseableItem("vape_cartridge", function(source, item)
        local Player = QBCore.Functions.GetPlayer(source)
        if Player.Functions.RemoveItem(item.name, 1) then
            TriggerClientEvent("ez_weedshop:client:UseVape", source)
        end
    end)
]]

--[[
    IMAGE REQUIREMENTS:
    Place item images in your inventory's images folder:
    - qb-inventory/html/images/ (for QB-Core)
    - ox_inventory/web/images/ (for ox_inventory)
    
    Required images:
    - weed_wet.png
    - weed_dried.png
    - weed_baggy.png
    - joint.png
    - weed_brick.png
    - bong.png
    - vape.png
    - vape_cartridge.png
    - grinder.png
    - rolling_paper.png
    - lighter.png
    - empty_weed_bag.png
]]
