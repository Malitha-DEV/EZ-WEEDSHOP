Config = {}

-- Framework Selection (auto-detect or manual)
Config.Framework = 'auto' -- 'auto', 'qb-core', 'qbx_core', 'esx'
Config.Inventory = 'ox_inventory' -- 'ox_inventory', 'qb-inventory', 'ps-inventory'
Config.Target = 'ox_target' -- 'ox_target', 'qb-target'

-- General Settings
Config.UseBlips = true -- Show blips on map
Config.UseTarget = true -- Use targeting system (ox_target/qb-target)
Config.Debug = false -- Enable debug prints

-- Shop Settings
Config.Shops = {
    {
        name = "Green Dream Dispensary",
        coords = vector3(378.12, -828.45, 29.3), -- Default location near Strawberry Ave
        blip = {
            sprite = 469,
            color = 2,
            scale = 0.8,
            label = "Weed Shop"
        },
        ped = {
            model = 'a_m_y_hipster_01',
            coords = vector4(378.12, -828.45, 28.3, 90.0),
            scenario = 'WORLD_HUMAN_SMOKING_POT'
        },
        items = { -- Items available for purchase
            {item = 'rolling_paper', price = 10, label = 'Rolling Paper'},
            {item = 'lighter', price = 5, label = 'Lighter'},
            {item = 'empty_weed_bag', price = 2, label = 'Empty Bag'},
            {item = 'bong', price = 500, label = 'Glass Bong'},
            {item = 'vape_pen', price = 300, label = 'Vape Pen'},
            {item = 'grinder', price = 50, label = 'Herb Grinder'},
        }
    }
}

-- Job Settings
Config.JobName = 'weedshop' -- Job name for the weed shop business

-- Duty System
Config.DutySystem = {
    enabled = true, -- Enable duty system (employees must clock in/out)
    location = vector3(377.0, -826.0, 29.3), -- Duty toggle location
    blip = {
        sprite = 280,
        color = 2,
        scale = 0.6,
        label = "Clock In/Out"
    },
    offDutyBlipColor = 40, -- Blip color when off duty
    onDutyBlipColor = 2, -- Blip color when on duty
    requireDutyForActions = true, -- Require on-duty to use storage, registers, etc.
}

-- NPC Employee Settings
Config.NPCEmployee = {
    enabled = true, -- Enable NPC employee system
    onlyWhenNoEmployees = true, -- NPC will only serve when no real employees are online
    jobName = 'weedshop', -- Job name for employees (change to your weed shop job name)
    minEmployeeGrade = 0, -- Minimum grade required to count as employee
    
    npc = {
        model = 'a_f_y_hippie_01', -- NPC model
        coords = vector4(376.5, -828.45, 28.3, 270.0), -- Position and heading
        scenario = 'WORLD_HUMAN_STAND_IMPATIENT' -- Animation/scenario for NPC
    },
    
    -- Items available for purchase from NPC (from company stock)
    items = {
        {item = 'joint', price = 50, label = 'Pre-Rolled Joint'},
        {item = 'weed_bag', price = 100, label = 'Weed Bag'},
        {item = 'joint_sativa', price = 60, label = 'Sativa Joint'},
        {item = 'joint_indica', price = 60, label = 'Indica Joint'},
        {item = 'joint_hybrid', price = 60, label = 'Hybrid Joint'},
        {item = 'weed_brownie', price = 150, label = 'Special Brownie'},
        {item = 'weed_cookie', price = 120, label = 'Special Cookie'},
    },
    
    messages = {
        noEmployees = "Hi! Our employees are off duty. I can help you with purchases from our stock.",
        employeesOnline = "Sorry, please speak with our employee on duty.",
        noStock = "Sorry, we don't have that item in stock right now.",
        purchaseSuccess = "Thank you for your purchase!",
        notEnoughMoney = "You don't have enough money for that."
    }
}

-- Locker Room System
Config.LockerRoom = {
    enabled = true,
    location = vector3(375.0, -827.0, 29.3),
    animation = {
        dict = "clothingtie",
        anim = "try_tie_neutral_a",
        flags = 49,
        duration = 3000
    },
    clothing = {
        -- Grade 0: Employee
        [0] = {
            male = {
                ['tshirt_1'] = 15, ['tshirt_2'] = 0,
                ['torso_1'] = 10, ['torso_2'] = 0,
                ['arms'] = 11,
                ['pants_1'] = 12, ['pants_2'] = 0,
                ['shoes_1'] = 12, ['shoes_2'] = 0
            },
            female = {
                ['tshirt_1'] = 14, ['tshirt_2'] = 0,
                ['torso_1'] = 9, ['torso_2'] = 0,
                ['arms'] = 9,
                ['pants_1'] = 13, ['pants_2'] = 0,
                ['shoes_1'] = 12, ['shoes_2'] = 0
            }
        },
        -- Grade 1: Manager
        [1] = {
            male = {
                ['tshirt_1'] = 15, ['tshirt_2'] = 0,
                ['torso_1'] = 4, ['torso_2'] = 0,
                ['arms'] = 11,
                ['pants_1'] = 10, ['pants_2'] = 0,
                ['shoes_1'] = 10, ['shoes_2'] = 0
            },
            female = {
                ['tshirt_1'] = 14, ['tshirt_2'] = 0,
                ['torso_1'] = 7, ['torso_2'] = 0,
                ['arms'] = 9,
                ['pants_1'] = 10, ['pants_2'] = 0,
                ['shoes_1'] = 10, ['shoes_2'] = 0
            }
        },
        -- Grade 2+: Boss
        [2] = {
            male = {
                ['tshirt_1'] = 15, ['tshirt_2'] = 0,
                ['torso_1'] = 29, ['torso_2'] = 0,
                ['arms'] = 11,
                ['pants_1'] = 10, ['pants_2'] = 0,
                ['shoes_1'] = 10, ['shoes_2'] = 0
            },
            female = {
                ['tshirt_1'] = 14, ['tshirt_2'] = 0,
                ['torso_1'] = 7, ['torso_2'] = 2,
                ['arms'] = 9,
                ['pants_1'] = 10, ['pants_2'] = 2,
                ['shoes_1'] = 10, ['shoes_2'] = 0
            }
        }
    }
}

-- Boss Menu System
Config.BossMenu = {
    enabled = true,
    location = vector3(379.0, -829.0, 29.3),
    minGrade = 2, -- Minimum grade to access boss menu
    nearbyDistance = 50.0, -- Distance to show nearby players for hiring
    disableDistanceCheck = false, -- Set true to show all online players
    
    society = {
        account = 'society_weedshop', -- Society account name
        enableMoney = true, -- Enable society money management
        enableLaundering = false, -- Enable money laundering (convert black to clean)
        launderingFee = 0.15, -- 15% fee for laundering
        launderingTime = 300000, -- 5 minutes to launder
    },
    
    grades = {
        [0] = {name = 'Employee', payment = 50},
        [1] = {name = 'Manager', payment = 75},
        [2] = {name = 'Owner', payment = 100}
    }
}

-- Storage System
Config.Storage = {
    enabled = true,
    
    -- Company Storage
    company = {
        location = vector3(374.0, -830.0, 29.3),
        stashId = 'weedshop_storage',
        slots = 50,
        weight = 100000,
        minGrade = 0, -- All employees can access
        animation = {
            dict = "anim@heists@box_carry@",
            anim = "idle",
            flags = 49,
            duration = 2000
        }
    },
    
    -- Personal Storage (Lockers)
    personal = {
        location = vector3(373.0, -828.0, 29.3),
        stashId = 'weedshop_personal_', -- Will append player identifier
        slots = 20,
        weight = 50000,
        animation = {
            dict = "anim@heists@box_carry@",
            anim = "idle",
            flags = 49,
            duration = 2000
        }
    }
}

-- Supply Shop System
Config.SupplyShop = {
    enabled = true,
    location = vector3(380.0, -827.0, 29.3),
    minGrade = 1, -- Managers and above can order supplies
    
    items = {
        -- Supplies
        {item = 'rolling_paper', price = 5, label = 'Rolling Paper (Wholesale)', amount = 10},
        {item = 'empty_weed_bag', price = 10, label = 'Empty Bags (Wholesale)', amount = 20},
        {item = 'lighter', price = 20, label = 'Lighters (Wholesale)', amount = 10},
        {item = 'grinder', price = 200, label = 'Grinders (Wholesale)', amount = 5},
        {item = 'bong', price = 2000, label = 'Bongs (Wholesale)', amount = 3},
        {item = 'vape_pen', price = 1200, label = 'Vape Pens (Wholesale)', amount = 5},
        -- Business Items
        {item = 'cash_register', price = 500, label = 'Cash Register'},
        {item = 'storage_crate', price = 250, label = 'Storage Crate'},
        {item = 'display_case', price = 400, label = 'Display Case'},
    },
    
    paymentAccount = 'society', -- 'society' or 'cash'
}

-- Cash Register System
Config.CashRegister = {
    enabled = true,
    minGrade = 0, -- All employees can use registers
    
    registers = {
        {
            id = 'register_1',
            label = 'Register #1',
            location = vector3(378.5, -825.0, 29.3),
            heading = 180.0
        },
        {
            id = 'register_2',
            label = 'Register #2',
            location = vector3(376.5, -825.0, 29.3),
            heading = 180.0
        }
    },
    
    sounds = {
        enabled = true,
        openRegister = 'register_open', -- Sound file name
        closeRegister = 'register_close',
        payment = 'register_cha_ching',
        error = 'register_error'
    },
    
    ui = {
        theme = 'green', -- 'green', 'blue', 'purple', 'red'
        position = 'right' -- 'left', 'center', 'right'
    },
    
    acceptedItems = { -- Items that can be sold through register
        -- Consumables
        {item = 'joint', price = 50},
        {item = 'joint_sativa', price = 60},
        {item = 'joint_indica', price = 60},
        {item = 'joint_hybrid', price = 60},
        {item = 'weed_bag', price = 100},
        {item = 'weed_brownie', price = 150},
        {item = 'weed_cookie', price = 120},
        {item = 'bong', price = 500},
        {item = 'vape_cartridge', price = 80},
        -- Supplies
        {item = 'rolling_paper', price = 10},
        {item = 'lighter', price = 5},
        {item = 'grinder', price = 50},
    }
}

-- Employee Sink System
Config.EmployeeSink = {
    enabled = true,
    location = vector3(372.0, -826.0, 29.3),
    minGrade = 0,
    
    animation = {
        dict = "timetable@maid@cleaning_surface@base",
        anim = "base",
        flags = 49,
        duration = 5000
    },
    
    cleanableItems = {
        {dirty = 'dirty_bowl', clean = 'bowl', label = 'Dirty Bowl'},
        {dirty = 'dirty_glass', clean = 'glass', label = 'Dirty Glass'},
        {dirty = 'dirty_plate', clean = 'plate', label = 'Dirty Plate'},
        {dirty = 'dirty_cup', clean = 'cup', label = 'Dirty Cup'},
        {dirty = 'dirty_bong', clean = 'bong', label = 'Dirty Bong'}
    }
}

-- Discord Logging System
Config.DiscordLogs = {
    enabled = true,
    webhook = 'YOUR_DISCORD_WEBHOOK_URL_HERE',
    botName = 'EZ WeedShop',
    botAvatar = 'https://i.imgur.com/your-logo.png',
    
    colors = {
        shop = 65280, -- Green
        delivery = 16776960, -- Yellow
        register = 32768, -- Dark Green
        crafting = 16744192, -- Orange
        mission = 8421631, -- Purple
        police = 16711680, -- Red
        money = 16766720, -- Gold
        npc_employee = 5814783, -- Blue
        hire = 5763719, -- Aqua
        fire = 15158332, -- Red-Orange
        duty = 3447003, -- Blue
        storage = 10181046, -- Purple-Grey
        laundering = 15844367 -- Pink-Red
    },
    
    logs = {
        shopPurchase = true,
        npcEmployeeSale = true,
        delivery = true,
        cashRegister = true,
        crafting = true,
        mission = true,
        policeAlert = true,
        moneyThrow = true,
        hiring = true,
        firing = true,
        promotion = true,
        demotion = true,
        dutyToggle = true,
        societyDeposit = true,
        societyWithdraw = true,
        laundering = true,
        storage = true
    }
}

-- Weed Picking Locations
Config.WeedFields = {
    {
        coords = vector3(2224.19, 5577.0, 53.85), -- Grapeseed area
        radius = 50.0,
        blip = {
            sprite = 496,
            color = 2,
            scale = 0.7,
            label = "Weed Field"
        },
        plants = {
            {coords = vector3(2224.19, 5577.0, 53.85)},
            {coords = vector3(2220.45, 5576.23, 53.75)},
            {coords = vector3(2228.67, 5578.89, 53.95)},
            {coords = vector3(2225.12, 5580.34, 54.01)},
            {coords = vector3(2221.78, 5582.56, 54.15)},
            {coords = vector3(2230.23, 5574.67, 53.68)},
            {coords = vector3(2226.89, 5572.12, 53.55)},
            {coords = vector3(2233.45, 5580.78, 54.23)},
        },
        item = 'wet_weed',
        amount = {min = 1, max = 3},
        time = 5000, -- Time to pick in ms
        cooldown = 300000 -- 5 minutes cooldown per plant
    }
}

-- Processing Settings
Config.Processing = {
    location = vector3(2332.12, 2570.45, 46.68), -- Sandy Shores
    blip = {
        sprite = 496,
        color = 5,
        scale = 0.7,
        label = "Weed Processing"
    },
    ped = {
        model = 'a_m_m_hillbilly_02',
        coords = vector4(2332.12, 2570.45, 45.68, 180.0),
        scenario = 'WORLD_HUMAN_CLIPBOARD'
    }
}

-- Crafting Recipes
Config.Crafting = {
    {
        result = 'dried_weed',
        label = 'Dry Wet Weed',
        requires = {
            {item = 'wet_weed', amount = 1}
        },
        time = 10000, -- 10 seconds
        xp = 5 -- Optional: if you have XP system
    },
    {
        result = 'weed_bag',
        label = 'Package Weed',
        requires = {
            {item = 'dried_weed', amount = 1},
            {item = 'empty_weed_bag', amount = 1}
        },
        time = 5000,
        xp = 10
    },
    {
        result = 'joint',
        label = 'Roll Joint',
        requires = {
            {item = 'dried_weed', amount = 1},
            {item = 'rolling_paper', amount = 1}
        },
        time = 8000,
        xp = 8
    },
    {
        result = 'weed_brick',
        label = 'Create Weed Brick',
        requires = {
            {item = 'weed_bag', amount = 10}
        },
        time = 15000,
        xp = 50
    },
    {
        result = 'vape_cartridge',
        label = 'Fill Vape Cartridge',
        requires = {
            {item = 'dried_weed', amount = 3},
            {item = 'vape_pen', amount = 1}
        },
        time = 12000,
        xp = 20
    },
    -- Strain-Specific Joints
    {
        result = 'joint_sativa',
        label = 'Roll Sativa Joint',
        requires = {
            {item = 'sativa_bud', amount = 1},
            {item = 'rolling_paper', amount = 1}
        },
        time = 8000,
        xp = 10
    },
    {
        result = 'joint_indica',
        label = 'Roll Indica Joint',
        requires = {
            {item = 'indica_bud', amount = 1},
            {item = 'rolling_paper', amount = 1}
        },
        time = 8000,
        xp = 10
    },
    {
        result = 'joint_hybrid',
        label = 'Roll Hybrid Joint',
        requires = {
            {item = 'hybrid_bud', amount = 1},
            {item = 'rolling_paper', amount = 1}
        },
        time = 8000,
        xp = 10
    },
    -- Blunts
    {
        result = 'blunt_wrap',
        label = 'Roll Blunt',
        requires = {
            {item = 'dried_weed', amount = 2},
            {item = 'rolling_paper', amount = 2}
        },
        time = 10000,
        xp = 15
    },
    -- Pre-Rolls
    {
        result = 'preroll_pack',
        label = 'Package Pre-Roll Pack',
        requires = {
            {item = 'joint', amount = 5},
            {item = 'packaging_tube', amount = 1}
        },
        time = 15000,
        xp = 25
    },
    -- Edibles
    {
        result = 'weed_brownie',
        label = 'Bake Weed Brownie',
        requires = {
            {item = 'cannabutter', amount = 1},
            {item = 'dried_weed', amount = 2}
        },
        time = 30000,
        xp = 30
    },
    {
        result = 'weed_cookie',
        label = 'Bake Weed Cookie',
        requires = {
            {item = 'cannabutter', amount = 1},
            {item = 'dried_weed', amount = 1}
        },
        time = 25000,
        xp = 25
    },
    {
        result = 'cannabutter',
        label = 'Make Cannabutter',
        requires = {
            {item = 'dried_weed', amount = 3}
        },
        time = 45000,
        xp = 40
    },
    -- Concentrates
    {
        result = 'weed_shatter',
        label = 'Extract Shatter',
        requires = {
            {item = 'dried_weed', amount = 5}
        },
        time = 60000,
        xp = 50
    },
    {
        result = 'weed_wax',
        label = 'Extract Wax',
        requires = {
            {item = 'dried_weed', amount = 4}
        },
        time = 50000,
        xp = 45
    },
    {
        result = 'hash',
        label = 'Make Hash',
        requires = {
            {item = 'dried_weed', amount = 3}
        },
        time = 40000,
        xp = 35
    },
    -- Oils
    {
        result = 'cannabis_oil',
        label = 'Extract Cannabis Oil',
        requires = {
            {item = 'dried_weed', amount = 5}
        },
        time = 60000,
        xp = 50
    },
    {
        result = 'cbd_oil',
        label = 'Extract CBD Oil',
        requires = {
            {item = 'cbd_hemp', amount = 5}
        },
        time = 60000,
        xp = 50
    },
    -- Drinks
    {
        result = 'cannabis_tea',
        label = 'Brew Cannabis Tea',
        requires = {
            {item = 'dried_weed', amount = 1}
        },
        time = 20000,
        xp = 20
    },
    {
        result = 'thc_soda',
        label = 'Mix THC Soda',
        requires = {
            {item = 'cannabis_oil', amount = 1}
        },
        time = 15000,
        xp = 25
    },
    -- Packaged Products
    {
        result = 'packaged_eighth',
        label = 'Package Eighth (3.5g)',
        requires = {
            {item = 'dried_weed', amount = 4},
            {item = 'smell_proof_bag', amount = 1}
        },
        time = 10000,
        xp = 15
    },
    {
        result = 'packaged_quarter',
        label = 'Package Quarter (7g)',
        requires = {
            {item = 'dried_weed', amount = 7},
            {item = 'smell_proof_bag', amount = 1}
        },
        time = 12000,
        xp = 20
    },
    {
        result = 'packaged_ounce',
        label = 'Package Ounce (28g)',
        requires = {
            {item = 'dried_weed', amount = 28},
            {item = 'glass_jar', amount = 1}
        },
        time = 20000,
        xp = 40
    }
}

-- Player to Player Selling
Config.Selling = {
    enabled = true,
    policeRequired = 0, -- Minimum police online to sell
    zones = {
        {
            name = "Grove Street",
            coords = vector3(111.56, -1960.89, 20.75),
            radius = 100.0,
            payment = {min = 50, max = 150}, -- Random payment per item
            cooldown = 120000 -- 2 minutes between sells in this zone
        },
        {
            name = "Beach Side",
            coords = vector3(-1463.12, -1023.45, 7.56),
            radius = 80.0,
            payment = {min = 80, max = 200},
            cooldown = 120000
        }
    },
    items = { -- Items that can be sold to NPCs/players
        {item = 'weed_bag', price = {min = 100, max = 150}},
        {item = 'joint', price = {min = 50, max = 80}},
        {item = 'weed_brick', price = {min = 1200, max = 1500}},
    },
    callPoliceChance = 15, -- 15% chance to alert police
    rejectChance = 30, -- 30% chance NPC rejects the sale
}

-- Usage Effects (All Useable Items)
Config.Effects = {
    -- LEGACY ITEMS
    joint = {
        duration = 60000, -- 60 seconds
        healthRegen = 5, -- Heal 5 HP
        armorRegen = 0,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 20
    },
    bong = {
        duration = 120000, -- 2 minutes
        healthRegen = 10,
        armorRegen = 5,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 40
    },
    vape_cartridge = {
        duration = 90000, -- 1.5 minutes
        healthRegen = 8,
        armorRegen = 3,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 30
    },

    -- STRAIN-SPECIFIC JOINTS
    joint_sativa = {
        duration = 60000,
        healthRegen = 8,
        armorRegen = 2,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@quick', -- Faster walk
        removeStress = 25,
        speedBoost = 1.05, -- 5% speed increase
        staminaBoost = true -- Less stamina drain
    },
    joint_indica = {
        duration = 90000, -- Longer duration
        healthRegen = 12,
        armorRegen = 8,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@drunk@slightlydrunk', -- Relaxed walk
        removeStress = 40,
        damageReduction = 0.9 -- Take 10% less damage
    },
    joint_hybrid = {
        duration = 75000,
        healthRegen = 10,
        armorRegen = 5,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 30,
        balanced = true -- Balanced effects
    },
    joint_cbd = {
        duration = 120000, -- Longer, no psychoactive
        healthRegen = 15,
        armorRegen = 10,
        screenEffect = nil, -- No screen effect
        walkStyle = nil, -- No walk change
        removeStress = 50,
        medicalEffect = true -- Pure medical benefits
    },
    joint_king = {
        duration = 120000, -- Double duration
        healthRegen = 15,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 35,
        strong = true
    },
    blunt = {
        duration = 150000, -- 2.5 minutes, stronger
        healthRegen = 18,
        armorRegen = 12,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@drunk@moderatedrunk',
        removeStress = 45,
        veryStrong = true
    },

    -- VAPE PRODUCTS
    vape_cart = {
        duration = 90000,
        healthRegen = 8,
        armorRegen = 3,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 30,
        discreet = true
    },

    -- EDIBLES (Longer duration, delayed onset)
    weed_brownie = {
        duration = 300000, -- 5 minutes
        healthRegen = 25,
        armorRegen = 15,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 60,
        delayed = 10000, -- 10 second delay before effects
        foodValue = 20 -- Also fills hunger
    },
    weed_cookie = {
        duration = 240000, -- 4 minutes
        healthRegen = 20,
        armorRegen = 12,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 50,
        delayed = 8000,
        foodValue = 15
    },
    weed_muffin = {
        duration = 240000,
        healthRegen = 20,
        armorRegen = 10,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 50,
        delayed = 8000,
        foodValue = 18
    },
    weed_gummy = {
        duration = 180000, -- 3 minutes
        healthRegen = 15,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 40,
        delayed = 5000,
        foodValue = 5
    },
    weed_lollipop = {
        duration = 120000, -- 2 minutes
        healthRegen = 10,
        armorRegen = 5,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 30,
        delayed = 3000,
        foodValue = 5
    },
    weed_choco = {
        duration = 300000, -- 5 minutes
        healthRegen = 30,
        armorRegen = 18,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 65,
        delayed = 10000,
        foodValue = 25,
        premium = true
    },
    weed_icecream = {
        duration = 240000,
        healthRegen = 22,
        armorRegen = 12,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 55,
        delayed = 8000,
        foodValue = 20,
        thirstValue = 15 -- Also quenches thirst
    },
    cbd_cookie = {
        duration = 300000, -- Long medical effect
        healthRegen = 35,
        armorRegen = 20,
        screenEffect = nil, -- No psychoactive effect
        walkStyle = nil,
        removeStress = 80,
        delayed = 10000,
        foodValue = 15,
        medicalEffect = true
    },
    weed_candy = {
        duration = 90000,
        healthRegen = 8,
        armorRegen = 4,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 25,
        delayed = 3000,
        foodValue = 3
    },
    weed_popcorn = {
        duration = 180000,
        healthRegen = 15,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 40,
        delayed = 5000,
        foodValue = 12
    },
    weed_chips = {
        duration = 180000,
        healthRegen = 15,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 40,
        delayed = 5000,
        foodValue = 15
    },
    weed_gummy_strong = {
        duration = 360000, -- 6 minutes, very strong
        healthRegen = 40,
        armorRegen = 25,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@drunk@moderatedrunk',
        removeStress = 80,
        delayed = 15000,
        foodValue = 5,
        veryStrong = true
    },

    -- DRINKS (Faster onset, hydration bonus)
    weed_tea = {
        duration = 240000,
        healthRegen = 20,
        armorRegen = 10,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 60,
        delayed = 3000,
        thirstValue = 30,
        calming = true
    },
    weed_coffee = {
        duration = 180000,
        healthRegen = 15,
        armorRegen = 5,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@quick',
        removeStress = 35,
        delayed = 2000,
        thirstValue = 25,
        speedBoost = 1.08, -- 8% speed boost
        energized = true
    },
    weed_juice = {
        duration = 200000,
        healthRegen = 18,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 45,
        delayed = 3000,
        thirstValue = 40,
        healthy = true
    },
    weed_smoothie = {
        duration = 220000,
        healthRegen = 22,
        armorRegen = 10,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 50,
        delayed = 3000,
        thirstValue = 35,
        foodValue = 10
    },
    weed_energy = {
        duration = 180000,
        healthRegen = 12,
        armorRegen = 5,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@quick',
        removeStress = 30,
        delayed = 1000, -- Fast acting
        thirstValue = 30,
        speedBoost = 1.12, -- 12% speed boost
        staminaBoost = true,
        energized = true
    },
    weed_syrup = {
        duration = 300000, -- 5 minutes, concentrated
        healthRegen = 35,
        armorRegen = 20,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 70,
        delayed = 5000,
        concentrated = true
    },

    -- MEDICAL OILS & EXTRACTS
    cbd_oil = {
        duration = 360000, -- 6 minutes, pure medical
        healthRegen = 50,
        armorRegen = 30,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 90,
        delayed = 15000,
        medicalEffect = true,
        painRelief = true
    },
    thc_oil = {
        duration = 300000, -- 5 minutes
        healthRegen = 40,
        armorRegen = 25,
        screenEffect = 'DrugsTrevorClownsFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 75,
        delayed = 12000,
        strong = true
    },
    weed_lotion = {
        duration = 180000,
        healthRegen = 25,
        armorRegen = 15,
        screenEffect = nil, -- Topical, no psychoactive
        walkStyle = nil,
        removeStress = 40,
        delayed = 5000,
        topical = true,
        painRelief = true
    },
    cbd_balm = {
        duration = 240000,
        healthRegen = 30,
        armorRegen = 20,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 50,
        delayed = 5000,
        topical = true,
        painRelief = true,
        medicalEffect = true
    },
    weed_capsule = {
        duration = 300000,
        healthRegen = 35,
        armorRegen = 20,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 65,
        delayed = 20000, -- Slow onset
        medicalDose = true
    },
    cbd_capsule = {
        duration = 360000,
        healthRegen = 45,
        armorRegen = 30,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 85,
        delayed = 20000,
        medicalEffect = true,
        medicalDose = true
    },
    weed_tincture = {
        duration = 240000,
        healthRegen = 30,
        armorRegen = 18,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 60,
        delayed = 5000, -- Fast acting
        sublingual = true
    },
    weed_spray = {
        duration = 180000,
        healthRegen = 20,
        armorRegen = 12,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 45,
        delayed = 3000, -- Very fast acting
        quickRelief = true
    },
    weed_drops = {
        duration = 240000,
        healthRegen = 28,
        armorRegen = 16,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 55,
        delayed = 5000,
        precise = true
    },
    weed_inhaler = {
        duration = 120000,
        healthRegen = 15,
        armorRegen = 8,
        screenEffect = 'DrugsMichaelAliensFight',
        walkStyle = 'move_m@hipster@a',
        removeStress = 40,
        delayed = 1000, -- Instant acting
        medicalEffect = true,
        instantRelief = true
    },

    -- CULTIVATION/UTILITY ITEMS (No psychoactive effects)
    watering_can = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        utility = true
    },
    disp_license = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        document = true
    },
    disp_badge = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        document = true
    },
    disp_catalog = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        document = true
    },
    disp_cleaner = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        utility = true
    },
    disp_uniform = {
        duration = 0,
        healthRegen = 0,
        armorRegen = 0,
        screenEffect = nil,
        walkStyle = nil,
        removeStress = 0,
        clothing = true
    }
}

-- Notifications
Config.Notifications = {
    notEnoughMoney = "You don't have enough money!",
    purchaseSuccess = "You purchased %s for $%s",
    notEnoughItems = "You don't have the required items!",
    craftSuccess = "You successfully crafted %s",
    pickingWeed = "Picking weed...",
    weedPicked = "You picked some weed!",
    plantCooldown = "This plant was recently picked",
    soldSuccess = "You sold %s for $%s",
    buyerRejected = "The buyer rejected your offer",
    policeAlerted = "Someone reported suspicious activity!",
    notInZone = "You're not in a selling zone",
    alreadyUsing = "You're already under the influence",
    noSellZone = "You can't sell here right now"
}

-- Police Alert Settings
Config.PoliceAlert = {
    enabled = true,
    dispatch = 'ps-dispatch', -- 'ps-dispatch', 'cd_dispatch', 'custom', nil
    job = 'police', -- Police job name
    minPolice = 0
}

-- Animation Settings
Config.Animations = {
    picking = {
        dict = "amb@prop_human_bum_bin@idle_b",
        anim = "idle_d",
        flags = 1
    },
    crafting = {
        dict = "mini@repair",
        anim = "fixing_a_player",
        flags = 1
    },
    selling = {
        dict = "mp_common",
        anim = "givetake1_a",
        flags = 0
    },
    bong = {
        dict = "anim@safehouse@bong",
        anim = "bong_stage3",
        flags = 49
    },
    vape = {
        dict = "mp_player_int_uppersmoke",
        anim = "mp_player_int_smoke",
        flags = 49
    }
}

-- Language/Locale
Config.Locale = {
    shop_menu = "Weed Shop",
    shop_subtitle = "Browse our selection",
    craft_menu = "Craft Items",
    craft_subtitle = "Process your materials",
    view_items = "View Items",
    craft_items = "Craft Items",
    close = "Close",
    buy = "Buy",
    craft = "Craft",
    price = "Price: $%s",
    required = "Required: %sx %s",
}
