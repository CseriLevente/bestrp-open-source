-- Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_storerobbery/tree/9ba1cc7f76644a98d0819a8c2bb22aa6f3310822 - what was changed: README.md of this folder.
fx_version 'cerulean'
game 'gta5'

description 'qbx_storerobbery'
repository 'https://github.com/Qbox-project/qbx_storerobbery'
version '1.0.0'

ox_lib 'locale'

shared_scripts {
    '@ox_lib/init.lua',
    '@qbx_core/modules/lib.lua',
}

client_script 'client/main.lua'
server_script 'server/main.lua'

ui_page 'html/index.html'

files {
    'locales/*.json',
    'config/client.lua',
    'config/shared.lua',
    'html/index.html' --[[bestrp:lk1]]
}

lua54 'yes'
use_experimental_fxv2_oal 'yes'
