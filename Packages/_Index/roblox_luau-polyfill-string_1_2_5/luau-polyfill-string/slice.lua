-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].slice
-- Decompile time: 2.06 ms

return function(a1, a2, a3) -- Line: 2; types: a1: string
    local v1, v2 = utf8.len(a1)
    local v3 = ("string `%s` has an invalid byte at position %s"):format(a1, (tostring(v2)))

    assert(v1 ~= nil, v3)

    v2 = tonumber(a2)
    assert(typeof(v2) == "number", "startIndexStr should be a number")

    if v2 + v1 < 0 then
        v2 = 1
    end

    if v1 < v2 then
        return ""
    end

    local v4 = v1 + 1

    if a3 ~= nil then
        v4 = tonumber(a3) or (0 / 0)
    end

    assert(typeof(v4) == "number", "lastIndexStr should convert to number")

    if v1 < v4 then
        v4 = v1 + 1
    end

    return (string.sub(a1, utf8.offset(a1, v2), (utf8.offset(a1, v4)) - 1))
end