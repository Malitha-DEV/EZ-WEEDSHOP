-- Framework Bridge for QB-Core/QBox/ESX Compatibility
-- Inspired by community_bridge pattern

Bridge = {}
Bridge.Framework = nil
Bridge.FrameworkName = nil

-- Auto-detect or use configured framework
local function DetectFramework()
    if Config.Framework ~= 'auto' then
        return Config.Framework
    end

    if GetResourceState('qb-core') == 'started' or GetResourceState('qb-core') == 'starting' then
        return 'qb-core'
    elseif GetResourceState('qbx_core') == 'started' or GetResourceState('qbx_core') == 'starting' then
        return 'qbx_core'
    elseif GetResourceState('es_extended') == 'started' or GetResourceState('es_extended') == 'starting' then
        return 'esx'
    end

    return 'qb-core' -- Default fallback
end

-- Initialize Framework
function Bridge.InitFramework()
    Bridge.FrameworkName = DetectFramework()
    
    if Bridge.FrameworkName == 'qb-core' then
        Bridge.Framework = exports['qb-core']:GetCoreObject()
    elseif Bridge.FrameworkName == 'qbx_core' then
        Bridge.Framework = exports.qbx_core
    elseif Bridge.FrameworkName == 'esx' then
        Bridge.Framework = exports['es_extended']:getSharedObject()
    end

    if Config.Debug then
        print('[EZ-WeedShop] Framework detected: ' .. Bridge.FrameworkName)
    end
end

-- Player Functions
if IsDuplicityVersion() then -- SERVER SIDE
    function Bridge.GetPlayer(source)
        if Bridge.FrameworkName == 'qb-core' then
            return Bridge.Framework.Functions.GetPlayer(source)
        elseif Bridge.FrameworkName == 'qbx_core' then
            return exports.qbx_core:GetPlayer(source)
        elseif Bridge.FrameworkName == 'esx' then
            return Bridge.Framework.GetPlayerFromId(source)
        end
    end

    function Bridge.GetPlayerMoney(source, moneyType)
        local player = Bridge.GetPlayer(source)
        if not player then return 0 end

        moneyType = moneyType or 'cash'

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            return player.PlayerData.money[moneyType] or 0
        elseif Bridge.FrameworkName == 'esx' then
            if moneyType == 'cash' then
                return player.getMoney()
            elseif moneyType == 'bank' then
                return player.getAccount('bank').money
            end
        end
        return 0
    end

    function Bridge.AddMoney(source, moneyType, amount)
        local player = Bridge.GetPlayer(source)
        if not player then return false end

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            player.Functions.AddMoney(moneyType, amount)
            return true
        elseif Bridge.FrameworkName == 'esx' then
            if moneyType == 'cash' then
                player.addMoney(amount)
            elseif moneyType == 'bank' then
                player.addAccountMoney('bank', amount)
            end
            return true
        end
        return false
    end

    function Bridge.RemoveMoney(source, moneyType, amount)
        local player = Bridge.GetPlayer(source)
        if not player then return false end

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            player.Functions.RemoveMoney(moneyType, amount)
            return true
        elseif Bridge.FrameworkName == 'esx' then
            if moneyType == 'cash' then
                player.removeMoney(amount)
            elseif moneyType == 'bank' then
                player.removeAccountMoney('bank', amount)
            end
            return true
        end
        return false
    end

    function Bridge.GetIdentifier(source)
        local player = Bridge.GetPlayer(source)
        if not player then return nil end

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            return player.PlayerData.citizenid
        elseif Bridge.FrameworkName == 'esx' then
            return player.identifier
        end
    end

    function Bridge.GetPlayerName(source)
        local player = Bridge.GetPlayer(source)
        if not player then return 'Unknown' end

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            return player.PlayerData.charinfo.firstname .. ' ' .. player.PlayerData.charinfo.lastname
        elseif Bridge.FrameworkName == 'esx' then
            return player.getName()
        end
        return 'Unknown'
    end

    function Bridge.GetJob(source)
        local player = Bridge.GetPlayer(source)
        if not player then return nil end

        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            return player.PlayerData.job
        elseif Bridge.FrameworkName == 'esx' then
            return player.getJob()
        end
    end

else -- CLIENT SIDE
    function Bridge.GetPlayerData()
        if Bridge.FrameworkName == 'qb-core' then
            return Bridge.Framework.Functions.GetPlayerData()
        elseif Bridge.FrameworkName == 'qbx_core' then
            return exports.qbx_core:GetPlayerData()
        elseif Bridge.FrameworkName == 'esx' then
            return Bridge.Framework.GetPlayerData()
        end
    end

    function Bridge.IsPlayerLoaded()
        if Bridge.FrameworkName == 'qb-core' then
            return LocalPlayer.state.isLoggedIn
        elseif Bridge.FrameworkName == 'qbx_core' then
            return LocalPlayer.state.isLoggedIn
        elseif Bridge.FrameworkName == 'esx' then
            return Bridge.Framework.IsPlayerLoaded()
        end
        return false
    end
end

-- Notification System
function Bridge.Notify(source, message, type, duration)
    duration = duration or 5000
    type = type or 'info'

    if IsDuplicityVersion() then -- Server
        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            TriggerClientEvent('QBCore:Notify', source, message, type, duration)
        elseif Bridge.FrameworkName == 'esx' then
            TriggerClientEvent('esx:showNotification', source, message)
        else
            TriggerClientEvent('ox_lib:notify', source, {
                description = message,
                type = type,
                duration = duration
            })
        end
    else -- Client
        if Bridge.FrameworkName == 'qb-core' or Bridge.FrameworkName == 'qbx_core' then
            Bridge.Framework.Functions.Notify(message, type, duration)
        elseif Bridge.FrameworkName == 'esx' then
            Bridge.Framework.ShowNotification(message)
        else
            lib.notify({
                description = message,
                type = type,
                duration = duration
            })
        end
    end
end

-- Inventory Bridge
function Bridge.AddItem(source, item, amount, metadata)
    if Config.Inventory == 'ox_inventory' then
        return exports.ox_inventory:AddItem(source, item, amount, metadata)
    elseif Config.Inventory == 'qb-inventory' then
        local player = Bridge.GetPlayer(source)
        return player.Functions.AddItem(item, amount, false, metadata)
    elseif Config.Inventory == 'ps-inventory' then
        return exports['ps-inventory']:AddItem(source, item, amount, false, metadata)
    end
    return false
end

function Bridge.RemoveItem(source, item, amount)
    if Config.Inventory == 'ox_inventory' then
        return exports.ox_inventory:RemoveItem(source, item, amount)
    elseif Config.Inventory == 'qb-inventory' then
        local player = Bridge.GetPlayer(source)
        return player.Functions.RemoveItem(item, amount)
    elseif Config.Inventory == 'ps-inventory' then
        return exports['ps-inventory']:RemoveItem(source, item, amount)
    end
    return false
end

function Bridge.GetItemCount(source, item)
    if Config.Inventory == 'ox_inventory' then
        return exports.ox_inventory:GetItemCount(source, item)
    elseif Config.Inventory == 'qb-inventory' then
        local player = Bridge.GetPlayer(source)
        local itemData = player.Functions.GetItemByName(item)
        return itemData and itemData.amount or 0
    elseif Config.Inventory == 'ps-inventory' then
        return exports['ps-inventory']:GetItemCount(source, item)
    end
    return 0
end

-- Police Functions
function Bridge.GetPoliceCount()
    local count = 0
    local players = GetPlayers()
    
    for _, playerId in ipairs(players) do
        local job = Bridge.GetJob(playerId)
        if job and (job.name == Config.PoliceAlert.job or job.name == 'police') then
            count = count + 1
        end
    end
    
    return count
end

function Bridge.AlertPolice(coords, message)
    if not Config.PoliceAlert.enabled then return end

    if Config.PoliceAlert.dispatch == 'ps-dispatch' then
        exports['ps-dispatch']:SuspiciousActivity()
    elseif Config.PoliceAlert.dispatch == 'cd_dispatch' then
        local data = exports['cd_dispatch']:GetPlayerInfo()
        TriggerServerEvent('cd_dispatch:AddNotification', {
            job_table = {'police'},
            coords = coords,
            title = '10-31 - Suspicious Activity',
            message = message or 'Suspicious drug activity reported',
            flash = 0,
            unique_id = tostring(math.random(0000000, 9999999)),
            blip = {
                sprite = 496,
                scale = 1.0,
                colour = 1,
                flashes = false,
                text = '10-31 - Suspicious Activity',
                time = (5 * 60 * 1000),
                sound = 1,
            }
        })
    else
        -- Basic police alert
        TriggerServerEvent('ez_weedshop:server:AlertPolice', coords, message)
    end
end

-- Initialize on resource start
CreateThread(function()
    Bridge.InitFramework()
end)

return Bridge
