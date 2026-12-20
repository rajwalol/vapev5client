-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_symbol@1.0.1"].symbol["Registry.global"]
-- Decompile time: 1.55 ms

local Symbol = require(script.Parent.Symbol)
local u5 = {}

return {
    getOrInit = function(a1) -- Line: 6; upvalues: u5 (ref), Symbol (val); types: a1: string
        if u5[a1] == nil then
            u5[a1] = (Symbol.new(a1))
        end

        return u5[a1]
    end,
    __clear = function() -- Line: 14; upvalues: u5 (ref)
        u5 = {}
    end,
}