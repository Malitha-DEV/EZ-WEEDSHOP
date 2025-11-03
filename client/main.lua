-- Client Main Script
local PlayerData = {}
local shopPeds = {}
local processingPed = nil
local npcEmployeePed = nil
local currentZone = nil
local isPlayerLoaded = false

-- Initialize player data
CreateThread(function()
    while not Bridge.IsPlayerLoaded() do
        Wait(100)
    end
    
    PlayerData = Bridge.GetPlayerData()
    isPlayerLoaded = true
    
    -- Setup shops, fields, and processing
    SetupShops()
    SetupWeedFields()
    SetupProcessing()
    
    -- Setup NPC Employee if enabled
    if Config.NPCEmployee and Config.NPCEmployee.enabled then
        SetupNPCEmployee()
    end
    
    -- Setup Business Management Systems
    if Config.DutySystem and Config.DutySystem.enabled then
        SetupDutyLocation()
    end
    
    if Config.LockerRoom and Config.LockerRoom.enabled then
        SetupLockerRoom()
    end
    
    if Config.BossMenu and Config.BossMenu.enabled then
        SetupBossMenu()
    end
end)

-- Update player data on job update
if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
    RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
        PlayerData = Bridge.GetPlayerData()
        isPlayerLoaded = true
    end)

    RegisterNetEvent('QBCore:Client:OnJobUpdate', function(job)
        PlayerData.job = job
    end)
elseif Bridge.FrameworkName == 'esx' then
    RegisterNetEvent('esx:playerLoaded', function(xPlayer)
        PlayerData = xPlayer
        isPlayerLoaded = true
    end)
end

-- Setup Shop Locations
function SetupShops()
    for shopIndex, shop in ipairs(Config.Shops) do
        -- Create blip
        if Config.UseBlips and shop.blip then
            local blip = AddBlipForCoord(shop.coords.x, shop.coords.y, shop.coords.z)
            SetBlipSprite(blip, shop.blip.sprite)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, shop.blip.scale)
            SetBlipColour(blip, shop.blip.color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(shop.blip.label)
            EndTextCommandSetBlipName(blip)
        end

        -- Spawn ped
        if shop.ped then
            RequestModel(GetHashKey(shop.ped.model))
            while not HasModelLoaded(GetHashKey(shop.ped.model)) do
                Wait(100)
            end

            local ped = CreatePed(4, GetHashKey(shop.ped.model), shop.ped.coords.x, shop.ped.coords.y, shop.ped.coords.z - 1.0, shop.ped.coords.w, false, true)
            SetEntityHeading(ped, shop.ped.coords.w)
            FreezeEntityPosition(ped, true)
            SetEntityInvincible(ped, true)
            SetBlockingOfNonTemporaryEvents(ped, true)
            TaskStartScenarioInPlace(ped, shop.ped.scenario, 0, true)
            
            shopPeds[shopIndex] = ped

            -- Add targeting
            if Config.UseTarget then
                if Config.Target == 'ox_target' then
                    exports.ox_target:addLocalEntity(ped, {
                        {
                            name = 'ez_weedshop_' .. shopIndex,
                            icon = 'fas fa-cannabis',
                            label = 'Browse Shop',
                            onSelect = function()
                                OpenShopMenu(shopIndex)
                            end
                        }
                    })
                elseif Config.Target == 'qb-target' then
                    exports['qb-target']:AddTargetEntity(ped, {
                        options = {
                            {
                                type = "client",
                                icon = 'fas fa-cannabis',
                                label = 'Browse Shop',
                                action = function()
                                    OpenShopMenu(shopIndex)
                                end
                            }
                        },
                        distance = 2.5
                    })
                end
            else
                -- Use ox_lib zones if not using target
                lib.zones.sphere({
                    coords = shop.coords,
                    radius = 2.0,
                    debug = Config.Debug,
                    onEnter = function()
                        lib.showTextUI('[E] - Browse Shop')
                    end,
                    onExit = function()
                        lib.hideTextUI()
                    end,
                    inside = function()
                        if IsControlJustReleased(0, 38) then -- E key
                            OpenShopMenu(shopIndex)
                        end
                    end
                })
            end
        end
    end
end

-- Open Shop Menu
function OpenShopMenu(shopIndex)
    local shop = Config.Shops[shopIndex]
    local shopItems = {}

    for itemIndex, item in ipairs(shop.items) do
        table.insert(shopItems, {
            title = item.label,
            description = string.format(Config.Locale.price, item.price),
            icon = 'cannabis',
            onSelect = function()
                TriggerServerEvent('ez_weedshop:server:PurchaseItem', shopIndex, itemIndex)
            end
        })
    end

    lib.registerContext({
        id = 'ez_weedshop_shop',
        title = shop.name,
        options = shopItems
    })

    lib.showContext('ez_weedshop_shop')
end

-- Setup Weed Fields
function SetupWeedFields()
    for fieldIndex, field in ipairs(Config.WeedFields) do
        -- Create blip
        if Config.UseBlips and field.blip then
            local blip = AddBlipForCoord(field.coords.x, field.coords.y, field.coords.z)
            SetBlipSprite(blip, field.blip.sprite)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, field.blip.scale)
            SetBlipColour(blip, field.blip.color)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(field.blip.label)
            EndTextCommandSetBlipName(blip)
        end

        -- Setup plant interactions
        for plantIndex, plant in ipairs(field.plants) do
            if Config.UseTarget then
                if Config.Target == 'ox_target' then
                    exports.ox_target:addSphereZone({
                        coords = plant.coords,
                        radius = 1.0,
                        debug = Config.Debug,
                        options = {
                            {
                                name = 'ez_weedshop_pick_' .. fieldIndex .. '_' .. plantIndex,
                                icon = 'fas fa-hand-paper',
                                label = 'Pick Weed',
                                onSelect = function()
                                    PickWeed(fieldIndex, plantIndex)
                                end
                            }
                        }
                    })
                elseif Config.Target == 'qb-target' then
                    exports['qb-target']:AddBoxZone('ez_weedshop_pick_' .. fieldIndex .. '_' .. plantIndex, plant.coords, 1.0, 1.0, {
                        name = 'ez_weedshop_pick_' .. fieldIndex .. '_' .. plantIndex,
                        heading = 0,
                        debugPoly = Config.Debug,
                        minZ = plant.coords.z - 1.0,
                        maxZ = plant.coords.z + 1.0,
                    }, {
                        options = {
                            {
                                type = "client",
                                icon = 'fas fa-hand-paper',
                                label = 'Pick Weed',
                                action = function()
                                    PickWeed(fieldIndex, plantIndex)
                                end
                            }
                        },
                        distance = 2.0
                    })
                end
            else
                -- Use ox_lib zones
                lib.zones.sphere({
                    coords = plant.coords,
                    radius = 1.5,
                    debug = Config.Debug,
                    onEnter = function()
                        lib.showTextUI('[E] - Pick Weed')
                    end,
                    onExit = function()
                        lib.hideTextUI()
                    end,
                    inside = function()
                        if IsControlJustReleased(0, 38) then -- E key
                            PickWeed(fieldIndex, plantIndex)
                        end
                    end
                })
            end
        end
    end
end

-- Pick Weed Function
function PickWeed(fieldIndex, plantIndex)
    local field = Config.WeedFields[fieldIndex]
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    -- Play animation
    if lib.progressBar({
        duration = field.time,
        label = Config.Notifications.pickingWeed,
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
            combat = true
        },
        anim = {
            dict = Config.Animations.picking.dict,
            clip = Config.Animations.picking.anim,
            flags = Config.Animations.picking.flags
        }
    }) then
        ClearPedTasks(playerPed)
        TriggerServerEvent('ez_weedshop:server:PickWeed', fieldIndex, plantIndex)
    else
        ClearPedTasks(playerPed)
        Bridge.Notify('Cancelled', 'error')
    end
end

-- Setup Processing Location
function SetupProcessing()
    local processing = Config.Processing

    -- Create blip
    if Config.UseBlips and processing.blip then
        local blip = AddBlipForCoord(processing.location.x, processing.location.y, processing.location.z)
        SetBlipSprite(blip, processing.blip.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, processing.blip.scale)
        SetBlipColour(blip, processing.blip.color)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(processing.blip.label)
        EndTextCommandSetBlipName(blip)
    end

    -- Spawn ped
    if processing.ped then
        RequestModel(GetHashKey(processing.ped.model))
        while not HasModelLoaded(GetHashKey(processing.ped.model)) do
            Wait(100)
        end

        processingPed = CreatePed(4, GetHashKey(processing.ped.model), processing.ped.coords.x, processing.ped.coords.y, processing.ped.coords.z - 1.0, processing.ped.coords.w, false, true)
        SetEntityHeading(processingPed, processing.ped.coords.w)
        FreezeEntityPosition(processingPed, true)
        SetEntityInvincible(processingPed, true)
        SetBlockingOfNonTemporaryEvents(processingPed, true)
        TaskStartScenarioInPlace(processingPed, processing.ped.scenario, 0, true)

        -- Add targeting
        if Config.UseTarget then
            if Config.Target == 'ox_target' then
                exports.ox_target:addLocalEntity(processingPed, {
                    {
                        name = 'ez_weedshop_processing',
                        icon = 'fas fa-tools',
                        label = 'Craft Items',
                        onSelect = function()
                            OpenCraftingMenu()
                        end
                    }
                })
            elseif Config.Target == 'qb-target' then
                exports['qb-target']:AddTargetEntity(processingPed, {
                    options = {
                        {
                            type = "client",
                            icon = 'fas fa-tools',
                            label = 'Craft Items',
                            action = function()
                                OpenCraftingMenu()
                            end
                        }
                    },
                    distance = 2.5
                })
            end
        else
            -- Use ox_lib zones
            lib.zones.sphere({
                coords = processing.location,
                radius = 2.0,
                debug = Config.Debug,
                onEnter = function()
                    lib.showTextUI('[E] - Craft Items')
                end,
                onExit = function()
                    lib.hideTextUI()
                end,
                inside = function()
                    if IsControlJustReleased(0, 38) then -- E key
                        OpenCraftingMenu()
                    end
                end
            })
        end
    end
end

-- Open Crafting Menu
function OpenCraftingMenu()
    local craftingOptions = {}

    for recipeIndex, recipe in ipairs(Config.Crafting) do
        local requirements = ""
        for _, req in ipairs(recipe.requires) do
            requirements = requirements .. string.format("%sx %s, ", req.amount, req.item)
        end
        requirements = requirements:sub(1, -3) -- Remove trailing comma

        table.insert(craftingOptions, {
            title = recipe.label,
            description = 'Required: ' .. requirements,
            icon = 'cannabis',
            onSelect = function()
                CraftItem(recipeIndex, recipe)
            end
        })
    end

    lib.registerContext({
        id = 'ez_weedshop_crafting',
        title = Config.Locale.craft_menu,
        options = craftingOptions
    })

    lib.showContext('ez_weedshop_crafting')
end

-- Craft Item Function
function CraftItem(recipeIndex, recipe)
    local playerPed = PlayerPedId()

    if lib.progressBar({
        duration = recipe.time,
        label = 'Crafting ' .. recipe.label,
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
            combat = true
        },
        anim = {
            dict = Config.Animations.crafting.dict,
            clip = Config.Animations.crafting.anim,
            flags = Config.Animations.crafting.flags
        }
    }) then
        ClearPedTasks(playerPed)
        TriggerServerEvent('ez_weedshop:server:CraftItem', recipeIndex)
    else
        ClearPedTasks(playerPed)
        Bridge.Notify('Cancelled', 'error')
    end
end

-- Police Alert Receive
RegisterNetEvent('ez_weedshop:client:PoliceAlertReceive', function(coords, message)
    PlaySound(-1, "Lose_1st", "GTAO_FM_Events_Soundset", 0, 0, 1)
    Bridge.Notify(message or 'Suspicious drug activity reported', 'inform', 10000)
    
    -- Create blip for alert
    local blip = AddBlipForCoord(coords.x, coords.y, coords.z)
    SetBlipSprite(blip, 496)
    SetBlipColour(blip, 1)
    SetBlipScale(blip, 1.0)
    SetBlipAsShortRange(blip, false)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString("Drug Activity")
    EndTextCommandSetBlipName(blip)
    
    -- Remove blip after 5 minutes
    SetTimeout(300000, function()
        RemoveBlip(blip)
    end)
end)

-- Trigger police alert from client
RegisterNetEvent('ez_weedshop:client:PoliceAlert', function()
    local coords = GetEntityCoords(PlayerPedId())
    Bridge.AlertPolice(coords, Config.Notifications.policeAlerted)
    Bridge.Notify(Config.Notifications.policeAlerted, 'error')
end)

-- Cleanup on resource stop
AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        -- Delete shop peds
        for _, ped in pairs(shopPeds) do
            if DoesEntityExist(ped) then
                DeleteEntity(ped)
            end
        end
        
        -- Delete processing ped
        if processingPed and DoesEntityExist(processingPed) then
            DeleteEntity(processingPed)
        end
        
        -- Delete NPC employee ped
        if npcEmployeePed and DoesEntityExist(npcEmployeePed) then
            DeleteEntity(npcEmployeePed)
        end
        
        -- Hide any UI
        lib.hideTextUI()
    end
end)

-- ====================================
-- NPC EMPLOYEE SYSTEM
-- ====================================

-- Setup NPC Employee
function SetupNPCEmployee()
    if not Config.NPCEmployee or not Config.NPCEmployee.enabled then return end
    
    local npcConfig = Config.NPCEmployee.npc
    
    -- Spawn NPC
    RequestModel(GetHashKey(npcConfig.model))
    while not HasModelLoaded(GetHashKey(npcConfig.model)) do
        Wait(100)
    end
    
    npcEmployeePed = CreatePed(4, GetHashKey(npcConfig.model), npcConfig.coords.x, npcConfig.coords.y, npcConfig.coords.z - 1.0, npcConfig.coords.w, false, true)
    SetEntityHeading(npcEmployeePed, npcConfig.coords.w)
    FreezeEntityPosition(npcEmployeePed, true)
    SetEntityInvincible(npcEmployeePed, true)
    SetBlockingOfNonTemporaryEvents(npcEmployeePed, true)
    TaskStartScenarioInPlace(npcEmployeePed, npcConfig.scenario, 0, true)
    
    if Config.Debug then
        print('[EZ-WeedShop] NPC Employee spawned')
    end
    
    -- Add targeting
    if Config.UseTarget then
        if Config.Target == 'ox_target' then
            exports.ox_target:addLocalEntity(npcEmployeePed, {
                {
                    name = 'ez_weedshop_npc_employee',
                    icon = 'fas fa-shopping-basket',
                    label = 'Talk to Employee',
                    onSelect = function()
                        OpenNPCEmployeeMenu()
                    end
                }
            })
        elseif Config.Target == 'qb-target' then
            exports['qb-target']:AddTargetEntity(npcEmployeePed, {
                options = {
                    {
                        type = "client",
                        icon = 'fas fa-shopping-basket',
                        label = 'Talk to Employee',
                        action = function()
                            OpenNPCEmployeeMenu()
                        end
                    }
                },
                distance = 2.5
            })
        end
    else
        -- Use ox_lib zones if not using target
        lib.zones.sphere({
            coords = vector3(npcConfig.coords.x, npcConfig.coords.y, npcConfig.coords.z),
            radius = 2.0,
            debug = Config.Debug,
            onEnter = function()
                lib.showTextUI('[E] - Talk to Employee')
            end,
            onExit = function()
                lib.hideTextUI()
            end,
            inside = function()
                if IsControlJustReleased(0, 38) then -- E key
                    OpenNPCEmployeeMenu()
                end
            end
        })
    end
end

-- Open NPC Employee Menu
function OpenNPCEmployeeMenu()
    if not Config.NPCEmployee or not Config.NPCEmployee.enabled then return end
    
    -- Check if employees are online (only if setting is enabled)
    if Config.NPCEmployee.onlyWhenNoEmployees then
        lib.callback('ez_weedshop:server:AreEmployeesOnline', false, function(employeesOnline)
            if employeesOnline then
                Bridge.Notify(Config.NPCEmployee.messages.employeesOnline, 'error')
                return
            else
                ShowNPCEmployeeShop()
            end
        end)
    else
        ShowNPCEmployeeShop()
    end
end

-- Show NPC Employee Shop
function ShowNPCEmployeeShop()
    local shopItems = {}
    
    for itemIndex, item in ipairs(Config.NPCEmployee.items) do
        table.insert(shopItems, {
            title = item.label,
            description = string.format(Config.Locale.price, item.price),
            icon = 'cannabis',
            onSelect = function()
                -- Check stock on server before purchase
                lib.callback('ez_weedshop:server:PurchaseFromNPC', false, function(success, message)
                    if success then
                        Bridge.Notify(message or Config.NPCEmployee.messages.purchaseSuccess, 'success')
                    else
                        Bridge.Notify(message or Config.NPCEmployee.messages.noStock, 'error')
                    end
                end, itemIndex)
            end
        })
    end
    
    lib.registerContext({
        id = 'ez_weedshop_npc_employee',
        title = 'Employee Shop',
        menu = 'ez_weedshop_npc_employee',
        options = shopItems
    })
    
    lib.showContext('ez_weedshop_npc_employee')
end

