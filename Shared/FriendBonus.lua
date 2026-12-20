-- Script path: game:GetService("ReplicatedStorage").Shared.FriendBonus
-- Decompile time: 8.21 ms

local Config = require(script.Parent.Config)
local u5 = {COUNT_ATTRIBUTE = "FriendCount", HERE_ATTRIBUTE = "FriendHere", IDS_ATTRIBUTE = "FriendIds"}

function u5.rate(a1) -- Line: 38; upvalues: Config (val); types: a1: number?
    local v1 = math.floor((tonumber(a1)) or 0)

    if v1 <= 0 then
        return 0
    end

    local bonusTiers = Config.friends.bonusTiers

    if #bonusTiers == 0 then
        return Config.friends.friendBonus
    end

    return bonusTiers[math.min(v1, #bonusTiers)]
end

function u5.countOf(a1, a2) -- Line: 51
    local v1 = tonumber(a1)

    if v1 and v1 > 0 then
        return (math.floor(v1))
    end

    if a2 == true then
        return 1
    end

    return 0
end

function u5.bonus(a1, a2) -- Line: 60; types: a1: number, a2: number
    if not (a1 <= 0) and not (a2 <= 0) then
        return (math.ceil(a1 * a2 - 1e-06))
    end

    return 0
end

function u5.total(a1, a2) -- Line: 69; upvalues: u5 (val); types: a1: table, a2: number
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + u5.bonus(j, a2)
    end

    return v1
end

function u5.percent(a1) -- Line: 77; types: a1: number
    return (math.floor(a1 * 100 + 0.5))
end

function u5.label(a1) -- Line: 82; upvalues: u5 (val); types: a1: number
    return (("+%*%%"):format((u5.percent(a1))))
end

function u5.rangeLabel() -- Line: 87; upvalues: Config (val), u5 (val)
    local bonusTiers = Config.friends.bonusTiers
    local v1 = u5.percent(bonusTiers[1] or Config.friends.friendBonus)
    local v2 = u5.percent(bonusTiers[#bonusTiers] or Config.friends.friendBonus)

    if v1 == v2 then
        return (("+%*%%"):format(v1))
    end

    return (("+%*-%*%%"):format(v1, v2))
end

function u5.dailyDue(a1, a2) -- Line: 99; types: a1: number?, a2: number
    return a1 ~= a2
end

function u5.ids(a1) -- Line: 104
    local v1
    local v2 = {}

    if type(a1) ~= "string" then
        return v2
    end

    for i in string.gmatch(a1, "[^,%s]+") do
        v1 = tonumber(i)

        if v1 and v1 > 0 and v1 == math.floor(v1) then
            v2[v1] = true
        end
    end

    return v2
end

function u5.daily(a1) -- Line: 120; types: a1: table?
    return {
        match = not (a1 and a1.friendMatchToday == true),
        win = not (a1 and a1.friendWinToday == true),
    }
end

function u5.dailyLabel(a1) -- Line: 131; upvalues: u5 (val), Config (val); types: a1: table?
    local v1 = u5.daily(a1)
    local coins = Config.friends.dailyMatch.coins

    if v1.match and v1.win then
        return (("DAILY +%*C & CRATE"):format(coins))
    end

    if v1.win then
        return "SQUAD WIN: CRATE"
    end

    if v1.match then
        return (("DAILY +%*C"):format(coins))
    end

    return "DAILY DONE"
end

return table.freeze(u5)