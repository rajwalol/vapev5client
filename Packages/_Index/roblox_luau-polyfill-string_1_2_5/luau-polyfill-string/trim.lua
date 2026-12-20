-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].trim
-- Decompile time: 0.47 ms

local trimStart = require(script.Parent.trimStart)
local trimEnd = require(script.Parent.trimEnd)

return function(a1) -- Line: 6; upvalues: trimStart (val), trimEnd (val); types: a1: string
    return trimStart(trimEnd(a1))
end