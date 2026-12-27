-- Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/project-error/npwd/tree/3.16.0 - what was changed: README.md of this folder.
fx_version("cerulean")
game("gta5")
description("js runtime monkaW")
authors({ "itschip", "erik-sn", "TasoOneAsia", "kidz", "RockySouthpaw", "SamShanks", "c-wide", "mojito" })
version("3.15.1-beta.2")
client_scripts({
	"dist/game/client/client.js",
	"dist/game/client/*.lua",
})

server_script({
	-- This is a file that lives purely in source code and isn't compiled alongside
	-- rest of the release. It's used to detect whether a user can read or not.
	"dist/game/server/server.js",
})

ui_page("dist/html/index.html")

files({
	"config.json",
	"dist/html/index.html",
	--[[bestrp:np1]]
})

dependency({
	"screenshot-basic",
	"pma-voice",
})
