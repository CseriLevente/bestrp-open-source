-- Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_seatbelt/tree/05d4d47a23c92f594efba0d43b2b87777fbf7d73 - what was changed: README.md of this folder.
fx_version 'cerulean'
game 'gta5'

description 'qbx_seatbelt'
repository 'https://github.com/Qbox-project/qbx_seatbelt'
version '1.0.0'

ox_lib 'locale'
shared_script '@ox_lib/init.lua'

client_scripts {
    '@qbx_core/modules/lib.lua',
    'client/main.lua'
}

server_script 'server/main.lua'

files {
    'locales/*.json',
    'config/*.lua'
} --[[bestrp:sb2]]

lua54 'yes'
use_experimental_fxv2_oal 'yes'