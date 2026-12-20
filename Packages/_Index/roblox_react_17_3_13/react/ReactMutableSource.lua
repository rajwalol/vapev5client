-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react@17.3.13"].react.ReactMutableSource
-- Decompile time: 1.08 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)

require(Parent.Shared)

return function(a1, a2) -- Line: 18; upvalues: ReactGlobals (val)
    local v1 = {_getVersion = a2, _source = a1}

    if ReactGlobals.__DEV__ then
        v1._currentPrimaryRenderer = nil
        v1._currentSecondaryRenderer = nil
    end

    return v1
end