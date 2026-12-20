-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].charCodeAt
-- Decompile time: 1.87 ms

local Parent_2 = script.Parent.Parent
local NaN = require(Parent_2.Number).NaN

return function(a1, a2) -- Line: 10; upvalues: NaN (val); types: a1: string, a2: number
    if type(a2) ~= "number" then
        a2 = 1
    end

    local v1 = string.len(a1)

    if not (a2 < 1) and not (v1 < a2) then
        local v2 = utf8.offset(a1, a2)

        if v2 ~= nil and not (v1 < v2) then
            v1 = utf8.codepoint(a1, v2, v2)

            if v1 == nil then
                return NaN
            end

            return v1
        end

        return NaN
    end

    return NaN
end