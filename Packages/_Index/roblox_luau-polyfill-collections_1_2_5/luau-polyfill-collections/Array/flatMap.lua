-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.flatMap
-- Decompile time: 1.99 ms

local __DEV__ = _G.__DEV__
local Parent = script.Parent
local Parent_3 = Parent.Parent.Parent
local flat = require(Parent.flat)
local map = require(Parent.map)

require(Parent_3.ES7Types)

return function(a1, a2, a3) -- Line: 11; upvalues: __DEV__ (val), flat (val), map (val); types: a2: function
    if __DEV__ then
        if typeof(a1) ~= "table" then
            error(string.format("Array.flatMap called on %s", (typeof(a1))))
        end

        if typeof(a2) ~= "function" then
            error("callback is not a function")
        end
    end

    return flat(map(a1, a2, a3))
end