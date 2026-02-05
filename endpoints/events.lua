#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to events in rotation and gamemodes

local module = {}
local internals = require("brawlstars.internals")
local http_utils = require("http.util")

local encode = http_utils.encodeURIComponent
local get_api_key = internals.get_api_key
local BASE_API_URL = internals.BASE_API_URL

function module.request_gamemodes(limit, api_key)
   api_key = get_api_key(api_key)

   local EVENT_API_URL = BASE_API_URL .. "gamemodes/"
   if limit then
      EVENT_API_URL = EVENT_API_URL .. "?limit=" .. tostring(limit)
   end

   return internals.request(EVENT_API_URL, "items", api_key)
end

function module.request_events(api_key)
   api_key = get_api_key(api_key)

   local EVENT_API_URL = BASE_API_URL .. "events/rotation/"

   return internals.request(EVENT_API_URL, nil, api_key)
end

return module