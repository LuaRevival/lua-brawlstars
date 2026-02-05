# It's *the* Brawl Stars API wrapper for Lua

Do you want a *modularized* library that allows you to use it **procedurally** and in a **object-oriented way**? 

*lua-brawlstars* will fix your problem and make it unbelievably easy to access all types of game data. Let's look at some quick snippets of code to prove this!

## This code should be enough to understand how easy it is

```
local BrawlAPI = require("brawlstars")
local bs = BrawlAPI.new() -- It either uses the BRAWL_STARS_API_KEY environment variable or a string parameter

local player = bs:get_player("#2LJ0LLP0RP")
print(player:get_name()) --> waitWhat

local global_rankings = bs:get_player_rankings("global", 200) -- Get the top 200 players globally
for place, player in pairs(global_rankings) do 
   print(place, player["name"]) --> Print the leaderboard place and the player's name
end
```

Here's another sample regarding gamemodes:

```
local BrawlAPI = require("brawlstars")
local bs = BrawlAPI.new()

local gamemodes = bs:get_gamemodes()

for _, gamemode in pairs(gamemodes) do
   print(gamemode["name"]) --> Print the name of each gamemode from gamemodes
end
```

## Installation

### LuaRocks 

The simplest way of installing this library and ensure that all dependencies are properly installed is via **LuaRocks**, the *de facto* repository and package manager of Lua modules.

`luarocks install brawlstars`

### Manually

Manual installation will require the manual installation of all dependencies... *namely lua-http*. You will need to install the program from source and that's it.

It is *pure Lua*. It doesn't use any C meaning that it doesn't need any compilation assuming you have all dependencies beforehand!

## Some things you need to be aware of before using

- To safely use the API, please set a environment variable with the name *`BRAWL_STARS_API_KEY`*. It will allow you to **stop passing the key around**. Not only that, it also takes priority ensuring that it will always be used before a supplied key. It will also *prevent* a lot of hassle when using it procedurally.
- It uses *`lua-http`* and according to lua-http's dependencies, it uses cqueues. cqueues doesn't support **Microsoft Windows operating systems**.

