-- Script path: game:GetService("ReplicatedStorage").Shared.PlayerQueues
-- Decompile time: 5.71 ms

local u0 = {
    KEY = "mm_four_teams",
    INSTANT_KEY = "mm_instant",
    FLEX = "global_four_teams",
    MIN_TEAMS = 4,
    CASUAL = "players_casual",
    RANKED = "ranked",
    DUELS = "players_duels",
    WAIT = 480,
    MINIMUM = 5,
}

function u0.casual(a1) -- Line: 14; types: a1: string?
    local v1 = true

    if a1 ~= "solo" then
        v1 = true

        if a1 ~= "doubles" then
            v1 = a1 == "squads"
        end
    end

    return v1
end

function u0.instant(a1) -- Line: 19
    local v1 = true

    if a1 ~= "global_instant" then
        v1 = a1 == "rookie_instant"
    end

    return v1
end

function u0.eligible(a1) -- Line: 24; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 >= 3
    end

    return v1
end

function u0.duel(a1) -- Line: 28; types: a1: string?
    local v1 = true

    if a1 ~= "duels_1v1" then
        v1 = a1 == "duels_2v2"
    end

    return v1
end

local u22 = table.freeze({
    [u0.FLEX] = "flex",
    ["global_roster50"] = "control",
    ["global_roster100"] = "full",
    ["rookie_roster50"] = "control",
    ["rookie_roster100"] = "full",
})

function u0.roster(a1) -- Line: 41; upvalues: u22 (val); types: a1: string
    return u22[a1]
end

function u0.pool(a1, a2) -- Line: 45; upvalues: u0 (val); types: a1: string, a2: string
    local v1 = true

    if a1 ~= "rookie" then
        v1 = a1 == "global"
    end

    assert(v1, "Invalid casual pool")

    if a2 == "flex" and a1 == "global" then
        return u0.FLEX
    end

    return a1 .. "_roster50"
end

function u0.humansOnly(a1) -- Line: 53; upvalues: u0 (val), u22 (val); types: a1: string
    local v1 = true

    if a1 ~= u0.RANKED then
        v1 = true

        if a1 ~= u0.DUELS then
            v1 = u22[a1] == "full"
        end
    end

    return v1
end

function u0.managed(a1) -- Line: 57; upvalues: u0 (val), u22 (val); types: a1: string
    local v1 = true

    if a1 ~= u0.CASUAL then
        v1 = u0.humansOnly(a1) or u22[a1] ~= nil
    end

    return v1
end

function u0.minimum(a1, a2) -- Line: 61; upvalues: u0 (val), u22 (val); types: a1: string, a2: number
    if a1 == u0.FLEX then
        return u0.MIN_TEAMS
    end

    if a1 == u0.CASUAL then
        return (math.min(u0.MINIMUM, a2))
    end

    if u0.humansOnly(a1) then
        return a2
    end

    if u22[a1] == "control" then
        return a2 // 2
    end

    return nil
end

function u0.validRoster(a1, a2, a3, a4, a5)
    -- Line: 78
    -- upvalues: u0 (val)
    -- types: a1: string, a2: number, a3: number, a4: number, a5: number?
    local v1
    local v2 = u0.minimum(a1, a2)

    if not v2 then
        return true
    end

    if a1 ~= u0.FLEX then
        if a1 == u0.CASUAL then
            return v2 <= a3
        end

        v1 = false

        if a3 == v2 then
            v1 = a4 == a2 - v2
        end

        return v1
    end

    v1 = false

    if a5 ~= nil then
        v1 = false

        if u0.MIN_TEAMS <= a5 then
            v1 = false

            if a5 <= a3 then
                v1 = false

                if a3 <= a2 then
                    v1 = a4 == a2 - a3
                end
            end
        end
    end

    return v1
end

return table.freeze(u0)