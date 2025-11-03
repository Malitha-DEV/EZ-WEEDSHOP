fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'EZ WeedShop'
description 'Advanced Cannabis Shop System with Weed Picking, Crafting, and Player Trading'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'bridge.lua',
    'config.lua',
    'shared/*.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/*.lua'
}

dependencies {
    'ox_lib',
    'ox_target', -- or qb-target
    'ox_inventory' -- or qb-inventory
}

-- Optional dependencies based on your framework
-- 'qb-core' or 'qbx_core' or 'es_extended'
