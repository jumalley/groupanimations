fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Ju'
description 'Group Animation System with ox_lib'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    'server/*.lua'
}

files {
    'locales/*.lua'
}

dependencies {
    'ox_lib',
    'ox_target'
}
