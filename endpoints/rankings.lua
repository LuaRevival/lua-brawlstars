#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to club, brawler and player local and global rankings. It doesn't provide ranked rankings which is why it's not here...

local module = {}
local internals = require("brawlstars.internals")
local http_utils = require("http.util")

local encode = http_utils.encodeURIComponent
local get_api_key = internals.get_api_key
local BASE_API_URL = internals.BASE_API_URL

local function get_api_key(api_key)
   if API_KEY then 
      return API_KEY
   elseif api_key then
      return tostring(api_key)
   else
      error("No API key provided")
   end
end

function module.request_club_rankings(country_code, limit, api_key)
   api_key = get_api_key(api_key)

   local CLUB_RANKINGS_API_URL = BASE_API_URL .. "rankings/" 

   if country_code and #country_code == 2 then
      CLUB_RANKINGS_API_URL = CLUB_RANKINGS_API_URL .. tostring(country_code) .. "/clubs"
   else
      CLUB_RANKINGS_API_URL = CLUB_RANKINGS_API_URL .. "global" .. "/clubs"
   end

   if limit then
      CLUB_RANKINGS_API_URL = CLUB_RANKINGS_API_URL .. "?limit=" .. tostring(limit)
   end
   
   return internals.request(CLUB_RANKINGS_API_URL, "items", api_key)
end

function module.request_brawler_rankings(country_code, id, limit, api_key)
    if not id then
        error("You need to define a valid brawler ID.")
    end
   api_key = get_api_key(api_key)

   local BRAWLER_RANKINGS_API_URL = BASE_API_URL .. "rankings/" 

   if country_code and #country_code == 2 then
      BRAWLER_RANKINGS_API_URL = BRAWLER_RANKINGS_API_URL .. tostring(country_code) .. "/brawlers/" .. tostring(id)
   else
      BRAWLER_RANKINGS_API_URL = BRAWLER_RANKINGS_API_URL .. "global" .. "/brawlers/" .. tostring(id)
   end

   if limit then
      BRAWLER_RANKINGS_API_URL = BRAWLER_RANKINGS_API_URL .. "?limit=" .. tostring(limit)
   end

   return internals.request(BRAWLER_RANKINGS_API_URL, "items", api_key)
end

function module.request_player_rankings(country_code, limit, api_key)
   api_key = get_api_key(api_key)

   local PLAYER_RANKINGS_API_URL = BASE_API_URL .. "rankings/" 

   if country_code and #country_code == 2 then
      PLAYER_RANKINGS_API_URL = PLAYER_RANKINGS_API_URL .. tostring(country_code) .. "/players/"
   else
      PLAYER_RANKINGS_API_URL = PLAYER_RANKINGS_API_URL .. "global" .. "/players" 
   end

   if limit then
      PLAYER_RANKINGS_API_URL = PLAYER_RANKINGS_API_URL .. "?limit=" .. tostring(limit)
   end

   return internals.request(PLAYER_RANKINGS_API_URL, "items", api_key)
end

return module