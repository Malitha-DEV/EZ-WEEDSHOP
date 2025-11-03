-- Server Main Script
local plantCooldowns = {} -- Track plant cooldowns
local playerCooldowns = {} -- Track player selling cooldowns

-- Utility function to check if player has required items
local function HasRequiredItems(source, requirements)
    for _, req in ipairs(requirements) do
        local count = Bridge.GetItemCount(source, req.item)
        if count < req.amount then
            return false, req.item, req.amount
        end
    end
    return true
end

-- Shop Purchase
RegisterNetEvent('ez_weedshop:server:PurchaseItem', function(shopIndex, itemIndex)
    local src = source
    local shop = Config.Shops[shopIndex]
    local item = shop.items[itemIndex]
    
    if not shop or not item then return end

    -- Check if player has enough money
    local playerMoney = Bridge.GetPlayerMoney(src, 'cash')
    if playerMoney < item.price then
        Bridge.Notify(src, Config.Notifications.notEnoughMoney, 'error')
        return
    end

    -- Remove money and add item
    if Bridge.RemoveMoney(src, 'cash', item.price) then
        if Bridge.AddItem(src, item.item, 1) then
            Bridge.Notify(src, string.format(Config.Notifications.purchaseSuccess, item.label, item.price), 'success')
            
            if Config.Debug then
                print(string.format('[EZ-WeedShop] %s purchased %s for $%s', GetPlayerName(src), item.label, item.price))
            end
        else
            -- Refund if item couldn't be added
            Bridge.AddMoney(src, 'cash', item.price)
            Bridge.Notify(src, 'Inventory full!', 'error')
        end
    end
end)

-- Crafting System
RegisterNetEvent('ez_weedshop:server:CraftItem', function(recipeIndex)
    local src = source
    local recipe = Config.Crafting[recipeIndex]
    
    if not recipe then return end

    -- Check if player has required items
    local hasItems, missingItem, missingAmount = HasRequiredItems(src, recipe.requires)
    
    if not hasItems then
        Bridge.Notify(src, string.format("You need %sx %s", missingAmount, missingItem), 'error')
        return
    end

    -- Remove required items
    for _, req in ipairs(recipe.requires) do
        Bridge.RemoveItem(src, req.item, req.amount)
    end

    -- Add crafted item
    if Bridge.AddItem(src, recipe.result, 1) then
        Bridge.Notify(src, string.format(Config.Notifications.craftSuccess, recipe.label), 'success')
        
        if Config.Debug then
            print(string.format('[EZ-WeedShop] %s crafted %s', GetPlayerName(src), recipe.label))
        end
    else
        -- Refund items if craft failed
        for _, req in ipairs(recipe.requires) do
            Bridge.AddItem(src, req.item, req.amount)
        end
        Bridge.Notify(src, 'Crafting failed!', 'error')
    end
end)

-- Weed Picking
RegisterNetEvent('ez_weedshop:server:PickWeed', function(fieldIndex, plantIndex)
    local src = source
    local field = Config.WeedFields[fieldIndex]
    local plant = field.plants[plantIndex]
    
    if not field or not plant then return end

    -- Create unique plant ID
    local plantId = string.format("%s_%s_%s", fieldIndex, plantIndex, plant.coords)
    
    -- Check cooldown
    if plantCooldowns[plantId] and plantCooldowns[plantId] > os.time() then
        Bridge.Notify(src, Config.Notifications.plantCooldown, 'error')
        return
    end

    -- Calculate random amount
    local amount = math.random(field.amount.min, field.amount.max)
    
    -- Add item to player
    if Bridge.AddItem(src, field.item, amount) then
        Bridge.Notify(src, string.format(Config.Notifications.weedPicked .. " (%sx)", amount), 'success')
        
        -- Set cooldown
        plantCooldowns[plantId] = os.time() + (field.cooldown / 1000)
        
        if Config.Debug then
            print(string.format('[EZ-WeedShop] %s picked %sx %s', GetPlayerName(src), amount, field.item))
        end
    else
        Bridge.Notify(src, 'Inventory full!', 'error')
    end
end)

-- Player to Player/NPC Selling
RegisterNetEvent('ez_weedshop:server:SellItem', function(itemName, amount)
    local src = source
    
    -- Find item config
    local itemConfig = nil
    for _, item in ipairs(Config.Selling.items) do
        if item.item == itemName then
            itemConfig = item
            break
        end
    end
    
    if not itemConfig then return end

    -- Check if player has the item
    local itemCount = Bridge.GetItemCount(src, itemName)
    if itemCount < amount then
        Bridge.Notify(src, "You don't have enough " .. itemName, 'error')
        return
    end

    -- Check police requirement
    local policeCount = Bridge.GetPoliceCount()
    if policeCount < Config.Selling.policeRequired then
        Bridge.Notify(src, string.format("Not enough police online (Required: %s)", Config.Selling.policeRequired), 'error')
        return
    end

    -- Check player cooldown
    local playerCooldownKey = tostring(src)
    if playerCooldowns[playerCooldownKey] and playerCooldowns[playerCooldownKey] > os.time() then
        local remaining = playerCooldowns[playerCooldownKey] - os.time()
        Bridge.Notify(src, string.format("Wait %s seconds before selling again", remaining), 'error')
        return
    end

    -- Random rejection chance
    if math.random(100) <= Config.Selling.rejectChance then
        Bridge.Notify(src, Config.Notifications.buyerRejected, 'error')
        playerCooldowns[playerCooldownKey] = os.time() + 30 -- Short cooldown on rejection
        return
    end

    -- Calculate payment
    local pricePerItem = math.random(itemConfig.price.min, itemConfig.price.max)
    local totalPayment = pricePerItem * amount

    -- Remove item and add money
    if Bridge.RemoveItem(src, itemName, amount) then
        Bridge.AddMoney(src, 'cash', totalPayment)
        Bridge.Notify(src, string.format(Config.Notifications.soldSuccess, amount .. "x " .. itemName, totalPayment), 'success')
        
        -- Set cooldown
        playerCooldowns[playerCooldownKey] = os.time() + (Config.Selling.zones[1].cooldown / 1000)
        
        -- Police alert chance
        if math.random(100) <= Config.Selling.callPoliceChance then
            TriggerClientEvent('ez_weedshop:client:PoliceAlert', src)
        end
        
        if Config.Debug then
            print(string.format('[EZ-WeedShop] %s sold %sx %s for $%s', GetPlayerName(src), amount, itemName, totalPayment))
        end
    end
end)

-- Police Alert (Basic)
RegisterNetEvent('ez_weedshop:server:AlertPolice', function(coords, message)
    local src = source
    local players = GetPlayers()
    
    for _, playerId in ipairs(players) do
        local job = Bridge.GetJob(tonumber(playerId))
        if job and (job.name == 'police' or job.name == Config.PoliceAlert.job) then
            TriggerClientEvent('ez_weedshop:client:PoliceAlertReceive', tonumber(playerId), coords, message)
        end
    end
end)

-- Check item callback
lib.callback.register('ez_weedshop:server:HasItem', function(source, item, amount)
    local count = Bridge.GetItemCount(source, item)
    return count >= amount
end)

-- Get police count callback
lib.callback.register('ez_weedshop:server:GetPoliceCount', function(source)
    return Bridge.GetPoliceCount()
end)

-- Cleanup cooldowns periodically
CreateThread(function()
    while true do
        Wait(300000) -- 5 minutes
        
        local currentTime = os.time()
        
        -- Clean plant cooldowns
        for plantId, cooldownTime in pairs(plantCooldowns) do
            if cooldownTime <= currentTime then
                plantCooldowns[plantId] = nil
            end
        end
        
        -- Clean player cooldowns
        for playerId, cooldownTime in pairs(playerCooldowns) do
            if cooldownTime <= currentTime then
                playerCooldowns[playerId] = nil
            end
        end
    end
end)

-- Log resource start
CreateThread(function()
    Wait(1000)
    print('^2[EZ-WeedShop] ^7Resource started successfully^0')
    print('^2[EZ-WeedShop] ^7Framework: ^3' .. Bridge.FrameworkName .. '^0')
    print('^2[EZ-WeedShop] ^7Inventory: ^3' .. Config.Inventory .. '^0')
end)

-- ====================================
-- NPC EMPLOYEE SYSTEM
-- ====================================

-- Check if employees are online
lib.callback.register('ez_weedshop:server:AreEmployeesOnline', function(source)
    if not Config.NPCEmployee or not Config.NPCEmployee.enabled then
        return false
    end
    
    local players = GetPlayers()
    local employeesOnline = false
    
    for _, playerId in ipairs(players) do
        local job = Bridge.GetJob(tonumber(playerId))
        if job and job.name == Config.NPCEmployee.jobName then
            if job.grade.level >= Config.NPCEmployee.minEmployeeGrade then
                employeesOnline = true
                break
            end
        end
    end
    
    if Config.Debug then
        print('[EZ-WeedShop] Employees online check:', employeesOnline)
    end
    
    return employeesOnline
end)

-- Get company stock (for ox_inventory with stash support)
local function GetCompanyStock(item)
    -- If using ox_inventory with stash system
    if Config.Inventory == 'ox_inventory' then
        -- Check if there's a weedshop stash
        local stashId = 'weedshop_stock'
        local inventory = exports.ox_inventory:GetInventory(stashId)
        
        if inventory and inventory.items then
            for _, invItem in pairs(inventory.items) do
                if invItem.name == item then
                    return invItem.count or 0
                end
            end
        end
    end
    
    -- Default: allow unlimited stock if no stash system
    return 999
end

-- Remove from company stock
local function RemoveFromCompanyStock(item, amount)
    if Config.Inventory == 'ox_inventory' then
        local stashId = 'weedshop_stock'
        local success = exports.ox_inventory:RemoveItem(stashId, item, amount)
        return success ~= nil and success ~= false
    end
    
    -- Default: always succeed if no stash system
    return true
end

-- Purchase from NPC Employee
lib.callback.register('ez_weedshop:server:PurchaseFromNPC', function(source, itemIndex)
    if not Config.NPCEmployee or not Config.NPCEmployee.enabled then
        return false, 'NPC Employee system is disabled'
    end
    
    local item = Config.NPCEmployee.items[itemIndex]
    if not item then
        return false, 'Invalid item'
    end
    
    -- Check if player has enough money
    local playerMoney = Bridge.GetPlayerMoney(source, 'cash')
    if playerMoney < item.price then
        return false, Config.NPCEmployee.messages.notEnoughMoney
    end
    
    -- Check company stock
    local stockAmount = GetCompanyStock(item.item)
    if stockAmount < 1 then
        return false, Config.NPCEmployee.messages.noStock
    end
    
    -- Remove money from player
    if not Bridge.RemoveMoney(source, 'cash', item.price) then
        return false, 'Failed to process payment'
    end
    
    -- Remove from company stock
    if not RemoveFromCompanyStock(item.item, 1) then
        -- Refund if stock removal failed
        Bridge.AddMoney(source, 'cash', item.price)
        return false, Config.NPCEmployee.messages.noStock
    end
    
    -- Add item to player
    if Bridge.AddItem(source, item.item, 1) then
        if Config.Debug then
            print(string.format('[EZ-WeedShop] %s purchased %s from NPC for $%s', GetPlayerName(source), item.label, item.price))
        end
        
        return true, string.format(Config.Notifications.purchaseSuccess, item.label, item.price)
    else
        -- Refund if item couldn't be added
        Bridge.AddMoney(source, 'cash', item.price)
        -- Return item to stock
        if Config.Inventory == 'ox_inventory' then
            local stashId = 'weedshop_stock'
            exports.ox_inventory:AddItem(stashId, item.item, 1)
        end
        return false, 'Inventory full!'
    end
end)

