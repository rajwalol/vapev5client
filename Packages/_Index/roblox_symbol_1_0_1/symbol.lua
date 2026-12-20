-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_symbol@1.0.1"].symbol
-- Decompile time: 1.40 ms

local Symbol = require(script.Symbol)
local v1 = require(script["Registry.global"])
local v2 = {
    __call = function(a1, a2) -- Line: 15; upvalues: Symbol (val); types: a2: string?
        return Symbol.new(a2)
    end,
}
local v3 = setmetatable(
    {},
    v2
)
v3.for_ = v1.getOrInit

return v3