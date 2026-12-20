-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.preventExtensions
-- Decompile time: 1.18 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 12
    local u3 = tostring(a1)
    return (setmetatable(
        a1,
        {
            __metatable = false,
            __newindex = function(a1, a2, a3) -- Line: 17; upvalues: u3 (val)
                error(("%q (%s) is not a valid member of %s"):format(tostring(a2), typeof(a2), u3), 2)
            end,
        }
    ))
end