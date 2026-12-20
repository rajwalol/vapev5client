-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].isSafeInteger
-- Decompile time: 0.71 ms

local isInteger = require(script.Parent.isInteger)
local MAX_SAFE_INTEGER = require(script.Parent.MAX_SAFE_INTEGER)

return function(a1) -- Line: 6; upvalues: isInteger (val), MAX_SAFE_INTEGER (val)
    return isInteger(a1) and (math.abs(a1)) <= MAX_SAFE_INTEGER
end