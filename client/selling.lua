-- Player to Player / NPC Selling System
local isSelling = false
local currentBuyer = nil
local sellingZone = nil

-- Check if player is in selling zone
function IsInSellingZone()
    local playerCoords = GetEntityCoords(PlayerPedId())
    
    for _, zone in ipairs(Config.Selling.zones) do
        local distance = #(playerCoords - zone.coords)
        if distance <= zone.radius then
            return true, zone
        end
    end
    
    return false, nil
end

-- Start Selling Process
function StartSelling()
    if isSelling then
        Bridge.Notify('You are already trying to sell something', 'error')
        return
    end

    local inZone, zone = IsInSellingZone()
    if not inZone then
        Bridge.Notify(Config.Notifications.notInZone, 'error')
        return
    end

    -- Check police count
    lib.callback('ez_weedshop:server:GetPoliceCount', false, function(policeCount)
        if policeCount < Config.Selling.policeRequired then
            Bridge.Notify(string.format('Not enough police online (Required: %s)', Config.Selling.policeRequired), 'error')
            return
        end
        
        -- Check if player has sellable items
        local sellableItems = {}
        for _, item in ipairs(Config.Selling.items) do
            table.insert(sellableItems, {
                title = item.item,
                description = string.format('Price: $%s - $%s', item.price.min, item.price.max),
                icon = 'cannabis',
                onSelect = function()
                    SelectSellAmount(item.item, zone)
                end
            })
        end

        lib.registerContext({
            id = 'ez_weedshop_selling',
            title = 'Select Item to Sell',
            options = sellableItems
        })

        lib.showContext('ez_weedshop_selling')
    end)
end

-- Select amount to sell
function SelectSellAmount(itemName, zone)
    local input = lib.inputDialog('Sell ' .. itemName, {
        {type = 'number', label = 'Amount', description = 'How many do you want to sell?', required = true, min = 1, max = 100}
    })

    if not input then return end

    local amount = tonumber(input[1])
    if amount and amount > 0 then
        SellToNPC(itemName, amount, zone)
    end
end

-- Sell to NPC
function SellToNPC(itemName, amount, zone)
    isSelling = true
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    -- Find nearby ped
    local nearbyPed = GetNearbyPed(playerCoords, 10.0)
    
    if not nearbyPed then
        Bridge.Notify('No one nearby to sell to', 'error')
        isSelling = false
        return
    end

    currentBuyer = nearbyPed

    -- Make NPC look at player
    TaskTurnPedToFaceEntity(nearbyPed, playerPed, 2000)
    TaskTurnPedToFaceEntity(playerPed, nearbyPed, 2000)
    Wait(1000)

    -- Play selling animation
    if lib.progressBar({
        duration = 3000,
        label = 'Negotiating sale...',
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = true,
            move = true,
            combat = true
        },
        anim = {
            dict = Config.Animations.selling.dict,
            clip = Config.Animations.selling.anim,
            flags = Config.Animations.selling.flags
        }
    }) then
        ClearPedTasks(playerPed)
        TriggerServerEvent('ez_weedshop:server:SellItem', itemName, amount)
        
        -- Make NPC walk away
        TaskWanderStandard(nearbyPed, 10.0, 10)
        
        isSelling = false
        currentBuyer = nil
    else
        ClearPedTasks(playerPed)
        Bridge.Notify('Sale cancelled', 'error')
        isSelling = false
        currentBuyer = nil
    end
end

-- Get nearby ped
function GetNearbyPed(coords, radius)
    local peds = GetGamePool('CPed')
    
    for _, ped in ipairs(peds) do
        if ped ~= PlayerPedId() and not IsPedAPlayer(ped) and not IsPedInAnyVehicle(ped, false) then
            local pedCoords = GetEntityCoords(ped)
            local distance = #(coords - pedCoords)
            
            if distance <= radius then
                -- Check if ped is suitable (not dead, not in vehicle, etc.)
                if not IsPedDeadOrDying(ped, true) and not IsPedFleeing(ped) then
                    return ped
                end
            end
        end
    end
    
    return nil
end

-- Command to start selling
RegisterCommand('sellweed', function()
    if not Config.Selling.enabled then
        Bridge.Notify('Selling is currently disabled', 'error')
        return
    end
    
    StartSelling()
end, false)

-- Key mapping for selling (optional)
RegisterKeyMapping('sellweed', 'Sell Weed Products', 'keyboard', '')

-- Export for other resources
exports('StartSelling', StartSelling)
exports('IsInSellingZone', IsInSellingZone)

-- Create selling zone blips/markers (optional)
CreateThread(function()
    while true do
        Wait(0)
        local playerCoords = GetEntityCoords(PlayerPedId())
        local inZone = false
        
        for _, zone in ipairs(Config.Selling.zones) do
            local distance = #(playerCoords - zone.coords)
            
            if distance <= zone.radius then
                inZone = true
                
                -- Draw marker (optional)
                if Config.Debug then
                    DrawMarker(1, zone.coords.x, zone.coords.y, zone.coords.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 
                              zone.radius * 2, zone.radius * 2, 1.0, 0, 255, 0, 50, false, false, 2, false, nil, nil, false)
                end
                
                break
            end
        end
        
        if not inZone then
            Wait(1000)
        end
    end
end)

-- Police alert for nearby officers
RegisterNetEvent('ez_weedshop:client:PoliceAlertSelling', function(coords)
    local playerCoords = GetEntityCoords(PlayerPedId())
    local distance = #(playerCoords - vector3(coords.x, coords.y, coords.z))
    
    if distance <= 100.0 then
        PlaySound(-1, "Lose_1st", "GTAO_FM_Events_Soundset", 0, 0, 1)
        Bridge.Notify('Drug sale reported nearby!', 'inform', 8000)
    end
end)
