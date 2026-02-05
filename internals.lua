#!/usr/bin/env lua

-- Official Brawl Stars API access all in pure Lua
-- This ensures access to API internals

-- Define as locals to improve speeds
local getenv = os.getenv

local json = require("cjson")
local http_request = require("http.request")
local module = {}

local new_from_uri = http_request.new_from_uri
local decode = json.decode

module.BASE_API_URL = "https://api.brawlstars.com/v1/"

function module.get_api_key(api_key)
   local API_KEY = getenv("BRAWL_STARS_API_KEY") or api_key
   assert(API_KEY and API_KEY ~= "", "There is no actual API key.")
   return API_KEY
end

function module.request(url, key, api_key)
   local request = new_from_uri(url)
   request.headers:append("authorization", "Bearer " .. api_key)
   request.headers:append("accept", "application/json")
   request.headers:append("user-agent", "lua-brawlstars") -- Requests should include the User-Agent header
   local headers, stream, err = request:go() -- The err argument is more descriptive, using assert() would be less useful for verbosity and error handling
   if not headers then
      error(err)
   end

   local code = tonumber(headers:get(":status"))

   if code ~= 200 then error("An HTTP error has happened with the code: " .. tostring(code)) end
   
   local body = assert(stream:get_body_as_string(), "The body of the request couldn't be obtained")
   
   local decoded = decode(body)
   if key then
      return decoded[key]
   else
      return decoded
   end
end

return module