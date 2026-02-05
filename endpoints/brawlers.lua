#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to brawlers in general

local module = {}
local internals = require("brawlstars.internals")
local http_utils = require("http.util")

local encode = http_utils.encodeURIComponent
local get_api_key = internals.get_api_key
local BASE_API_URL = internals.BASE_API_URL

function module.request_brawlers(limit, id, api_key)
   api_key = get_api_key(api_key)

   local BRAWLER_API_URL = BASE_API_URL .. "brawlers/"
   if id then -- If the brawler ID is specified, use that. If not, it will use the limit if defined. NOTE: The ID cannot be used with the limit
      BRAWLER_API_URL = BRAWLER_API_URL .. tostring(id) 
   elseif limit then
      BRAWLER_API_URL = BRAWLER_API_URL .. "?limit=" .. tostring(limit)
   end

   return internals.request(BRAWLER_API_URL, "items", api_key)
end

function module.request_brawler(id, api_key)
   if not id then
      error("There is no valid brawler ID.")
   end
   return module.request_brawlers(nil, id, api_key)
end

return module