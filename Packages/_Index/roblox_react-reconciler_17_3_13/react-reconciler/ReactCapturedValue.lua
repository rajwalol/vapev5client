-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].ReactCapturedValue
-- Decompile time: 0.83 ms

require(script.Parent.ReactInternalTypes)

local getStackByFiberInDevAndProd = require(script.Parent.ReactFiberComponentStack).getStackByFiberInDevAndProd

return {
    createCapturedValue = function(a1, a2) -- Line: 26; upvalues: getStackByFiberInDevAndProd (val)
        return {value = a1, source = a2, stack = getStackByFiberInDevAndProd(a2)}
    end,
}