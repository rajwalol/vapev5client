-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-reconciler@17.3.13"]["react-reconciler"].ReactPortal
-- Decompile time: 0.78 ms

local Parent = script.Parent.Parent
local REACT_PORTAL_TYPE = require(Parent.Shared).ReactSymbols.REACT_PORTAL_TYPE

require(Parent.Shared)

return {
    createPortal = function(a1, a2, a3, a4) -- Line: 19; upvalues: REACT_PORTAL_TYPE (val); types: a4: string?
        if a4 ~= nil then
            a4 = tostring(a4)
        end

        return {
            ["$$typeof"] = REACT_PORTAL_TYPE,
            key = a4,
            children = a1,
            containerInfo = a2,
            implementation = a3,
        }
    end,
}