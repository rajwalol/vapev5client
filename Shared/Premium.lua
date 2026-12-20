-- Script path: game:GetService("ReplicatedStorage").Shared.Premium
-- Decompile time: 2.72 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Shared.Config)

return {
    ATTRIBUTE = "RobloxPremium",
    isMember = function(a1) -- Line: 20
        return a1 == Enum.MembershipType.Premium
    end,
    bonus = function(a1, a2, a3) -- Line: 25; types: a1: number, a2: number, a3: number
        if not (a2 <= 0) and not (a3 <= 0) then
            local v1 = a1 + a2 * a3
            local v2 = math.floor(v1 + 1e-06)

            return v2, (math.max(0, v1 - v2))
        end

        return 0, a1
    end,
    coins = function(a1) -- Line: 36; upvalues: Config (val); types: a1: number
        return (math.floor((math.max(0, a1)) * Config.premium.coinsBonus + 1e-06))
    end,
    xp = function(a1) -- Line: 41; upvalues: Config (val); types: a1: number
        return (math.floor((math.max(0, a1)) * Config.premium.xpBonus + 1e-06))
    end,
    label = function() -- Line: 46; upvalues: Config (val)
        return (("+%*%%"):format((math.floor(Config.premium.coinsBonus * 100 + 0.5))))
    end,
}