-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Map.coerceToMap
-- Decompile time: 0.83 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent
local Parent = Parent_3.Parent
local Map = require(Parent_2.Map)
local u10 = require(Parent_3.Object)
local u14 = require(Parent.InstanceOf)

require(Parent.ES7Types)

return function(a1) -- Line: 13; upvalues: u14 (val), Map (val), u10 (val)
    return u14(a1, Map) and a1 or Map.new(u10.entries(a1))
end