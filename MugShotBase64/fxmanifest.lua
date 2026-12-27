-- Changed by BestRP, last on 2026-12-25; MIT, like the original. Original: https://github.com/BaziForYou/MugShotBase64/tree/9fac1e8783f447666710a6518d4adef08f9cf300 - what was changed: README.md of this folder.
fx_version 'cerulean'
game 'gta5'

name "MugShotBase64"
description 'A script can convert peds mugshot image to Base64 encoding to save that as save and manage that'
author "BaziForYou#9907"

ui_page 'html/index.html'

files {
  "html/js/*", --[[bestrp:ms4]]
  "html/img/*",
  "html/index.html",
}
client_script {
  "client.lua",
}
