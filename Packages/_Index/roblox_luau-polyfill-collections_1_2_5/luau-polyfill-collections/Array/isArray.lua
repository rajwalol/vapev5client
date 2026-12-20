-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-collections@1.2.5"]["luau-polyfill-collections"].Array.isArray
-- Decompile time: 1.85 ms

return function(a1) -- Line: 2
    if typeof(a1) ~= "table" then
        return false
    end

    if next(a1) == nil then
        return true
    end

    if #a1 == 0 then
        return false
    end

    local v1 = 0
    local v2 = 0

    for k in pairs(a1) do
        if typeof(k) ~= "number" then
            return false
        end

        if k % 1 == 0 and not (k < 1) then
            v1 = v1 + 1
            v2 = v2 + k
            continue
        end

        return false
    end

    return v2 == v1 * (v1 + 1) / 2
end