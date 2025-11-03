# EZ WeedShop - Installation Checklist

## Pre-Installation
- [ ] Backup your server files
- [ ] Ensure all dependencies are installed
- [ ] Read the README.md file

## Step 1: Extract Files
- [ ] Extract `ez_weedshop` to your resources folder
- [ ] Verify all files are present

## Step 2: Dependencies
- [ ] Install ox_lib (required)
- [ ] Install ox_target or qb-target (required)
- [ ] Install ox_inventory or qb-inventory (required)
- [ ] Install oxmysql (optional, for statistics)

## Step 3: Framework Setup
- [ ] Choose your framework in config.lua (QB-Core/QBox/ESX)
- [ ] Verify framework is running correctly

## Step 4: Add Items
### For QB-Core:
- [ ] Open `qb-core/shared/items.lua`
- [ ] Copy items from `ez_weedshop/shared/items.lua`
- [ ] Paste items into QB-Core items file
- [ ] Restart qb-core

### For QBox:
- [ ] Open `qbx_core/shared/items.lua`
- [ ] Copy items from `ez_weedshop/shared/items.lua`
- [ ] Paste items into QBox items file
- [ ] Restart qbx_core

### For ox_inventory:
- [ ] Open `ox_inventory/data/items.lua`
- [ ] Copy ox_inventory format items from `ez_weedshop/shared/items.lua`
- [ ] Paste items into ox_inventory items file
- [ ] Restart ox_inventory

## Step 5: Add Useable Items (QB-Core/QBox only)
- [ ] Open `qb-core/server/main.lua` or `qb-smallresources/server/consumables.lua`
- [ ] Add the useable item handlers from README.md
- [ ] Save the file
- [ ] Restart the resource

## Step 6: Add Item Images
- [ ] Download or create item images (PNG format)
- [ ] Place images in inventory images folder:
  - QB-Inventory: `qb-inventory/html/images/`
  - ox_inventory: `ox_inventory/web/images/`
- [ ] Verify images are named correctly:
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

## Step 7: Configure Script
- [ ] Open `ez_weedshop/config.lua`
- [ ] Set your framework (Config.Framework)
- [ ] Set your inventory system (Config.Inventory)
- [ ] Set your target system (Config.Target)
- [ ] Adjust shop locations if needed
- [ ] Adjust weed field locations if needed
- [ ] Configure selling zones
- [ ] Adjust prices and crafting recipes
- [ ] Save the file

## Step 8: Server.cfg
- [ ] Open your `server.cfg`
- [ ] Add `ensure ez_weedshop` after your framework and dependencies
- [ ] Save the file

Example order:
```cfg
ensure ox_lib
ensure ox_target
ensure ox_inventory
ensure qb-core  # or qbx_core or es_extended
ensure ez_weedshop
```

## Step 9: Test
- [ ] Start/restart your server
- [ ] Check console for errors
- [ ] Join the server
- [ ] Test shop interaction
- [ ] Test weed picking
- [ ] Test crafting system
- [ ] Test selling system
- [ ] Test item usage (joint, bong, vape)

## Step 10: Optional Features
- [ ] Configure police alerts (ps-dispatch, cd_dispatch)
- [ ] Import database.sql if tracking statistics
- [ ] Adjust item weights and prices
- [ ] Create custom item images
- [ ] Add custom locations

## Troubleshooting
If you encounter issues:
1. Check console for error messages
2. Enable debug mode (Config.Debug = true)
3. Verify all dependencies are up to date
4. Check item names match exactly
5. Ensure images are in correct folder
6. Verify useable items are registered

## Support
- Check README.md for detailed documentation
- Review config.lua comments
- Open GitHub issue if problems persist

## Post-Installation
- [ ] Disable debug mode (Config.Debug = false)
- [ ] Monitor server performance
- [ ] Gather player feedback
- [ ] Adjust balance as needed

---
Installation Date: __________
Completed By: __________
Notes: __________
