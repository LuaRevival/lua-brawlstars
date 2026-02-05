#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to players

local module = {}
local internals = require("brawlstars.internals")
local http_utils = require("http.util")

local encode = http_utils.encodeURIComponent
local get_api_key = internals.get_api_key
local BASE_API_URL = internals.BASE_API_URL

function module.request_player(player, battle_log, api_key)
   if not player then
      error("You need to define a valid player.")
   end

   player = encode(player); api_key = get_api_key(api_key)

   local PLAYER_API_URL = BASE_API_URL .. "players/" .. player
   if battle_log then
      PLAYER_API_URL = PLAYER_API_URL .. "/battlelog"
   end

   return internals.request(PLAYER_API_URL, nil, api_key)
end

return module