-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-number@1.2.5"]["luau-polyfill-number"].isFinite
-- Decompile time: 0.84 ms

return function(a1) -- Line: 2
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = false

            if a1 ~= (1 / 0) then
                v1 = a1 ~= (-1 / 0)
            end
        end
    end

    return v1
end