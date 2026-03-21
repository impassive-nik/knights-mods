-- Init file of "Heroes" mod

mod.RegisterMod { name = "heroes", version = "0.1" }
base = require("base")
toolbox = require("toolbox")

dofile("config.lua")
dofile("data.lua")
dofile("funcs.lua")
dofile("assets.lua")
dofile("items.lua")
dofile("mobs.lua")
dofile("menu.lua")
