-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.reverse
-- Decompile time: 1.44 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 8
    local v1, v2
    local v3 = #a1
    local v4 = 1

    while v4 < v3 do
        v1 = a1[v3]
        v2 = a1[v4]
        a1[v4] = v1
        a1[v3] = v2
        v4 = v4 + 1
        v3 = v3 - 1
    end

    return a1
end