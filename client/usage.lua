-- Bong, Vape, Joint, and All Consumable Items Usage System
local isUnderEffect = false
local currentEffect = nil
local effectEndTime = 0
local activeEffects = {} -- Track multiple effect types

-- Generic Use Item Function
local function UseConsumableItem(itemName, itemType)
    if isUnderEffect then
        Bridge.Notify(Config.Notifications.alreadyUsing, 'error')
        return
    end

    local config = Config.Effects[itemName]
    if not config then
        Bridge.Notify('This item has no effects configured', 'error')
        return
    end

    local playerPed = PlayerPedId()

    -- Choose animation based on item type
    local animDict, animName, duration, propModel, propPlacement
    
    if itemType == 'joint' or itemType == 'blunt' then
        animDict = "amb@world_human_smoking@male@male_a@enter"
        animName = "enter"
        duration = 10000
        propModel = 'prop_cs_ciggy_01'
        propPlacement = {0.015, 0.009, 0.003, 55.0, 0.0, 110.0}
    elseif itemType == 'vape' then
        animDict = Config.Animations.vape.dict
        animName = Config.Animations.vape.anim
        duration = 8000
        propModel = 'prop_vape_01'
        propPlacement = {0.010, 0.0, 0.0, 50.0, 0.0, -80.0}
    elseif itemType == 'bong' then
        animDict = Config.Animations.bong.dict
        animName = Config.Animations.bong.anim
        duration = 15000
        propModel = 'prop_bong_01'
        propPlacement = nil -- Place on ground
    elseif itemType == 'edible' then
        animDict = "mp_player_inteat@burger"
        animName = "mp_player_int_eat_burger"
        duration = 5000
        propModel = nil
    elseif itemType == 'drink' then
        animDict = "mp_player_intdrink"
        animName = "loop_bottle"
        duration = 5000
        propModel = 'prop_ld_flow_bottle'
        propPlacement = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0}
    elseif itemType == 'medical' then
        animDict = "mp_player_intdrink"
        animName = "loop_bottle"
        duration = 3000
        propModel = nil
    else
        -- Default animation
        animDict = "mp_player_inteat@burger"
        animName = "mp_player_int_eat_burger"
        duration = 3000
    end

    -- Load animation
    if animDict then
        RequestAnimDict(animDict)
        while not HasAnimDictLoaded(animDict) do
            Wait(100)
        end
    end

    -- Create prop if needed
    local prop = nil
    if propModel then
        RequestModel(GetHashKey(propModel))
        while not HasModelLoaded(GetHashKey(propModel)) do
            Wait(100)
        end
        
        prop = CreateObject(GetHashKey(propModel), 0, 0, 0, true, true, true)
        
        if propPlacement then
            AttachEntityToEntity(prop, playerPed, GetPedBoneIndex(playerPed, 47419), 
                propPlacement[1], propPlacement[2], propPlacement[3], 
                propPlacement[4], propPlacement[5], propPlacement[6], 
                true, true, false, true, 1, true)
        else
            -- Place on ground for bong
            local coords = GetEntityCoords(playerPed)
            SetEntityCoords(prop, coords.x, coords.y, coords.z - 1.0)
            PlaceObjectOnGroundProperly(prop)
        end
    end

    -- Play animation
    if animDict and animName then
        TaskPlayAnim(playerPed, animDict, animName, 8.0, 8.0, -1, 49, 0, false, false, false)
    end

    -- Progress bar
    local progressLabel = 'Using ' .. (config.label or itemName)
    if config.delayed and config.delayed > 0 then
        progressLabel = 'Consuming ' .. (config.label or itemName)
    end

    if lib.progressBar({
        duration = duration,
        label = progressLabel,
        useWhileDead = false,
        canCancel = true,
        disable = {
            car = false,
            move = itemType == 'bong',
            combat = true
        }
    }) then
        -- Cleanup
        if prop then DeleteEntity(prop) end
        ClearPedTasks(playerPed)
        
        -- Remove item on server
        TriggerServerEvent('ez_weedshop:server:ConsumeItem', itemName)
        
        -- Apply effects (with delay if configured)
        if config.delayed and config.delayed > 0 then
            Bridge.Notify('You feel something coming on...', 'info')
            Wait(config.delayed)
        end
        
        ApplyDrugEffect(config, itemName)
        
        -- Success notification
        local successMsg = 'You feel the effects...'
        if config.medicalEffect then
            successMsg = 'You feel relief...'
        elseif config.energized then
            successMsg = 'You feel energized!'
        elseif config.calming then
            successMsg = 'You feel calm and relaxed...'
        end
        Bridge.Notify(successMsg, 'success')
    else
        if prop then DeleteEntity(prop) end
        ClearPedTasks(playerPed)
        Bridge.Notify('Cancelled', 'error')
    end
end



-- Apply Drug Effects with Advanced Features
function ApplyDrugEffect(config, effectType)
    if config.utility or config.document or config.clothing then
        -- Non-consumable items, just notify
        Bridge.Notify('Item equipped/used', 'success')
        return
    end

    isUnderEffect = true
    currentEffect = effectType
    effectEndTime = GetGameTimer() + config.duration
    activeEffects = {}

    local playerPed = PlayerPedId()

    -- Apply screen effect
    if config.screenEffect then
        StartScreenEffect(config.screenEffect, 0, true)
        activeEffects.screenEffect = config.screenEffect
    end

    -- Apply walk style
    if config.walkStyle then
        RequestAnimSet(config.walkStyle)
        while not HasAnimSetLoaded(config.walkStyle) do
            Wait(100)
        end
        SetPedMovementClipset(playerPed, config.walkStyle, 1.0)
        activeEffects.walkStyle = true
    end

    -- Apply speed boost
    if config.speedBoost then
        SetPedMoveRateOverride(playerPed, config.speedBoost)
        activeEffects.speedBoost = config.speedBoost
    end

    -- Apply stamina boost
    if config.staminaBoost then
        SetPlayerSprint(PlayerId(), true)
        activeEffects.staminaBoost = true
    end

    -- Store damage reduction
    if config.damageReduction then
        activeEffects.damageReduction = config.damageReduction
    end

    -- Health regeneration over time
    CreateThread(function()
        if config.healthRegen and config.healthRegen > 0 then
            local healInterval = config.duration / config.healthRegen
            local currentHealth = GetEntityHealth(playerPed)
            local maxHealth = GetEntityMaxHealth(playerPed)
            
            for i = 1, config.healthRegen do
                if not isUnderEffect then break end
                Wait(healInterval)
                
                currentHealth = GetEntityHealth(playerPed)
                if currentHealth > 0 and currentHealth < maxHealth then
                    SetEntityHealth(playerPed, math.min(currentHealth + 1, maxHealth))
                end
            end
        end
    end)

    -- Armor regeneration over time
    CreateThread(function()
        if config.armorRegen and config.armorRegen > 0 then
            local armorInterval = config.duration / config.armorRegen
            
            for i = 1, config.armorRegen do
                if not isUnderEffect then break end
                Wait(armorInterval)
                
                local currentArmor = GetPedArmour(playerPed)
                if currentArmor < 100 then
                    SetPedArmour(playerPed, math.min(currentArmor + 1, 100))
                end
            end
        end
    end)

    -- Stamina regeneration for stamina boost items
    if config.staminaBoost then
        CreateThread(function()
            while isUnderEffect and GetGameTimer() < effectEndTime do
                Wait(1000)
                RestorePlayerStamina(PlayerId(), 1.0)
            end
        end)
    end

    -- Apply hunger/thirst values if present
    if config.foodValue and config.foodValue > 0 then
        -- QB-Core/QBox hunger system
        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            TriggerServerEvent('QBCore:Server:SetMetaData', 'hunger', config.foodValue)
        end
    end

    if config.thirstValue and config.thirstValue > 0 then
        -- QB-Core/QBox thirst system
        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            TriggerServerEvent('QBCore:Server:SetMetaData', 'thirst', config.thirstValue)
        end
    end

    -- Remove stress (if using stress system)
    if config.removeStress and config.removeStress > 0 then
        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            TriggerServerEvent('hud:server:RelieveStress', config.removeStress)
        end
    end

    -- Damage reduction handler
    if config.damageReduction then
        CreateThread(function()
            while isUnderEffect and GetGameTimer() < effectEndTime do
                Wait(0)
                SetPlayerWeaponDamageModifier(PlayerId(), config.damageReduction)
            end
        end)
    end

    -- Monitor effect duration
    CreateThread(function()
        while GetGameTimer() < effectEndTime do
            Wait(1000)
            
            -- Show remaining time (optional)
            if Config.Debug then
                local remaining = math.ceil((effectEndTime - GetGameTimer()) / 1000)
                print(string.format('[Effect: %s] %s seconds remaining', effectType, remaining))
            end
        end
        
        RemoveDrugEffect()
    end)
end

-- Remove Drug Effects
function RemoveDrugEffect()
    isUnderEffect = false
    local playerPed = PlayerPedId()

    -- Stop screen effect
    if activeEffects.screenEffect then
        StopScreenEffect(activeEffects.screenEffect)
    end

    -- Reset walk style
    if activeEffects.walkStyle then
        ResetPedMovementClipset(playerPed, 0.0)
    end

    -- Reset speed boost
    if activeEffects.speedBoost then
        SetPedMoveRateOverride(playerPed, 1.0)
    end

    -- Reset damage modifier
    if activeEffects.damageReduction then
        SetPlayerWeaponDamageModifier(PlayerId(), 1.0)
    end

    currentEffect = nil
    effectEndTime = 0
    activeEffects = {}

    Bridge.Notify('The effects are wearing off...', 'info')
end

-- Register Events for All Consumable Items
RegisterNetEvent('ez_weedshop:client:UseJoint', function(strainType)
    local itemName = strainType and ('joint_' .. strainType) or 'joint'
    UseConsumableItem(itemName, 'joint')
end)

RegisterNetEvent('ez_weedshop:client:UseBong', function()
    UseConsumableItem('bong', 'bong')
end)

RegisterNetEvent('ez_weedshop:client:UseVape', function()
    UseConsumableItem('vape_cart', 'vape')
end)

RegisterNetEvent('ez_weedshop:client:UseEdible', function(edibleType)
    UseConsumableItem(edibleType, 'edible')
end)

RegisterNetEvent('ez_weedshop:client:UseDrink', function(drinkType)
    UseConsumableItem(drinkType, 'drink')
end)

RegisterNetEvent('ez_weedshop:client:UseMedical', function(medicalType)
    UseConsumableItem(medicalType, 'medical')
end)

-- Generic use item event
RegisterNetEvent('ez_weedshop:client:UseItem', function(itemName, itemType)
    UseConsumableItem(itemName, itemType or 'generic')
end)

-- Server handler for consuming items
RegisterServerEvent('ez_weedshop:server:ConsumeItem')
AddEventHandler('ez_weedshop:server:ConsumeItem', function(itemName)
    local src = source
    
    if Bridge.GetItemCount(src, itemName) > 0 then
        Bridge.RemoveItem(src, itemName, 1)
    end
end)

-- Commands for testing
RegisterCommand('usejoint', function()
    TriggerEvent('ez_weedshop:client:UseJoint')
end, false)

RegisterCommand('usebong', function()
    TriggerEvent('ez_weedshop:client:UseBong')
end, false)

RegisterCommand('usevape', function()
    TriggerEvent('ez_weedshop:client:UseVape')
end, false)

-- Export functions
exports('UseJoint', function()
    TriggerEvent('ez_weedshop:client:UseJoint')
end)

exports('UseBong', function()
    TriggerEvent('ez_weedshop:client:UseBong')
end)

exports('UseVape', function()
    TriggerEvent('ez_weedshop:client:UseVape')
end)

exports('IsUnderEffect', function()
    return isUnderEffect
end)

exports('GetCurrentEffect', function()
    return currentEffect
end)

-- Cleanup on death
AddEventHandler('gameEventTriggered', function(name, args)
    if name == 'CEventNetworkEntityDamage' then
        local playerPed = PlayerPedId()
        if args[1] == playerPed and IsEntityDead(playerPed) then
            if isUnderEffect then
                RemoveDrugEffect()
            end
        end
    end
end)

-- Cleanup on resource stop
AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        if isUnderEffect then
            RemoveDrugEffect()
        end
    end
end)
