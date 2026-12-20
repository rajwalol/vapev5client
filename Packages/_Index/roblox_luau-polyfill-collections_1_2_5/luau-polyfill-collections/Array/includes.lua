-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.includes
-- Decompile time: 1.37 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

local indexOf = require(script.Parent.indexOf)

return function(a1, a2, a3) -- Line: 8; upvalues: indexOf (val); types: a3: number?
    return indexOf(a1, a2, a3) ~= -1
end