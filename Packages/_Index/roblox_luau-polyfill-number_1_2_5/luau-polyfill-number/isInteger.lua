-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].isInteger
-- Decompile time: 0.65 ms

return function(a1) -- Line: 3
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 ~= (1 / 0) then
            v1 = a1 == math.floor(a1)
        end
    end

    return v1
end