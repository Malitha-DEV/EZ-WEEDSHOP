-- Client Locker Room System

-- Open Locker Room
function OpenLockerRoom()
    if not Config.LockerRoom.enabled then return end
    
    local playerData = Bridge.GetPlayerData()
    if not playerData.job or playerData.job.name ~= Config.JobName then
        Bridge.Notify('You don\'t work here!', 'error')
        return
    end
    
    lib.registerContext({
        id = 'ez_weedshop_locker',
        title = 'Locker Room',
        options = {
            {
                title = 'Change Into Work Uniform',
                description = 'Put on your work clothes',
                icon = 'shirt',
                onSelect = function()
                    ChangeIntoUniform()
                end
            },
            {
                title = 'Change Into Civilian Clothes',
                description = 'Change back to your normal clothes',
                icon = 'user',
                onSelect = function()
                    ChangeToCivilian()
                end
            }
        }
    })
    
    lib.showContext('ez_weedshop_locker')
end

-- Change Into Uniform
function ChangeIntoUniform()
    local playerPed = PlayerPedId()
    local playerData = Bridge.GetPlayerData()
    local grade = playerData.job.grade.level
    
    -- Play animation
    if Config.LockerRoom.animation then
        local anim = Config.LockerRoom.animation
        RequestAnimDict(anim.dict)
        while not HasAnimDictLoaded(anim.dict) do
            Wait(100)
        end
        
        if lib.progressBar({
            duration = anim.duration,
            label = 'Changing clothes...',
            useWhileDead = false,
            canCancel = true,
            disable = {
                car = true,
                move = true,
                combat = true
            },
            anim = {
                dict = anim.dict,
                clip = anim.anim,
                flags = anim.flags
            }
        }) then
            ClearPedTasks(playerPed)
            
            -- Get clothing for grade
            local clothing = Config.LockerRoom.clothing[grade] or Config.LockerRoom.clothing[0]
            local isMale = GetEntityModel(playerPed) == GetHashKey('mp_m_freemode_01')
            local outfit = isMale and clothing.male or clothing.female
            
            -- Apply clothing
            TriggerEvent('qb-clothing:client:loadOutfit', {outfitData = outfit})
            Bridge.Notify('You changed into your work uniform', 'success')
        else
            ClearPedTasks(playerPed)
        end
    end
end

-- Change to Civilian Clothes
function ChangeToCivilian()
    local playerPed = PlayerPedId()
    
    -- Play animation
    if Config.LockerRoom.animation then
        local anim = Config.LockerRoom.animation
        RequestAnimDict(anim.dict)
        while not HasAnimDictLoaded(anim.dict) do
            Wait(100)
        end
        
        if lib.progressBar({
            duration = anim.duration,
            label = 'Changing clothes...',
            useWhileDead = false,
            canCancel = true,
            disable = {
                car = true,
                move = true,
                combat = true
            },
            anim = {
                dict = anim.dict,
                clip = anim.anim,
                flags = anim.flags
            }
        }) then
            ClearPedTasks(playerPed)
            
            -- Load saved civilian clothes
            TriggerServerEvent('qb-clothes:loadPlayerSkin')
            Bridge.Notify('You changed into your civilian clothes', 'success')
        else
            ClearPedTasks(playerPed)
        end
    end
end

-- Setup Locker Room Location
function SetupLockerRoom()
    if not Config.LockerRoom.enabled then return end
    
    local loc = Config.LockerRoom.location
    
    if Config.UseTarget then
        if Config.Target == 'ox_target' then
            exports.ox_target:addSphereZone({
                coords = loc,
                radius = 1.5,
                debug = Config.Debug,
                options = {
                    {
                        name = 'ez_weedshop_locker',
                        icon = 'fas fa-tshirt',
                        label = 'Open Locker',
                        groups = Config.JobName,
                        onSelect = function()
                            OpenLockerRoom()
                        end
                    }
                }
            })
        elseif Config.Target == 'qb-target' then
            exports['qb-target']:AddBoxZone('ez_weedshop_locker', loc, 1.5, 1.5, {
                name = 'ez_weedshop_locker',
                heading = 0,
                debugPoly = Config.Debug,
                minZ = loc.z - 1.0,
                maxZ = loc.z + 1.0,
            }, {
                options = {
                    {
                        type = "client",
                        icon = 'fas fa-tshirt',
                        label = 'Open Locker',
                        job = Config.JobName,
                        action = function()
                            OpenLockerRoom()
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
                    lib.showTextUI('[E] - Open Locker')
                end
            end,
            onExit = function()
                lib.hideTextUI()
            end,
            inside = function()
                local playerData = Bridge.GetPlayerData()
                if playerData.job and playerData.job.name == Config.JobName then
                    if IsControlJustReleased(0, 38) then
                        OpenLockerRoom()
                    end
                end
            end
        })
    end
end

exports('OpenLockerRoom', OpenLockerRoom)
