-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.from
-- Decompile time: 4.27 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Set = require(Parent_2.Set)
local Map = require(Parent_2.Map.Map)
local u14 = require(Parent.isArray)
local u18 = require(Parent_3.InstanceOf)

require(Parent_3.ES7Types)

local fromString = require(script.fromString)
local u30 = require(script.fromSet)
local fromMap = require(script.fromMap)
local fromArray = require(script.fromArray)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: u14 (val), fromArray (val), u18 (val), Set (val), u30 (val), Map (val), fromMap (val), fromString (val)
    -- types: a2: function?
    if a1 == nil then
        error("cannot create array from a nil value")
    end

    local v1 = typeof(a1)

    if v1 == "table" and u14(a1) then
        return (fromArray(a1, a2, a3))
    end

    if u18(a1, Set) then
        return (u30(a1, a2, a3))
    end

    if u18(a1, Map) then
        return (fromMap(a1, a2, a3))
    end

    if v1 == "string" then
        return (fromString(a1, a2, a3))
    end

    return {}
end