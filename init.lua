#!/usr/bin/env lua

-- This is the actual OOP client for the endpoints
-- It should be the main and recommended way to use the API

local BrawlAPI = {}
local internals = require("brawlstars.internals")
local players = require("brawlstars.endpoints.players")
local brawlers = require("brawlstars.endpoints.brawlers")
local clubs = require("brawlstars.endpoints.clubs")
local events = require("brawlstars.endpoints.events")
local rankings = require("brawlstars.endpoints.rankings")

-- Making the API faster
local BASE_API_URL = internals.BASE_API_URL

local get_api_key = internals.get_api_key
local request_player = players.request_player
local request_club = clubs.request_club
local request_club_members = clubs.request_club_members
local request_gamemodes = events.request_gamemodes
local request_events = events.request_events
local request_club_rankings = rankings.request_club_rankings
local request_brawler_rankings = rankings.request_brawler_rankings
local request_player_rankings = rankings.request_player_rankings
local request_brawlers = brawlers.request_brawlers
local request_brawler = brawlers.request_brawler

BrawlAPI.__index = BrawlAPI

BrawlAPI.BASE_API_URL = BASE_API_URL

function BrawlAPI.new(api_key)
   api_key = get_api_key(api_key)

   local self = {
      api_key = api_key
   }

   return setmetatable(self, BrawlAPI)
end

function BrawlAPI:get_player(player_tag)
   return setmetatable(request_player(player_tag, false, self.api_key), BrawlAPI)
end

function BrawlAPI:get_battlelog(player_tag)
   return setmetatable(request_player(player_tag, true, self.api_key), BrawlAPI)
end

function BrawlAPI:get_club(club_tag)
   return setmetatable(request_club(club_tag, self.api_key), BrawlAPI)
end

function BrawlAPI:get_club_members(club_tag)
   return setmetatable(request_club_members(club_tag, self.api_key), BrawlAPI)
end

function BrawlAPI:get_gamemodes(limit)
   return setmetatable(request_gamemodes(limit, self.api_key), BrawlAPI)
end

function BrawlAPI:get_events()
   return setmetatable(request_events(self.api_key), BrawlAPI)
end

function BrawlAPI:get_club_rankings(country_code, limit)
   return setmetatable(request_club_rankings(country_code, limit, self.api_key), BrawlAPI)
end

function BrawlAPI:get_brawler_rankings(country_code, id, limit)
   return setmetatable(request_brawler_rankings(country_code, limit, id, self.api_key), BrawlAPI)
end

function BrawlAPI:get_player_rankings(country_code, limit)
   return setmetatable(request_player_rankings(country_code, limit, self.api_key), BrawlAPI)
end

function BrawlAPI:get_brawler(id)
   return setmetatable(request_brawler(id, self.api_key), BrawlAPI)
end

function BrawlAPI:get_brawlers(limit)
   return setmetatable(request_brawlers(limit, nil, self.api_key), BrawlAPI)
end

-- These functions exist purely to allow easy access to useful values, acting as another layer and as further sugar

function BrawlAPI:is_player_qualified()
   return self.isQualifiedFromChampionshipChallenge
end

function BrawlAPI:is_qualified()
   return BrawlAPI:is_player_qualified()
end

function BrawlAPI:get_player_victories()
   return self.soloVictories, self.duoVictories, self["3vs3Victories"] -- Obviously, an identifier's name cannot begin with a digit
end

function BrawlAPI:get_victories()
   return BrawlAPI:get_player_victories()
end

function BrawlAPI:get_name()
   return self.name
end

function BrawlAPI:get_player_exp() -- Experience is a now-deleted feature that is kept in the API for historical purposes. It may be changed or deleted without further notice.
   -- warn() is only compatible for >= Lua 5.4
   -- If a deprecation notice is printed upon function runtime, it may cause performance issues
   return self.expLevel, self.expPoints
end

function BrawlAPI:get_exp()
   return BrawlAPI:get_player_exp()
end

function BrawlAPI:get_tag()
   return self.tag
end

function BrawlAPI:get_player_club(item)
   if not item then
      return self.club 
   elseif item == "name" then
      return self.club.name
   elseif item == "tag" then
      return self.club.tag
   else
      return nil
   end
end

function BrawlAPI:get_trophies()
   return self.trophies
end

function BrawlAPI:get_player_highest_trophies()
   return self.highestTrophies
end

function BrawlAPI:get_highest_trophies()
   return BrawlAPI:get_player_highest_trophies()
end

function BrawlAPI:get_club_type()
   return self.type
end

function BrawlAPI:get_club_required_trophies()
   return self.requiredTrophies
end

function BrawlAPI:get_club_description()
   return self.description
end

return BrawlAPI