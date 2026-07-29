fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'RX Framework'
description 'NPC loot system for RX Framework'
version '1.0.0'

shared_scripts {
    '@rx-core/shared/locale.lua',
    'config/config.lua',
    'shared/debug.lua',
    'locales/en.lua',
    'locales/*.lua',
}

dependencies {
    'rx-core',
    'rx-inventory',
    'progressbar',
}

client_script 'client/main.lua'
server_script 'server/main.lua'
