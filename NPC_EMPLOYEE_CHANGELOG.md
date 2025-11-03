# NPC Employee System - Update Changelog

## Overview
Added a comprehensive NPC Employee system that allows players to purchase items directly from the company's stock when no employees are working.

---

## 📝 Changes Made

### 1. Configuration File (`config.lua`)
**Added:** Complete NPC Employee configuration section

```lua
Config.NPCEmployee = {
    enabled = true,
    onlyWhenNoEmployees = true,
    jobName = 'weedshop',
    minEmployeeGrade = 0,
    npc = { ... },
    items = { ... },
    messages = { ... }
}
```

**Features:**
- Toggle to enable/disable the system
- Optional setting: NPC only serves when no employees online
- Configurable job name and minimum grade
- Customizable NPC appearance and location
- Configurable items and prices
- Customizable dialogue messages

---

### 2. Client Script (`client/main.lua`)
**Added:**
- `npcEmployeePed` variable for tracking the NPC entity
- `SetupNPCEmployee()` function to spawn and configure the NPC
- `OpenNPCEmployeeMenu()` function to check employee status and open menu
- `ShowNPCEmployeeShop()` function to display available items
- Cleanup code for NPC ped on resource stop
- Integration with existing target and zone systems

**Features:**
- Spawns NPC at configured location
- Works with ox_target and qb-target
- Falls back to ox_lib zones if target not available
- Checks if employees are online before serving
- Displays shop menu with available items

---

### 3. Server Script (`server/main.lua`)
**Added:**
- `ez_weedshop:server:AreEmployeesOnline` callback - Checks if employees with the job are online
- `ez_weedshop:server:PurchaseFromNPC` callback - Handles NPC purchases
- `GetCompanyStock()` function - Retrieves item count from company stock
- `RemoveFromCompanyStock()` function - Removes items from company stock
- Integration with ox_inventory stash system

**Features:**
- Employee online detection by job name and grade
- Money transaction handling
- Stock validation and management
- Support for ox_inventory stash system
- Fallback to unlimited stock if no inventory system
- Transaction logging with debug mode

---

### 4. Database (`database.sql`)
**Added:**
- `ez_weedshop_stock` table (optional)
- Default stock items insert statement

**Purpose:**
- Alternative to ox_inventory stash system
- Track company stock in database
- Pre-populate with default items

**Note:** The system primarily uses ox_inventory's stash system. Database table is optional.

---

### 5. Documentation
**Added Files:**
1. `NPC_EMPLOYEE_GUIDE.md` - Comprehensive setup and usage guide
2. `NPC_EMPLOYEE_CHANGELOG.md` - This file

**Updated Files:**
1. `README.md` - Added NPC Employee feature to features list and usage section

---

## 🎯 Key Features

### Smart Employee Detection
- ✅ Checks if any players have the weed shop job
- ✅ Respects minimum grade requirements
- ✅ Optional toggle: NPC only serves when no employees online
- ✅ Real-time status checking

### Stock Management
- ✅ Integrates with ox_inventory stash system
- ✅ Tracks company inventory
- ✅ Prevents selling out-of-stock items
- ✅ Automatic stock deduction on purchase
- ✅ Fallback to unlimited stock mode

### Purchase System
- ✅ Cash-based transactions
- ✅ Inventory full protection
- ✅ Automatic refunds on failed transactions
- ✅ Server-side validation
- ✅ Transaction logging

### User Experience
- ✅ Interactive NPC with scenarios
- ✅ Context-aware dialogue
- ✅ Clear error messages
- ✅ Visual menu system
- ✅ Target system integration

---

## 🔧 Configuration Options

### Enable/Disable System
```lua
Config.NPCEmployee.enabled = true
```

### Employee Detection Mode
```lua
Config.NPCEmployee.onlyWhenNoEmployees = true  -- NPC only serves when no employees online
Config.NPCEmployee.onlyWhenNoEmployees = false -- NPC always serves
```

### Job Configuration
```lua
Config.NPCEmployee.jobName = 'weedshop'        -- Your weed shop job name
Config.NPCEmployee.minEmployeeGrade = 0        -- Minimum grade to count as employee
```

### NPC Appearance
```lua
Config.NPCEmployee.npc = {
    model = 'a_f_y_hippie_01',                 -- Ped model
    coords = vector4(x, y, z, heading),        -- Position
    scenario = 'WORLD_HUMAN_STAND_IMPATIENT'   -- Animation
}
```

### Items to Sell
```lua
Config.NPCEmployee.items = {
    {item = 'joint', price = 50, label = 'Pre-Rolled Joint'},
    -- Add more items...
}
```

---

## 📊 Technical Details

### Framework Support
- ✅ QB-Core
- ✅ QBX Core
- ✅ ESX

### Inventory Support
- ✅ ox_inventory (with stash system)
- ✅ qb-inventory (basic support)
- ✅ ps-inventory (basic support)

### Target Support
- ✅ ox_target
- ✅ qb-target
- ✅ ox_lib zones (fallback)

### Dependencies Used
- `ox_lib` - Callbacks, UI, zones
- `bridge.lua` - Framework abstraction
- `ox_inventory` - Stock management (optional)

---

## 🚀 How It Works

### Player Interaction Flow
1. Player approaches NPC employee
2. Player interacts via target system or key press
3. System checks if employees are online (if enabled)
4. If no employees (or disabled), show shop menu
5. Player selects item to purchase
6. Server validates stock and money
7. Transaction processed
8. Item added to player, stock reduced, money deducted

### Employee Detection Flow
1. Callback triggered from client
2. Server loops through all online players
3. Checks each player's job and grade
4. Returns true if any employee found
5. Client shows/hides NPC shop accordingly

### Stock Management Flow
1. Player selects item to purchase
2. Server checks company stash (ox_inventory)
3. If stock available, processes transaction
4. Removes item from stash
5. Adds item to player inventory
6. Deducts money from player

---

## 🔍 Testing Checklist

- [x] NPC spawns at correct location
- [x] NPC has correct appearance and animation
- [x] Target interaction works (ox_target/qb-target)
- [x] Zone interaction works (fallback mode)
- [x] Employee detection works correctly
- [x] "No employees" message shows when appropriate
- [x] "Employees online" message shows when appropriate
- [x] Purchase menu displays all configured items
- [x] Money is deducted on purchase
- [x] Items are added to inventory
- [x] Stock is removed from company stash
- [x] "Not enough money" error works
- [x] "No stock" error works
- [x] "Inventory full" handling works
- [x] Cleanup on resource stop works

---

## 🎓 Usage Examples

### Basic Setup
```lua
-- In config.lua
Config.NPCEmployee = {
    enabled = true,
    onlyWhenNoEmployees = true,
    jobName = 'weedshop',
}
```

### Register Company Stash (ox_inventory)
```lua
-- In your server script
exports.ox_inventory:RegisterStash('weedshop_stock', 'Weed Shop Stock', 50, 100000, false)
```

### Give Employee Job
```lua
-- In game command
/setjob [player_id] weedshop 0
```

### Add Stock to Stash
```lua
-- Access in-game with identifier 'weedshop_stock'
-- Or via command/export
exports.ox_inventory:AddItem('weedshop_stock', 'joint', 50)
```

---

## 📚 Files Modified

1. ✏️ `config.lua` - Added NPC Employee configuration
2. ✏️ `client/main.lua` - Added NPC spawn and interaction code
3. ✏️ `server/main.lua` - Added employee checking and purchase logic
4. ✏️ `database.sql` - Added optional stock table
5. ✏️ `README.md` - Updated features and usage sections
6. ➕ `NPC_EMPLOYEE_GUIDE.md` - New comprehensive guide
7. ➕ `NPC_EMPLOYEE_CHANGELOG.md` - This changelog

---

## 🔮 Future Enhancements (Optional)

### Potential Features
- Multiple NPC locations support
- Dynamic pricing based on stock levels
- Purchase limits per player
- Loyalty/discount system
- Daily/weekly stock refresh
- Admin panel for stock management
- Sales statistics tracking
- Different NPCs for different locations

### Integration Ideas
- Banking system for card payments
- Receipt/invoice system
- Delivery orders
- Bulk purchase discounts
- Member-only items

---

## 💡 Notes

### Important Considerations
1. **Job Name:** Make sure `Config.NPCEmployee.jobName` matches your actual weed shop job
2. **Stock System:** Decide between ox_inventory stash or database tracking
3. **Unlimited Stock:** System defaults to unlimited if no stock management active
4. **Employee Grade:** Set `minEmployeeGrade` based on your job structure
5. **Coordinates:** Adjust NPC position to fit your shop layout

### Best Practices
- Test with debug mode enabled first
- Set appropriate stock levels
- Configure reasonable prices
- Customize dialogue for your server
- Consider your server's economy

### Compatibility
- Works alongside existing shop system
- Does not interfere with player-to-player sales
- Compatible with all framework/inventory combinations
- No conflicting keybinds or commands

---

## 📞 Support

For issues or questions about the NPC Employee system:
1. Check `NPC_EMPLOYEE_GUIDE.md` for detailed setup
2. Enable `Config.Debug = true` for logging
3. Verify all dependencies are up to date
4. Check server console for error messages
5. Ensure job name is configured correctly

---

## ✅ Summary

The NPC Employee system is a complete, production-ready feature that:
- ✅ Enhances player experience with 24/7 shop access
- ✅ Respects employee roles and presence
- ✅ Manages company inventory automatically
- ✅ Integrates seamlessly with existing systems
- ✅ Provides flexible configuration options
- ✅ Supports multiple frameworks and inventories
- ✅ Includes comprehensive documentation

**Status:** Ready for production use
**Version:** 1.0.0
**Date Added:** November 2, 2025
