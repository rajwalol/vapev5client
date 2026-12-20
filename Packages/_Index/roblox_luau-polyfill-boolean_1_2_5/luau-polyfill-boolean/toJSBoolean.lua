-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-boolean@1.2.5"]["luau-polyfill-boolean"].toJSBoolean
-- Decompile time: 1.76 ms

local Parent_2 = script.Parent.Parent
local Number = require(Parent_2.Number)

return function(a1) -- Line: 6; upvalues: Number (val)
    local v1 = not not a1

    if v1 then
        v1 = false

        if a1 ~= 0 then
            v1 = false

            if a1 ~= "" then
                v1 = not Number.isNaN(a1)
            end
        end
    end

    return v1
end