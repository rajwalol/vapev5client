-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].ReactFiberWorkInProgress
-- Decompile time: 1.43 ms

local ReactFiberLane = require(script.Parent.ReactFiberLane)
local NoLanes = ReactFiberLane.NoLanes
local mergeLanes = ReactFiberLane.mergeLanes

return {
    workInProgressRootSkippedLanes = function(a1) -- Line: 24; upvalues: NoLanes (ref)
        if a1 == nil then
            return NoLanes
        end

        return a1
    end,
    markSkippedUpdateLanes = function(a1) -- Line: 34; upvalues: NoLanes (ref), mergeLanes (val)
        NoLanes = mergeLanes(a1, NoLanes)
    end,
}