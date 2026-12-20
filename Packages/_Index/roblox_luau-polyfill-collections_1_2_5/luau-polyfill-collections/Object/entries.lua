-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Object.entries
-- Decompile time: 2.92 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 10
    assert(a1 ~= nil, "cannot get entries from a nil value")

    local v1 = typeof(a1)
    local v2 = {}

    if v1 == "table" then
        for k, v in pairs(a1) do
            table.insert(
                v2,
                {k, v}
            )
        end

        return v2
    end

    if v1 == "string" then
        local v3

        for i = 1, (string.len(a1)) do
            v3 = {tostring(i), (string.sub(a1, i, i))}
            v2[i] = v3
        end
    end

    return v2
end