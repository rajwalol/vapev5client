-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].endsWith
-- Decompile time: 1.42 ms

return function(a1, a2, a3) -- Line: 2; types: a1: string, a2: string, a3: number?
    local v1 = a2:len()

    if v1 == 0 then
        return true
    end

    local v2 = a1:len()
    local v3 = a3 or v2

    if v2 < v3 then
        v3 = v2
    end

    if v3 < 1 then
        return false
    end

    v2 = v3 - v1 + 1

    return a1:find(a2, v2, true) == v2
end