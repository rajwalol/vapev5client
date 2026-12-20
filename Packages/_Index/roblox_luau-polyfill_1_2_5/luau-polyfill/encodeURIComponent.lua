-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill@1.2.5"]["luau-polyfill"].encodeURIComponent
-- Decompile time: 2.12 ms

local HttpService = game:GetService("HttpService")
local Parent_2 = script.Parent.Parent
local charCodeAt = require(Parent_2.String).charCodeAt
local u18 = require(script.Parent.Error)

return function(a1) -- Line: 11; upvalues: charCodeAt (val), u18 (val), HttpService (val); types: a1: string
    local v1 = utf8.len(a1)

    if v1 ~= 0 and v1 ~= nil then
        local v2 = charCodeAt(a1, 1)

        if v1 == 1 then
            if v2 == 55296 then
                error(u18.new("URI malformed"))
            end

            if v2 == 57343 then
                error(u18.new("URI malformed"))
            end
        end

        if v2 >= 56320 and v2 < 57343 then
            error(u18.new("URI malformed"))
        end

        return (((((((((HttpService:UrlEncode(a1):gsub("%%2D", "-")):gsub("%%5F", "_")):gsub("%%2E", ".")):gsub("%%21", "!")):gsub("%%7E", "~")):gsub("%%2A", "*")):gsub("%%27", "'")):gsub("%%28", "(")):gsub("%%29", ")"))
    end

    return ""
end