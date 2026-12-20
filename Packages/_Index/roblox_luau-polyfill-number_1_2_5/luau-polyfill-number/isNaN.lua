-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].isNaN
-- Decompile time: 0.52 ms

return function(a1) -- Line: 3
    local v1 = false

    if type(a1) == "number" then
        v1 = a1 ~= a1
    end

    return v1
end