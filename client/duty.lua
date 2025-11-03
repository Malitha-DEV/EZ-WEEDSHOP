-- Client Duty System
local isDutyBlipCreated = false
local dutyBlip = nil

-- Toggle Duty
function ToggleDuty()
    if not Config.DutySystem.enabled then return end
    
    lib.callback('ez_weedshop:server:ToggleDuty', false, function(onDuty, jobLabel)
        if onDuty then
            Bridge.Notify('You are now on duty', 'success')
        else
            Bridge.Notify('You are now off duty', 'error')
        end
        
        -- Update blip color
        UpdateDutyBlip(onDuty)
    end)
end

-- Update Duty Blip Color
function UpdateDutyBlip(onDuty)
    if dutyBlip then
        local color = onDuty and Config.DutySystem.onDutyBlipColor or Config.DutySystem.offDutyBlipColor
        SetBlipColour(dutyBlip, color)
    end
end

-- Check if player is on duty
function IsOnDuty()
    if not Config.DutySystem.enabled then return true end
    if not Config.DutySystem.requireDutyForActions then return true end
    
    local playerData = Bridge.GetPlayerData()
    if playerData and playerData.job and playerData.job.name == Config.JobName then
        return playerData.job.onduty or false
    end
    return false
end

-- Setup Duty Location
function SetupDutyLocation()
    if not Config.DutySystem.enabled then return end
    
    local loc = Config.DutySystem.location
    
    -- Create blip
    if Config.UseBlips and Config.DutySystem.blip then
        dutyBlip = AddBlipForCoord(loc.x, loc.y, loc.z)
        SetBlipSprite(dutyBlip, Config.DutySystem.blip.sprite)
        SetBlipDisplay(dutyBlip, 4)
        SetBlipScale(dutyBlip, Config.DutySystem.blip.scale)
        SetBlipColour(dutyBlip, Config.DutySystem.offDutyBlipColor)
        SetBlipAsShortRange(dutyBlip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Config.DutySystem.blip.label)
        EndTextCommandSetBlipName(dutyBlip)
    end
    
    -- Add interaction
    if Config.UseTarget then
        if Config.Target == 'ox_target' then
            exports.ox_target:addSphereZone({
                coords = loc,
                radius = 1.5,
                debug = Config.Debug,
                options = {
                    {
                        name = 'ez_weedshop_duty',
                        icon = 'fas fa-clock',
                        label = 'Toggle Duty',
                        groups = Config.JobName,
                        onSelect = function()
                            ToggleDuty()
                        end
                    }
                }
            })
        elseif Config.Target == 'qb-target' then
            exports['qb-target']:AddBoxZone('ez_weedshop_duty', loc, 1.5, 1.5, {
                name = 'ez_weedshop_duty',
                heading = 0,
                debugPoly = Config.Debug,
                minZ = loc.z - 1.0,
                maxZ = loc.z + 1.0,
            }, {
                options = {
                    {
                        type = "client",
                        icon = 'fas fa-clock',
                        label = 'Toggle Duty',
                        job = Config.JobName,
                        action = function()
                            ToggleDuty()
                        end
                    }
                },
                distance = 2.0
            })
        end
    else
        lib.zones.sphere({
            coords = loc,
            radius = 1.5,
            debug = Config.Debug,
            onEnter = function()
                local playerData = Bridge.GetPlayerData()
                if playerData.job and playerData.job.name == Config.JobName then
                    lib.showTextUI('[E] - Toggle Duty')
                end
            end,
            onExit = function()
                lib.hideTextUI()
            end,
            inside = function()
                local playerData = Bridge.GetPlayerData()
                if playerData.job and playerData.job.name == Config.JobName then
                    if IsControlJustReleased(0, 38) then
                        ToggleDuty()
                    end
                end
            end
        })
    end
end

-- Export functions
exports('IsOnDuty', IsOnDuty)
exports('ToggleDuty', ToggleDuty)
