-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Map.coerceToTable
-- Decompile time: 1.12 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Map = require(Parent.Map)
local u10 = require(Parent_3.InstanceOf)
local reduce = require(Parent_2.Array.reduce)

require(Parent_3.ES7Types)

return function(a1) -- Line: 13; upvalues: u10 (val), Map (val), reduce (val)
    if not u10(a1, Map) then
        return a1
    end

    return reduce(
        a1:entries(),
        function(a1, a2) -- Line: 19
            a1[a2[1]] = a2[2]
            return a1
        end,
        {}
    )
end