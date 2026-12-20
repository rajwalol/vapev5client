-- Script path: game:GetService("ReplicatedStorage").Packages._Index["roblox_luau-polyfill-string@1.2.5"]["luau-polyfill-string"].substr
-- Decompile time: 0.56 ms

return function(a1, a2, a3) -- Line: 2; types: a1: string, a2: number, a3: number?
    if a3 and a3 <= 0 then
        return ""
    end

    return (string.sub(a1, a2, a3 and a2 + a3 - 1 or nil))
end