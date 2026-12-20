-- Script path: game:GetService("ReplicatedStorage").Shared.MatchStreak
-- Decompile time: 4.06 ms

local u0 = {
    KEY = "w1_match_streak",
    ARM = "test",
    ATTR = "MatchStreak",
    STEP = 10,
    MAX = 50,
}

function u0.percent(a1) -- Line: 30; upvalues: u0 (val); types: a1: number
    if type(a1) == "number" and a1 == a1 and not (a1 <= 1) then
        return (math.min(u0.MAX, u0.STEP * ((math.floor(a1)) - 1)))
    end

    return 0
end

function u0.nextPercent(a1) -- Line: 38; upvalues: u0 (val); types: a1: number
    return u0.percent(a1 + 1)
end

function u0.bonus(a1, a2) -- Line: 43; types: a1: number, a2: number
    if not (a1 <= 0) and not (a2 <= 0) then
        return (math.floor(a1 * a2 / 100))
    end

    return 0
end

function u0.base(a1, a2, a3, a4) -- Line: 52; types: a1: number, a2: number, a3: number, a4: boolean
    local v1 = (math.max(0, a1)) + math.max(0, a2)
    return v1 + (if not a4 then 0 else math.max(0, a3))
end

function u0.onLeft(a1, a2) -- Line: 59; types: a1: string, a2: boolean
    if a1 ~= "running" then
        return "none"
    end

    if a2 then
        return "reset"
    end

    return "played"
end

function u0.sanitize(a1) -- Line: 67
    if type(a1) == "number" and a1 == a1 and not (a1 < 0) and not (a1 > 10000) then
        return (math.floor(a1))
    end

    return 0
end

function u0.shows(a1, a2) -- Line: 75; upvalues: u0 (val); types: a1: string?
    local v1 = false

    if a1 == u0.ARM then
        v1 = false

        if type(a2) == "number" then
            v1 = a2 >= 1
        end
    end

    return v1
end

function u0.chip(a1) -- Line: 81; upvalues: u0 (val); types: a1: number
    local v1 = ("STREAK x%*"):format(a1)
    local v2 = u0.percent(a1)

    if v2 <= 0 then
        return v1, (("NEXT MATCH +%*%%"):format((u0.nextPercent(a1))))
    end

    return v1, (("+%*%% COINS"):format(v2))
end

function u0.lobbyLine(a1) -- Line: 91; upvalues: u0 (val); types: a1: number
    if a1 < 1 then
        return nil
    end

    return (("KEEP YOUR STREAK: +%*%% COINS NEXT MATCH"):format((u0.nextPercent(a1))))
end

return u0