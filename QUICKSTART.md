# Quick Start Guide - EZ WeedShop

## 🚀 Fast Setup (5 Minutes)

### 1. Install Dependencies
```bash
# In your server's resources folder
ensure ox_lib
ensure ox_target
ensure ox_inventory
```

### 2. Add Resource
```bash
# Copy ez_weedshop to resources folder
# Add to server.cfg:
ensure ez_weedshop
```

### 3. Configure Framework
Edit `config.lua`:
```lua
Config.Framework = 'qb-core'  -- or 'qbx_core' or 'esx'
Config.Inventory = 'ox_inventory'  -- or 'qb-inventory'
Config.Target = 'ox_target'  -- or 'qb-target'
```

### 4. Add Items
Copy items from `shared/items.lua` to your framework's items file:
- **QB-Core**: `qb-core/shared/items.lua`
- **QBox**: `qbx_core/shared/items.lua`  
- **ox_inventory**: `ox_inventory/data/items.lua`

### 5. Add Useable Items (QB-Core/QBox only)
Add to `qb-core/server/main.lua`:
```lua
QBCore.Functions.CreateUseableItem("joint", function(source, item)
    TriggerClientEvent("ez_weedshop:client:UseJoint", source)
end)

QBCore.Functions.CreateUseableItem("bong", function(source, item)
    TriggerClientEvent("ez_weedshop:client:UseBong", source)
end)

QBCore.Functions.CreateUseableItem("vape_cartridge", function(source, item)
    TriggerClientEvent("ez_weedshop:client:UseVape", source)
end)
```

### 6. Add Images (Optional but Recommended)
Place PNG images in:
- **qb-inventory**: `qb-inventory/html/images/`
- **ox_inventory**: `ox_inventory/web/images/`

Required images: `weed_wet.png`, `weed_dried.png`, `weed_baggy.png`, `joint.png`, `weed_brick.png`, `bong.png`, `vape.png`, etc.

### 7. Restart Server
```bash
restart qb-core  # or qbx_core
restart ox_inventory
restart ez_weedshop
```

## 🎮 How to Play

### As a Player:

1. **Buy Supplies**
   - Go to weed shop (GPS: "Weed Shop")
   - Buy rolling papers, empty bags, bong, vape pen

2. **Pick Weed**
   - Go to weed field (GPS: "Weed Field")
   - Target plants and pick
   - Get wet weed

3. **Process**
   - Go to processing location (GPS: "Weed Processing")
   - Craft dried weed from wet weed
   - Craft joints, bags, etc.

4. **Sell**
   - Go to selling zone (Grove Street area)
   - Use `/sellweed` command
   - Select item and amount

5. **Use Items**
   - Use joint, bong, or vape from inventory
   - Enjoy the effects!

## 📍 Default Locations

- **Weed Shop**: Strawberry Ave, Legion Square area `(378.12, -828.45, 29.3)`
- **Weed Field**: Grapeseed `(2224.19, 5577.0, 53.85)`
- **Processing**: Sandy Shores `(2332.12, 2570.45, 46.68)`
- **Selling Zone**: Grove Street `(111.56, -1960.89, 20.75)`

## ⚙️ Common Issues

### Items not showing in inventory
- Make sure you added items to correct items file
- Restart inventory resource
- Check item names match exactly

### Can't interact with shop/plants
- Ensure ox_target or qb-target is running
- Check Config.UseTarget is set correctly
- Try restarting ez_weedshop

### Useable items not working
- Make sure you added useable item handlers
- Restart framework (qb-core/qbx_core)
- Check for console errors

### Effects not working
- Ensure animations are being loaded
- Check if another resource is conflicting
- Try enabling debug mode: `Config.Debug = true`

## 🔧 Quick Customization

### Change Prices
Edit `config.lua`:
```lua
Config.Shops[1].items = {
    {item = 'rolling_paper', price = 10, label = 'Rolling Paper'},
    -- Adjust price values
}
```

### Add More Plants
Edit `config.lua`:
```lua
Config.WeedFields[1].plants = {
    {coords = vector3(x, y, z)},
    -- Add more coordinates
}
```

### Adjust Effects Duration
Edit `config.lua`:
```lua
Config.Effects.joint.duration = 60000, -- milliseconds
```

## 📞 Need Help?

1. Check `README.md` for full documentation
2. Check `INSTALLATION.md` for detailed setup
3. Enable debug mode: `Config.Debug = true`
4. Check console for errors
5. Open GitHub issue

## ✅ Verification Checklist

- [ ] Resource starts without errors
- [ ] Shop blip appears on map
- [ ] Can interact with shop NPC
- [ ] Can buy items from shop
- [ ] Can pick weed from field
- [ ] Can craft items at processing
- [ ] Can sell items in zone
- [ ] Can use consumable items
- [ ] Effects work properly

If all checked ✅ - You're ready to go! 🎉

---

**Pro Tip**: Start with debug mode enabled (`Config.Debug = true`) to see markers and verify locations, then disable it for production.
