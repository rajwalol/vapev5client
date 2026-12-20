-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.slice
-- Decompile time: 2.98 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1, a2, a3) -- Line: 9; types: a2: number?, a3: number?
    if typeof(a1) ~= "table" then
        error(string.format("Array.slice called on %s", (typeof(a1))))
    end

    local v1 = #a1
    local v2 = a2 or 1
    local v3 = if a3 == nil then v1 + 1 else if not (v1 + 1 < a3) then a3 else v1 + 1

    if v1 + 1 < v2 then
        return {}
    end

    local v4 = {}

    if v2 < 1 then
        v2 = math.max(v1 - math.abs(v2), 1)
    end

    if v3 < 1 then
        v3 = math.max(v1 - math.abs(v3), 1)
    end

    v1 = v2
    v2 = 1

    while v1 < v3 do
        v4[v2] = a1[v1]
        v1 = v1 + 1
        v2 = v2 + 1
    end

    return v4
end