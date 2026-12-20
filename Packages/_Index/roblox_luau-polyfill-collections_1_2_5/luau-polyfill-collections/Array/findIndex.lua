-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.findIndex
-- Decompile time: 1.58 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1, a2) -- Line: 8; types: a2: function
    local v1 = #a1

    for i = 1, v1 do
        if a2(a1[i], i, a1) then
            return i
        end
    end

    return -1
end