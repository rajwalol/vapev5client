-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].ReactFiberTransition
-- Decompile time: 1.21 ms

local Parent_2 = script.Parent.Parent
local ReactCurrentBatchConfig = require(Parent_2.Shared).ReactSharedInternals.ReactCurrentBatchConfig

return {
    NoTransition = 0,
    requestCurrentTransition = function() -- Line: 20; upvalues: ReactCurrentBatchConfig (val)
        return ReactCurrentBatchConfig.transition
    end,
}