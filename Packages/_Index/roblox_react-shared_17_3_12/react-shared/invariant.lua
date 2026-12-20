-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_react-shared@17.3.12"]["react-shared"].invariant
-- Decompile time: 1.25 ms

local Parent_2 = script.Parent.Parent
local Error = require(Parent_2.LuauPolyfill).Error

return function(a1, a2, ...) -- Line: 25; upvalues: Error (val)
    if not a1 then
        error(Error(string.format(a2, ...)))
    end
end