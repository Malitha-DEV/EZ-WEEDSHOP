# EZ WeedShop - Advanced Cannabis Business System for FiveM# EZ WeedShop - Advanced Cannabis System for FiveM



![License](https://img.shields.io/badge/license-MIT-blue.svg)![License](https://img.shields.io/badge/license-MIT-blue.svg)

![FiveM](https://img.shields.io/badge/FiveM-Ready-green.svg)![FiveM](https://img.shields.io/badge/FiveM-Ready-green.svg)

![Version](https://img.shields.io/badge/version-2.0.0-orange.svg)![Version](https://img.shields.io/badge/version-1.0.0-orange.svg)



A complete cannabis dispensary management system for FiveM featuring weed cultivation, processing, business management, employee systems, and 80+ consumable items with realistic effects.A comprehensive cannabis shop script for FiveM featuring weed picking, crafting system, player-to-player selling, and consumable items with effects (bong, vape, joints).



---## ✨ Features



## 🌟 Features Overview- 🏪 **Weed Shop System** - Buy supplies and equipment from NPCs

- 🤖 **NPC Employee System** - Automated NPC that serves customers from company stock (optional: only when no employees working)

### 🏪 Shop & Business- 🌿 **Weed Picking** - Pick cannabis from designated field locations

- **Weed Shop System** - Fully functional dispensary with NPC vendors- ⚗️ **Crafting System** - Process and craft various cannabis products

- **NPC Employee** - Automated staff that serves customers from company stock- 💰 **Player Selling** - Sell products to NPCs in designated zones

- **Duty System** - Clock in/out with duty-based permissions- 🚬 **Consumable Items** - Use joints, bongs, and vapes with visual effects

- **Supply Shop** - Wholesale ordering for business inventory- 🍫 **80+ Items** - Complete cannabis dispensary item list (edibles, oils, seeds, etc.)

- ⚡ **Advanced Effects System** - Health/armor regen, speed boosts, damage reduction, delayed onset

### 👔 Management Systems- 🎭 **Multiple Effect Types** - Screen effects, walk styles, stamina boosts, hunger/thirst

- **Boss Menu** - Complete business management interface- 🔄 **Multi-Framework Support** - Compatible with QB-Core, QBox, and ESX

  - Society money management (deposit/withdraw/launder)- 🎯 **Target System** - Works with ox_target and qb-target

  - Employee management (hire/fire/promote/demote)- 📦 **Inventory Support** - Compatible with ox_inventory, qb-inventory, and ps-inventory

  - Distance-based hiring or show all players- 👮 **Police Integration** - Configurable police alerts and requirements

- **Locker Room** - Grade-based uniforms with smooth animations- 🎨 **Fully Configurable** - Extensive config file for customization

- **Cash Registers** - Multiple registers with custom UI and sound effects

- **Storage** - Company and personal storage with animations## 📋 Requirements



### 🌿 Operations- [ox_lib](https://github.com/overextended/ox_lib) - Required for UI and utilities

- **Weed Picking** - Harvest cannabis from field locations with cooldowns- [ox_target](https://github.com/overextended/ox_target) or [qb-target](https://github.com/qbcore-framework/qb-target) - For interaction system

- **Processing** - Dry and prepare raw materials- [ox_inventory](https://github.com/overextended/ox_inventory) or [qb-inventory](https://github.com/qbcore-framework/qb-inventory) - For inventory management

- **Crafting System** - 30+ recipes for joints, edibles, concentrates, oils- [qb-core](https://github.com/qbcore-framework/qb-core) or [qbx_core](https://github.com/Qbox-project/qbx_core) or [es_extended](https://github.com/esx-framework/esx-core) - Framework

- **Player Selling** - Sell products to NPCs in designated zones- [oxmysql](https://github.com/overextended/oxmysql) - For database operations (optional)



### 💊 Items & Effects## 📥 Installation

- **80+ Items** - Complete dispensary catalog

- **Advanced Effects** - Health/armor regen, speed boosts, damage reduction### 1. Download and Extract

- **Realistic Mechanics** - Delayed onset for edibles, screen effects, walk stylesExtract the `ez_weedshop` folder to your server's `resources` directory.

- **Multiple Categories** - Smoking, edibles, drinks, medical, cultivation

### 2. Add Items to Your Inventory

### 🔧 Technical

- **Multi-Framework** - QB-Core, QBX, and ESX supportThe script includes **80+ cannabis-related items** organized in categories:

- **Flexible Inventory** - ox_inventory, qb-inventory, ps-inventory- 🪴 **Cultivation Supplies** (10): Seeds, fertilizers, grow equipment

- **Target Systems** - ox_target and qb-target compatible- 🌱 **Raw & Processed Cannabis** (12): Buds, dried weed, different strains

- **Discord Logging** - Comprehensive webhook logging for all actions- 🚬 **Pre-Rolled & Smoking** (15): Joints, blunts, vapes, accessories

- **Police Integration** - Configurable alerts with dispatch support- 🍫 **Edibles & Drinks** (18): Brownies, cookies, drinks, gummies

- 💧 **Oils & Medical** (10): CBD oil, THC oil, capsules, tinctures

---- 🧾 **Packaging & Store Items** (15): Jars, labels, scales, RP items



## 📋 Requirements**See `ITEMS_LIST.md` for the complete item catalog with details.**



### Required#### For QB-Core/QBox:

- [ox_lib](https://github.com/overextended/ox_lib) - UI, callbacks, zones, progress barsAdd the items from `shared/items.lua` to your framework's items file:

- [ox_target](https://github.com/overextended/ox_target) or [qb-target](https://github.com/qbcore-framework/qb-target)- QB-Core: `qb-core/shared/items.lua`

- [ox_inventory](https://github.com/overextended/ox_inventory) or qb-inventory or ps-inventory- QBox: `qbx_core/shared/items.lua`

- [oxmysql](https://github.com/overextended/oxmysql) - Database operations

#### For ox_inventory:

### Framework (Choose One)Add the items to `ox_inventory/data/items.lua`

- [qb-core](https://github.com/qbcore-framework/qb-core)

- [qbx_core](https://github.com/Qbox-project/qbx_core)See the `shared/items.lua` file for complete item definitions.

- [es_extended](https://github.com/esx-framework/esx-core)

### 3. Add Useable Item Handlers

### Optional

- ps-dispatch or cd_dispatch - Enhanced police alerts#### For QB-Core:

- qb-clothing - For uniform systemAdd to `qb-core/server/main.lua` or `qb-smallresources/server/consumables.lua`:



---```lua

QBCore.Functions.CreateUseableItem("joint", function(source, item)

## 📥 Installation    local Player = QBCore.Functions.GetPlayer(source)

    if Player.Functions.RemoveItem(item.name, 1) then

### 1. Download and Extract        TriggerClientEvent("ez_weedshop:client:UseJoint", source)

```bash    end

# Extract to your resources folderend)

resources/

  └── ez_weedshop/QBCore.Functions.CreateUseableItem("bong", function(source, item)

```    TriggerClientEvent("ez_weedshop:client:UseBong", source)

end)

### 2. Database Setup

```bashQBCore.Functions.CreateUseableItem("vape_cartridge", function(source, item)

# Import the SQL file    local Player = QBCore.Functions.GetPlayer(source)

mysql -u username -p database_name < database.sql    if Player.Functions.RemoveItem(item.name, 1) then

```        TriggerClientEvent("ez_weedshop:client:UseVape", source)

    end

Or manually run in your database management tool:end)

- Creates society money table```

- Creates transaction logs

- Creates employee logs#### For ox_inventory:

- Creates optional statistics tablesThe items already include client exports in the item definitions. No additional setup needed.



### 3. Add Items to Inventory### 4. Add Item Images

Place the item images in your inventory's images folder:

#### For QB-Core/QBX:- QB-Inventory: `qb-inventory/html/images/`

Add items from `shared/items.lua` to:- ox_inventory: `ox_inventory/web/images/`

- QB-Core: `qb-core/shared/items.lua`

- QBX: `qbx_core/shared/items.lua`Required images:

- weed_wet.png

#### For ox_inventory:- weed_dried.png

Add items to `ox_inventory/data/items.lua`- weed_baggy.png

- joint.png

**80+ Items Included:**- weed_brick.png

- 🪴 Cultivation (10): Seeds, fertilizer, grow equipment- bong.png

- 🌱 Cannabis (12): Wet, dried, strains (Sativa/Indica/Hybrid)- vape.png

- 🚬 Smoking (15): Joints, blunts, bongs, vapes- vape_cartridge.png

- 🍫 Edibles (18): Brownies, cookies, gummies, chocolates- grinder.png

- 💧 Medical (10): CBD/THC oils, capsules, tinctures- rolling_paper.png

- 🧾 Business (15): Jars, scales, labels, uniforms- lighter.png

- empty_weed_bag.png

### 4. Register Stashes (ox_inventory)

### 5. Start the Resource

Add to your server script:Add to your `server.cfg`:

```lua

-- Company stock for NPC employee```cfg

exports.ox_inventory:RegisterStash('weedshop_stock', 'Company Stock', 50, 100000, false)ensure ox_lib

ensure ox_target

-- Company storageensure ox_inventory

exports.ox_inventory:RegisterStash('weedshop_storage', 'Company Storage', 50, 100000, false)ensure ez_weedshop

```

-- Personal storage (created per player automatically)

-- Format: 'weedshop_personal_IDENTIFIER'## ⚙️ Configuration

```

### Framework Settings

### 5. Create Job (If Not Exists)```lua

Config.Framework = 'auto' -- 'auto', 'qb-core', 'qbx_core', 'esx'

#### QB-Core/QBX:Config.Inventory = 'ox_inventory' -- 'ox_inventory', 'qb-inventory', 'ps-inventory'

Add to `shared/jobs.lua`:Config.Target = 'ox_target' -- 'ox_target', 'qb-target'

```lua```

['weedshop'] = {

    label = 'Weed Shop',### Shop Locations

    defaultDuty = true,Configure shop locations in `config.lua`:

    grades = {```lua

        ['0'] = { name = 'Employee', payment = 50 },Config.Shops = {

        ['1'] = { name = 'Manager', payment = 75 },    {

        ['2'] = { name = 'Owner', payment = 100 },        name = "Green Dream Dispensary",

    },        coords = vector3(378.12, -828.45, 29.3),

}        blip = { sprite = 469, color = 2, scale = 0.8, label = "Weed Shop" },

```        items = {...}

    }

#### ESX:}

```sql```

INSERT INTO `jobs` (name, label) VALUES ('weedshop', 'Weed Shop');

INSERT INTO `job_grades` (job_name, grade, name, salary) VALUES### Weed Fields

    ('weedshop', 0, 'Employee', 50),Configure picking locations:

    ('weedshop', 1, 'Manager', 75),```lua

    ('weedshop', 2, 'Owner', 100);Config.WeedFields = {

```    {

        coords = vector3(2224.19, 5577.0, 53.85),

### 6. Configure Discord Webhooks (Optional)        radius = 50.0,

```lua        plants = {...},

-- In config.lua        item = 'wet_weed',

Config.DiscordLogs.enabled = true        amount = {min = 1, max = 3},

Config.DiscordLogs.webhook = 'YOUR_DISCORD_WEBHOOK_URL'        time = 5000,

```        cooldown = 300000

    }

### 7. Add to server.cfg}

```cfg```

ensure ox_lib

ensure ox_target### Crafting Recipes

ensure ox_inventoryCustomize crafting recipes:

ensure ez_weedshop```lua

```Config.Crafting = {

    {

### 8. Restart Server        result = 'dried_weed',

```bash        label = 'Dry Wet Weed',

restart ez_weedshop        requires = {{item = 'wet_weed', amount = 1}},

```        time = 10000

    }

---}

```

## ⚙️ Configuration Guide

### Selling System

### Basic SettingsConfigure player selling zones:

```lua```lua

-- Framework (auto-detect or manual)Config.Selling = {

Config.Framework = 'auto' -- 'qb-core', 'qbx_core', 'esx'    enabled = true,

Config.Inventory = 'ox_inventory'    policeRequired = 0,

Config.Target = 'ox_target'    zones = {...},

    callPoliceChance = 15,

-- Job name    rejectChance = 30

Config.JobName = 'weedshop'}

```

-- Debug mode

Config.Debug = false## 🎮 Usage

```

### Commands

### Shop Locations- `/sellweed` - Start selling weed to NPCs (when in a selling zone)

```lua- `/usejoint` - Use a joint (alternative to item usage)

Config.Shops = {- `/usebong` - Use a bong (alternative to item usage)

    {- `/usevape` - Use a vape (alternative to item usage)

        name = "Green Dream Dispensary",

        coords = vector3(378.12, -828.45, 29.3),### Gameplay Flow

        blip = {sprite = 469, color = 2, scale = 0.8, label = "Weed Shop"},

        ped = {1. **Visit the Weed Shop** - Buy supplies (rolling papers, empty bags, equipment)

            model = 'a_m_y_hipster_01',2. **Pick Weed** - Go to weed fields and harvest wet weed

            coords = vector4(378.12, -828.45, 28.3, 90.0),3. **Process Weed** - Visit the processing location to dry and craft products

            scenario = 'WORLD_HUMAN_SMOKING_POT'4. **Craft Products** - Create joints, weed bags, vape cartridges, etc.

        },5. **Sell Products** - Sell to NPCs in designated zones or use items for effects

        items = { -- Items for sale6. **Use Items** - Smoke joints, use bongs, or vape for relaxation effects

            {item = 'rolling_paper', price = 10, label = 'Rolling Paper'},

            {item = 'lighter', price = 5, label = 'Lighter'},### NPC Employee System

            -- ... more items

        }The NPC Employee allows players to purchase items from company stock:

    }

}**Features:**

```- 🤖 **Automated Service** - NPC serves customers when employees are offline

- 📦 **Stock Management** - Purchases from company inventory (ox_inventory stash)

### NPC Employee- ⚙️ **Configurable** - Choose when NPC serves and what items to sell

```lua- 💼 **Employee Detection** - Only serves when no real employees are working (optional)

Config.NPCEmployee = {

    enabled = true,**Setup:**

    onlyWhenNoEmployees = true, -- Only serve when no staff online1. Configure `Config.NPCEmployee` in `config.lua`

    jobName = 'weedshop',2. Set your weed shop job name

    minEmployeeGrade = 0,3. Register company stock stash (ox_inventory)

    4. Customize items and prices

    npc = {

        model = 'a_f_y_hippie_01',**See `NPC_EMPLOYEE_GUIDE.md` for detailed setup instructions.**

        coords = vector4(376.5, -828.45, 28.3, 270.0),

        scenario = 'WORLD_HUMAN_STAND_IMPATIENT'## 🔧 Exports

    },

    ### Client Exports

    items = { -- Items sold by NPC

        {item = 'joint', price = 50, label = 'Pre-Rolled Joint'},```lua

        {item = 'weed_brownie', price = 150, label = 'Special Brownie'},-- Start selling process

        -- ... more itemsexports['ez_weedshop']:StartSelling()

    }

}-- Check if in selling zone

```local inZone, zone = exports['ez_weedshop']:IsInSellingZone()



### Duty System-- Use items

```luaexports['ez_weedshop']:UseJoint()

Config.DutySystem = {exports['ez_weedshop']:UseBong()

    enabled = true,exports['ez_weedshop']:UseVape()

    location = vector3(377.0, -826.0, 29.3), -- Clock in/out location

    requireDutyForActions = true, -- Must be on duty to use systems-- Check effects

    offDutyBlipColor = 40, -- Gray when off dutylocal isUnder = exports['ez_weedshop']:IsUnderEffect()

    onDutyBlipColor = 2, -- Green when on dutylocal effect = exports['ez_weedshop']:GetCurrentEffect()

}```

```

## 🚓 Police Integration

### Locker Room

```luaThe script includes configurable police alerts:

Config.LockerRoom = {

    enabled = true,```lua

    location = vector3(375.0, -827.0, 29.3),Config.PoliceAlert = {

    clothing = {    enabled = true,

        [0] = { -- Employee uniform    dispatch = 'ps-dispatch', -- 'ps-dispatch', 'cd_dispatch', 'custom', nil

            male = {    job = 'police',

                ['tshirt_1'] = 15, ['torso_1'] = 10, -- ... more    minPolice = 0

            },}

            female = {```

                ['tshirt_1'] = 14, ['torso_1'] = 9, -- ... more

            }Supports:

        },- ps-dispatch

        [1] = { -- Manager uniform- cd_dispatch

            -- ... clothing options- Custom dispatch systems

        },- Basic police notification fallback

        [2] = { -- Boss uniform

            -- ... clothing options## 🎨 Effects System

        }

    }Items provide various temporary effects when consumed:

}

```### 🌟 Effect Types

- **Health/Armor Regeneration**: Gradual healing over time

### Boss Menu- **Speed Boosts**: Move 5-12% faster (Sativa strains, energy drinks)

```lua- **Damage Reduction**: Take 10% less damage (Indica strains)

Config.BossMenu = {- **Stamina Boosts**: Enhanced stamina regeneration

    enabled = true,- **Screen Effects**: Visual effects and altered walk styles

    location = vector3(379.0, -829.0, 29.3),- **Delayed Onset**: Realistic edible delays (1-20 seconds)

    minGrade = 2, -- Owner+ can access- **Hunger/Thirst**: Food and drink values

    nearbyDistance = 50.0, -- Radius for hiring- **Stress Relief**: Reduces stress levels

    disableDistanceCheck = false, -- Show all players?

    ### 📋 Item Categories

    society = {- **Smoking Products**: Joints, bongs, vapes (60-120s duration)

        account = 'society_weedshop',- **Edibles**: Brownies, cookies, gummies (180-300s duration, delayed onset)

        enableLaundering = true,- **Drinks**: Cannabis beverages (120-180s duration)

        launderingFee = 0.15, -- 15% fee- **Medical Products**: CBD oils, tinctures (240-300s duration)

        launderingTime = 300000 -- 5 minutes

    }See [Effects Guide](EFFECTS_GUIDE.md) for complete details on all 60+ useable items.

}

```All effects are fully configurable in `config.lua` under `Config.Effects`.



### Storage## 🐛 Debug Mode

```lua

Config.Storage = {Enable debug mode to see markers and debug prints:

    enabled = true,```lua

    company = {Config.Debug = true

        location = vector3(374.0, -830.0, 29.3),```

        stashId = 'weedshop_storage',

        slots = 50,## 📝 Credits

        weight = 100000,

        minGrade = 0 -- All employees- Inspired by [gx-weedshop](https://github.com/Galaxyy2/gx-weedshop)

    },- Framework bridge pattern from [community_bridge](https://github.com/TheOrderFivem/community_bridge)

    personal = {- Compatible with [QBox Framework](https://docs.qbox.re/)

        location = vector3(373.0, -828.0, 29.3),- Compatible with [QB-Core Framework](https://docs.qbcore.org/)

        slots = 20,

        weight = 50000## 📄 License

    }

}This project is licensed under the MIT License - feel free to use and modify for your server.

```

## 💬 Support

### Cash Registers

```luaFor support, please open an issue on GitHub or contact through your server's support channels.

Config.CashRegister = {

    enabled = true,## 🔄 Updates

    minGrade = 0,

    registers = {### Version 2.0.0 (Latest)

        {id = 'register_1', location = vector3(378.5, -825.0, 29.3)},- ✨ **Expanded item list to 80+ items**

        {id = 'register_2', location = vector3(376.5, -825.0, 29.3)}- 🌱 Added cultivation supplies (seeds, fertilizer, grow equipment)

    },- 🍫 Added 18 edibles and drinks (brownies, cookies, tea, smoothies)

    sounds = {- 💧 Added medical products (oils, capsules, tinctures)

        enabled = true,- 🏪 Added store/RP items (scale, jars, labels, uniforms)

        openRegister = 'register_open',- 📋 Multiple strain types (Sativa, Indica, Hybrid, CBD)

        payment = 'register_cha_ching'- 🎯 Enhanced crafting system with more recipes

    },- 📚 Complete documentation (ITEMS_LIST.md)

    ui = {

        theme = 'green', -- 'green', 'blue', 'purple', 'red'### Version 1.0.0

        position = 'right'- Initial release

    }- Full shop system

}- Weed picking mechanics

```- Crafting system

- Player-to-player selling

### Discord Logging- Consumable items with effects

```lua- Multi-framework support

Config.DiscordLogs = {- Police integration

    enabled = true,

    webhook = 'YOUR_WEBHOOK_URL',## 🤝 Contributing

    logs = {

        shopPurchase = true,Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

        npcEmployeeSale = true,

        cashRegister = true,---

        crafting = true,

        hiring = true,Made with ❤️ for the FiveM community

        firing = true,
        promotion = true,
        dutyToggle = true,
        societyDeposit = true,
        societyWithdraw = true,
        laundering = true
    }
}
```

---

## 🎮 How to Use

### For Players

#### Shopping
1. Visit the weed shop (check map for blip)
2. Interact with shop NPC or employee
3. Browse items and make purchases
4. Items go directly to inventory

#### Weed Cultivation
1. Go to weed field (map blip)
2. Interact with plants to harvest
3. Collect wet weed (cooldown applies)
4. Take to processing location

#### Processing & Crafting
1. Visit processing location (map blip)
2. Interact with crafting station
3. Select recipe (e.g., "Dry Wet Weed")
4. Wait for progress bar
5. Receive processed items

#### Selling
1. Go to selling zone (Grove Street, Beach, etc.)
2. Use `/sellweed` command or auto-start
3. Approach NPCs to make sales
4. Risk: police alerts, rejection chance

#### Using Items
- Smoke joints, use bongs, eat edibles
- Each item has unique effects
- Duration: 60s to 6 minutes
- Effects: health regen, screen effects, speed boosts

### For Employees

#### Getting Started
1. Get hired by boss (or apply)
2. Go to duty location
3. Clock in (required for most actions)
4. Change into uniform at locker room

#### Working Registers
1. Approach cash register
2. Open register interface
3. Add items customer wants
4. Calculate total
5. Process payment
6. Money goes to society account

#### Using Storage
- **Company Storage**: Shared inventory, restock items
- **Personal Storage**: Your private locker

#### Cleaning Station
1. Take dirty items to sink
2. Clean them (5 second animation)
3. Receive clean items back

### For Managers (Grade 1+)

#### Supply Ordering
1. Access supply shop
2. Order wholesale items
3. Paid from society account
4. Items go to company storage

### For Owners (Grade 2+)

#### Boss Menu - Society
- **View Balance**: Check company funds
- **Deposit Money**: Add cash to society
- **Withdraw Money**: Take cash out
- **Launder Money**: Clean black money (15% fee, 5 min wait)

#### Boss Menu - Employees
- **Hire**: Select nearby player, add to job
- **Fire**: Remove employee from company
- **Promote**: Increase employee grade
- **Demote**: Decrease employee grade

---

## 🎨 Effects System

### Effect Categories

#### 🚬 Smoking Products (60-150s)
- **Joints**: Basic effects, various strains
- **Blunts**: Stronger, longer duration
- **Bongs**: Intense effects, health/armor boost
- **Vapes**: Discreet, moderate effects

#### 🍫 Edibles (180-360s)
- **Delayed Onset**: 3-20 seconds before effects
- **Longer Duration**: 3-6 minutes
- **Food Value**: Also reduces hunger
- Includes: brownies, cookies, gummies, chocolates

#### 🥤 Drinks (120-240s)
- **Fast Acting**: 1-3 second onset
- **Hydration**: Also quenches thirst
- **Energy Drinks**: Speed boosts
- Includes: tea, coffee, juice, smoothies

#### 💊 Medical Products (240-360s)
- **CBD Products**: No psychoactive effects
- **High Health Regen**: Medical benefits
- **Pain Relief**: Damage reduction
- Includes: oils, capsules, tinctures, topicals

### Strain Effects

| Strain | Duration | Effects |
|--------|----------|---------|
| **Sativa** | 60s | +5% speed, energy boost, quick walk |
| **Indica** | 90s | +health/armor, -10% damage, relaxed walk |
| **Hybrid** | 75s | Balanced effects |
| **CBD** | 120s | No screen effects, pure medical |

### Special Effects
- **Screen Effects**: Trippy visuals (configurable)
- **Walk Styles**: Hipster, drunk, quick
- **Speed Boosts**: 5-12% movement increase
- **Stamina**: Reduced stamina drain
- **Damage Reduction**: Take less damage
- **Stress Relief**: Reduce stress levels

All effects fully customizable in `Config.Effects`

---

## 📊 Items List

### 🪴 Cultivation Supplies (10 items)
```
Seeds: weed_seed, weed_seed_premium, weed_seed_medical
Equipment: fertilizer, grow_light, grow_tent, watering_can
Supplies: plant_pot, soil_bag, nutrients
```

### 🌱 Raw & Processed Cannabis (12 items)
```
Raw: wet_weed, dried_weed
Strains: sativa_bud, indica_bud, hybrid_bud, cbd_hemp
Products: weed_bag, weed_brick, hash
Concentrates: weed_shatter, weed_wax, cannabis_oil
```

### 🚬 Smoking Products (15 items)
```
Papers: rolling_paper, blunt_wrap
Joints: joint, joint_sativa, joint_indica, joint_hybrid, joint_cbd, joint_king
Devices: bong, vape_pen, vape_cartridge, vape_cart, pipe
Accessories: lighter, grinder
```

### 🍫 Edibles & Drinks (18 items)
```
Baked: weed_brownie, weed_cookie, weed_muffin
Candy: weed_gummy, weed_gummy_strong, weed_lollipop, weed_candy
Treats: weed_choco, weed_icecream, weed_popcorn, weed_chips
Drinks: weed_tea, weed_coffee, weed_juice, weed_smoothie, weed_energy, weed_syrup, cannabis_tea
```

### 💧 Medical & Oils (10 items)
```
Oils: cbd_oil, thc_oil, cannabis_oil
Topicals: weed_lotion, cbd_balm
Oral: weed_capsule, cbd_capsule, weed_tincture, weed_drops
Quick: weed_inhaler, weed_spray
```

### 🧾 Business & Packaging (15 items)
```
Packaging: empty_weed_bag, smell_proof_bag, glass_jar, packaging_tube
Scale: digital_scale, precision_scale
Labels: strain_label, warning_label
Display: display_case, storage_crate, cash_register
Documents: disp_license, disp_badge, disp_catalog
Misc: disp_cleaner, disp_uniform
```

---

## 🔧 Exports

### Client Exports

```lua
-- Duty System
local onDuty = exports['ez_weedshop']:IsOnDuty()
exports['ez_weedshop']:ToggleDuty()

-- Selling System
exports['ez_weedshop']:StartSelling()
local inZone, zone = exports['ez_weedshop']:IsInSellingZone()

-- Item Usage
exports['ez_weedshop']:UseJoint()
exports['ez_weedshop']:UseBong()
exports['ez_weedshop']:UseVape()

-- Effects
local hasEffect = exports['ez_weedshop']:IsUnderEffect()
local currentEffect = exports['ez_weedshop']:GetCurrentEffect()

-- Business Systems
exports['ez_weedshop']:OpenBossMenu()
exports['ez_weedshop']:OpenLockerRoom()
```

### Server Callbacks

```lua
-- Check employees online
lib.callback('ez_weedshop:server:AreEmployeesOnline', source, function(online)
    print(online)
end)

-- Get society money
lib.callback('ez_weedshop:server:GetSocietyMoney', source, function(balance)
    print(balance)
end)

-- Get nearby players for hiring
lib.callback('ez_weedshop:server:GetNearbyPlayers', source, function(players)
    for _, player in ipairs(players) do
        print(player.name, player.distance)
    end
end)
```

---

## 🚔 Police Integration

### Supported Systems
- **ps-dispatch** - Full integration
- **cd_dispatch** - Full integration
- **Custom dispatch** - Easy to add
- **Basic alerts** - Built-in fallback

### Configuration
```lua
Config.PoliceAlert = {
    enabled = true,
    dispatch = 'ps-dispatch', -- or 'cd_dispatch'
    job = 'police',
    minPolice = 0 -- Minimum online to trigger
}

-- Selling alerts
Config.Selling.callPoliceChance = 15 -- 15% chance per sale
```

### Alert Triggers
- Selling weed to NPCs (15% chance)
- Picking weed in fields (configurable)
- Large crafting operations (configurable)
- Suspicious register activity (configurable)

---

## 📍 Default Locations

**Main Shop:** 378, -828, 29 (Strawberry Ave, Los Santos)

```lua
Shop Counter:          (378.12, -828.45, 29.3)
NPC Employee:          (376.5, -828.45, 29.3)
Duty Clock:            (377.0, -826.0, 29.3)
Locker Room:           (375.0, -827.0, 29.3)
Boss Office:           (379.0, -829.0, 29.3)
Company Storage:       (374.0, -830.0, 29.3)
Personal Lockers:      (373.0, -828.0, 29.3)
Supply Shop:           (380.0, -827.0, 29.3)
Employee Sink:         (372.0, -826.0, 29.3)
Cash Register #1:      (378.5, -825.0, 29.3)
Cash Register #2:      (376.5, -825.0, 29.3)

Processing:            (2332.12, 2570.45, 46.68) Sandy Shores
Weed Field:            (2224.19, 5577.0, 53.85) Grapeseed

Selling Zone 1:        (111.56, -1960.89, 20.75) Grove Street
Selling Zone 2:        (-1463.12, -1023.45, 7.56) Beach
```

**Note:** Adjust these to match your server's custom locations!

---

## 🔍 Troubleshooting

### Common Issues

#### Script not starting
```bash
# Check dependencies
ensure ox_lib
ensure ox_target
ensure ox_inventory

# Check for errors
restart ez_weedshop
# Watch console for errors
```

#### Items not working
- Verify items added to `shared/items.lua`
- Check item names match exactly
- Restart inventory resource
- Clear cache: `refresh`

#### NPC not spawning
- Check coordinates in config
- Verify model name is correct
- Enable debug: `Config.Debug = true`
- Check for resource conflicts

#### Duty not working
- Verify job name matches: `Config.JobName`
- Check player has the job
- Test with `/setjob [id] weedshop 0`

#### Boss menu not accessible
- Check player grade: minimum Grade 2
- Verify at correct location
- Check if on duty (if required)

#### Discord logs not sending
- Verify webhook URL is correct
- Check webhook is not rate limited
- Enable specific logs in config
- Test webhook manually

### Debug Commands

```lua
-- Check player data
print(json.encode(Bridge.GetPlayerData()))

-- Check if on duty
print(exports['ez_weedshop']:IsOnDuty())

-- Force duty toggle (admin only)
TriggerEvent('ez_weedshop:client:ForceToggleDuty')
```

---

## 🛠️ Advanced Configuration

### Custom Crafting Recipes

```lua
Config.Crafting = {
    {
        result = 'your_item',
        label = 'Craft Your Item',
        requires = {
            {item = 'ingredient_1', amount = 2},
            {item = 'ingredient_2', amount = 1}
        },
        time = 15000, -- 15 seconds
        xp = 25 -- Optional XP reward
    }
}
```

### Custom Effects

```lua
Config.Effects.your_item = {
    duration = 120000, -- 2 minutes
    healthRegen = 20,
    armorRegen = 10,
    screenEffect = 'DrugsMichaelAliensFight',
    walkStyle = 'move_m@hipster@a',
    removeStress = 50,
    speedBoost = 1.10, -- 10% faster
    delayed = 5000 -- 5 second delay
}
```

### Multiple Shop Locations

```lua
Config.Shops = {
    {name = "Downtown Shop", coords = vector3(...)},
    {name = "Sandy Shores Shop", coords = vector3(...)},
    {name = "Paleto Bay Shop", coords = vector3(...)}
}
```

### Custom Discord Embed

```lua
-- In server/discord.lua (when implemented)
local embed = {
    {
        title = "Custom Action",
        description = "Description here",
        color = 65280,
        fields = {
            {name = "Player", value = playerName, inline = true},
            {name = "Amount", value = "$"..amount, inline = true}
        },
        footer = {text = os.date("%Y-%m-%d %H:%M:%S")}
    }
}
```

---

## 📚 Additional Resources

### File Structure
```
ez_weedshop/
├── client/
│   ├── main.lua          # Main client logic
│   ├── selling.lua       # Player selling system
│   ├── usage.lua         # Item usage & effects
│   ├── duty.lua          # Duty system
│   ├── locker.lua        # Locker room
│   └── boss.lua          # Boss menu
├── server/
│   ├── main.lua          # Main server logic
│   ├── duty.lua          # (To implement)
│   ├── boss.lua          # (To implement)
│   └── discord.lua       # (To implement)
├── shared/
│   └── items.lua         # Item definitions
├── bridge.lua            # Framework bridge
├── config.lua            # Configuration
├── database.sql          # Database schema
├── fxmanifest.lua        # Resource manifest
└── README.md             # This file
```

### Documentation Files
- `README.md` - Complete guide (this file)
- `ITEMS_LIST.md` - Full item catalog
- `EFFECTS_GUIDE.md` - Detailed effects documentation
- `CHANGELOG.md` - Version history
- `config.lua` - Inline configuration comments

### Community Resources
- [QB-Core Docs](https://docs.qbcore.org/)
- [QBox Docs](https://docs.qbox.re/)
- [ox_lib Documentation](https://overextended.dev/ox_lib)
- [FiveM Native Reference](https://docs.fivem.net/natives/)

---

## 🎯 Roadmap

### Upcoming Features
- [ ] Mobile app integration
- [ ] Delivery missions system
- [ ] Customer loyalty program
- [ ] Security cameras
- [ ] VIP membership system
- [ ] Automated restocking
- [ ] Sales reports & analytics
- [ ] Employee training system
- [ ] Growing system (plant seeds, harvest)
- [ ] Custom UI themes

### In Development
- ⏳ Complete server-side implementations
- ⏳ Cash register custom UI
- ⏳ Advanced Discord logging
- ⏳ Storage system completion

---

## 🤝 Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

### Code Style
- Use consistent indentation (4 spaces)
- Comment complex logic
- Follow existing naming conventions
- Update documentation

---

## 📝 Credits & License

### Credits
- **Original Concept**: Inspired by gx-weedshop
- **Framework Bridge**: Community bridge pattern
- **Compatible With**: QB-Core, QBox, ESX frameworks

### Contributors
- EZ WeedShop Team
- Community contributors
- Beta testers

### License
**MIT License**

```
Copyright (c) 2025 EZ WeedShop

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
```

---

## 💬 Support & Community

### Get Help
- 📖 Read this documentation thoroughly
- 🐛 Check troubleshooting section
- 🔍 Search existing issues
- 💭 Ask in community forums

### Report Bugs
- Provide server version
- Include error messages
- Describe steps to reproduce
- Share relevant config sections

### Feature Requests
- Explain use case
- Describe expected behavior
- Consider implementation difficulty
- Check if already planned

---

## 📊 Changelog

### Version 2.0.0 (Current)
- ✨ Added 80+ items across all categories
- 🏢 Complete business management system
- 👔 Employee duty, locker, and boss menu
- 💰 Cash register system with multiple registers
- 📦 Company and personal storage
- 🛒 Supply shop for wholesale ordering
- 🧼 Employee sink for cleaning items
- 📊 Discord webhook logging system
- 🤖 NPC employee with smart detection
- ⚙️ Massively expanded configuration options

### Version 1.0.0
- 🏪 Basic shop system
- 🌿 Weed picking and processing
- ⚗️ Crafting system
- 💰 Player-to-player selling
- 🚬 Consumable items with effects
- 🎯 Multi-framework support

---

## 🎉 Thank You!

Thank you for choosing EZ WeedShop! We hope this system provides an immersive and engaging cannabis business experience for your FiveM server.

**For the latest updates, follow our development:**
- GitHub: [Coming Soon]
- Discord: [Coming Soon]

**Happy Growing! 🌿**

---

*Last Updated: November 2, 2025*
*Version: 2.0.0*
*Compatible with: QB-Core, QBox, ESX*
