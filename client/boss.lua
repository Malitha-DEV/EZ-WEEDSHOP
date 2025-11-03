-- Client Boss Menu System

-- Open Boss Menu
function OpenBossMenu()
    if not Config.BossMenu.enabled then return end
    
    local playerData = Bridge.GetPlayerData()
    if not playerData.job or playerData.job.name ~= Config.JobName then
        Bridge.Notify('You don\'t work here!', 'error')
        return
    end
    
    if playerData.job.grade.level < Config.BossMenu.minGrade then
        Bridge.Notify('You don\'t have permission to access this', 'error')
        return
    end
    
    lib.registerContext({
        id = 'ez_weedshop_boss',
        title = 'Boss Menu',
        options = {
            {
                title = 'Society Management',
                description = 'Manage company finances',
                icon = 'money-bill',
                arrow = true,
                onSelect = function()
                    OpenSocietyMenu()
                end
            },
            {
                title = 'Employee Management',
                description = 'Hire, fire, and manage employees',
                icon = 'users',
                arrow = true,
                onSelect = function()
                    OpenEmployeeMenu()
                end
            }
        }
    })
    
    lib.showContext('ez_weedshop_boss')
end

-- Open Society Menu
function OpenSocietyMenu()
    lib.callback('ez_weedshop:server:GetSocietyMoney', false, function(societyMoney)
        lib.registerContext({
            id = 'ez_weedshop_society',
            title = 'Society Management',
            menu = 'ez_weedshop_boss',
            options = {
                {
                    title = 'Society Balance',
                    description = string.format('$%s', societyMoney),
                    icon = 'wallet',
                    readOnly = true
                },
                {
                    title = 'Deposit Money',
                    description = 'Deposit cash into society account',
                    icon = 'arrow-down',
                    onSelect = function()
                        DepositMoney()
                    end
                },
                {
                    title = 'Withdraw Money',
                    description = 'Withdraw cash from society account',
                    icon = 'arrow-up',
                    onSelect = function()
                        WithdrawMoney()
                    end
                },
                Config.BossMenu.society.enableLaundering and {
                    title = 'Launder Money',
                    description = string.format('Fee: %s%%', Config.BossMenu.society.launderingFee * 100),
                    icon = 'hand-holding-usd',
                    onSelect = function()
                        LaunderMoney()
                    end
                } or nil
            }
        })
        
        lib.showContext('ez_weedshop_society')
    end)
end

-- Deposit Money
function DepositMoney()
    local input = lib.inputDialog('Deposit Money', {
        {type = 'number', label = 'Amount', description = 'Amount to deposit', required = true, min = 1}
    })
    
    if input then
        TriggerServerEvent('ez_weedshop:server:DepositMoney', input[1])
    end
end

-- Withdraw Money
function WithdrawMoney()
    local input = lib.inputDialog('Withdraw Money', {
        {type = 'number', label = 'Amount', description = 'Amount to withdraw', required = true, min = 1}
    })
    
    if input then
        TriggerServerEvent('ez_weedshop:server:WithdrawMoney', input[1])
    end
end

-- Launder Money
function LaunderMoney()
    local input = lib.inputDialog('Launder Money', {
        {type = 'number', label = 'Amount', description = 'Amount of black money to launder', required = true, min = 1}
    })
    
    if input then
        TriggerServerEvent('ez_weedshop:server:LaunderMoney', input[1])
    end
end

-- Open Employee Menu
function OpenEmployeeMenu()
    lib.registerContext({
        id = 'ez_weedshop_employee',
        title = 'Employee Management',
        menu = 'ez_weedshop_boss',
        options = {
            {
                title = 'Hire Employee',
                description = 'Hire a nearby player',
                icon = 'user-plus',
                onSelect = function()
                    HireEmployee()
                end
            },
            {
                title = 'Fire Employee',
                description = 'Fire a current employee',
                icon = 'user-minus',
                onSelect = function()
                    FireEmployee()
                end
            },
            {
                title = 'Promote Employee',
                description = 'Promote an employee',
                icon = 'arrow-up',
                onSelect = function()
                    PromoteEmployee()
                end
            },
            {
                title = 'Demote Employee',
                description = 'Demote an employee',
                icon = 'arrow-down',
                onSelect = function()
                    DemoteEmployee()
                end
            }
        }
    })
    
    lib.showContext('ez_weedshop_employee')
end

-- Hire Employee
function HireEmployee()
    lib.callback('ez_weedshop:server:GetNearbyPlayers', false, function(players)
        if #players == 0 then
            Bridge.Notify('No players nearby', 'error')
            return
        end
        
        local options = {}
        for _, player in ipairs(players) do
            table.insert(options, {
                title = player.name,
                description = string.format('ID: %s | Distance: %.1fm', player.id, player.distance),
                icon = 'user',
                onSelect = function()
                    TriggerServerEvent('ez_weedshop:server:HirePlayer', player.id)
                end
            })
        end
        
        lib.registerContext({
            id = 'ez_weedshop_hire',
            title = 'Select Player to Hire',
            menu = 'ez_weedshop_employee',
            options = options
        })
        
        lib.showContext('ez_weedshop_hire')
    end)
end

-- Fire Employee
function FireEmployee()
    lib.callback('ez_weedshop:server:GetEmployees', false, function(employees)
        if #employees == 0 then
            Bridge.Notify('No employees found', 'error')
            return
        end
        
        local options = {}
        for _, employee in ipairs(employees) do
            table.insert(options, {
                title = employee.name,
                description = string.format('Grade: %s', employee.grade),
                icon = 'user',
                onSelect = function()
                    TriggerServerEvent('ez_weedshop:server:FirePlayer', employee.id)
                end
            })
        end
        
        lib.registerContext({
            id = 'ez_weedshop_fire',
            title = 'Select Employee to Fire',
            menu = 'ez_weedshop_employee',
            options = options
        })
        
        lib.showContext('ez_weedshop_fire')
    end)
end

-- Promote Employee
function PromoteEmployee()
    lib.callback('ez_weedshop:server:GetEmployees', false, function(employees)
        if #employees == 0 then
            Bridge.Notify('No employees found', 'error')
            return
        end
        
        local options = {}
        for _, employee in ipairs(employees) do
            table.insert(options, {
                title = employee.name,
                description = string.format('Current Grade: %s', employee.grade),
                icon = 'arrow-up',
                onSelect = function()
                    TriggerServerEvent('ez_weedshop:server:PromotePlayer', employee.id)
                end
            })
        end
        
        lib.registerContext({
            id = 'ez_weedshop_promote',
            title = 'Select Employee to Promote',
            menu = 'ez_weedshop_employee',
            options = options
        })
        
        lib.showContext('ez_weedshop_promote')
    end)
end

-- Demote Employee
function DemoteEmployee()
    lib.callback('ez_weedshop:server:GetEmployees', false, function(employees)
        if #employees == 0 then
            Bridge.Notify('No employees found', 'error')
            return
        end
        
        local options = {}
        for _, employee in ipairs(employees) do
            table.insert(options, {
                title = employee.name,
                description = string.format('Current Grade: %s', employee.grade),
                icon = 'arrow-down',
                onSelect = function()
                    TriggerServerEvent('ez_weedshop:server:DemotePlayer', employee.id)
                end
            })
        end
        
        lib.registerContext({
            id = 'ez_weedshop_demote',
            title = 'Select Employee to Demote',
            menu = 'ez_weedshop_employee',
            options = options
        })
        
        lib.showContext('ez_weedshop_demote')
    end)
end

-- Setup Boss Menu Location
function SetupBossMenu()
    if not Config.BossMenu.enabled then return end
    
    local loc = Config.BossMenu.location
    
    if Config.UseTarget then
        if Config.Target == 'ox_target' then
            exports.ox_target:addSphereZone({
                coords = loc,
                radius = 1.5,
                debug = Config.Debug,
                options = {
                    {
                        name = 'ez_weedshop_boss',
                        icon = 'fas fa-briefcase',
                        label = 'Boss Menu',
                        groups = {[Config.JobName] = Config.BossMenu.minGrade},
                        onSelect = function()
                            OpenBossMenu()
                        end
                    }
                }
            })
        elseif Config.Target == 'qb-target' then
            exports['qb-target']:AddBoxZone('ez_weedshop_boss', loc, 1.5, 1.5, {
                name = 'ez_weedshop_boss',
                heading = 0,
                debugPoly = Config.Debug,
                minZ = loc.z - 1.0,
                maxZ = loc.z + 1.0,
            }, {
                options = {
                    {
                        type = "client",
                        icon = 'fas fa-briefcase',
                        label = 'Boss Menu',
                        job = {[Config.JobName] = Config.BossMenu.minGrade},
                        action = function()
                            OpenBossMenu()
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
                if playerData.job and playerData.job.name == Config.JobName and playerData.job.grade.level >= Config.BossMenu.minGrade then
                    lib.showTextUI('[E] - Boss Menu')
                end
            end,
            onExit = function()
                lib.hideTextUI()
            end,
            inside = function()
                local playerData = Bridge.GetPlayerData()
                if playerData.job and playerData.job.name == Config.JobName and playerData.job.grade.level >= Config.BossMenu.minGrade then
                    if IsControlJustReleased(0, 38) then
                        OpenBossMenu()
                    end
                end
            end
        })
    end
end

exports('OpenBossMenu', OpenBossMenu)
