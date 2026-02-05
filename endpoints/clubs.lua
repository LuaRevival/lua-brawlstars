#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to clubs

local module = {}
local internals = require("brawlstars.internals")
local http_utils = require("http.util")

local encode = http_utils.encodeURIComponent
local get_api_key = internals.get_api_key
local BASE_API_URL = internals.BASE_API_URL

function module.request_club(club, api_key)
   if not club then
      error("You need to define a valid club tag.")
   end

   club = encode(club); api_key = get_api_key(api_key)

   local CLUB_API_URL = BASE_API_URL .. "clubs/" .. tostring(club)

   return internals.request(CLUB_API_URL, nil, api_key)
end

function module.request_club_members(club, api_key)
    if not club then
        error("You need to define a valid brawler ID.")
    end
   club = encode(club); api_key = get_api_key(api_key)

   local CLUB_MEMBERS_API_URL = BASE_API_URL .. "clubs/" .. tostring(club) .. "/members/"

   return internals.request(CLUB_MEMBERS_API_URL, "items", api_key)
end

return module