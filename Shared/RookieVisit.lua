-- Script path: game:GetService("ReplicatedStorage").Shared.RookieVisit
-- Decompile time: 7.61 ms

local u0 = {
    KEY = "v1_rookie_visit",
    ARMS = {"control", "visit60", "visit100"},
    UNDER_GAMES = 5,
    EXPOSE_AT = 60,
    DELAYS = {visit60 = 60, visit100 = 100},
    RETRY_AFTER = 60,
    MAX_VISITS = 2,
    HOME_RADIUS = 20,
    MEET_RADIUS = 8,
    ALERT_MAX = 15,
    DEFEND_FLASH = 2.5,
    ATTR = "RookieVisit",
    AT_ATTR = "RookieVisitAt",
    BOT_ATTR = "RookieVisitBot",
    STAGES = {"exposed", "sent", "arrived", "fight", "player_won", "player_lost", "gave_up"},
}

function u0.unengaged(a1) -- Line: 78; types: a1: table
    local v1 = not a1.hit

    if v1 then
        v1 = not a1.leftHome

        if v1 then
            v1 = false

            if a1.kills <= 0 then
                v1 = false

                if a1.beds <= 0 then
                    v1 = a1.deaths <= 0
                end
            end
        end
    end

    return v1
end

function u0.qualifies(a1) -- Line: 83; upvalues: u0 (val); types: a1: table
    if not a1.real then
        return false, "not real"
    end

    if type(a1.gamesPlayed) == "number" and not (u0.UNDER_GAMES <= a1.gamesPlayed) then
        if not a1.alive then
            return false, "dead"
        end

        if not a1.bed then
            return false, "no bed"
        end

        if not u0.unengaged(a1) then
            return false, "engaged"
        end

        return true, "unengaged"
    end

    return false, "not new"
end

function u0.delayOf(a1) -- Line: 99; upvalues: u0 (val); types: a1: string?
    if a1 then
        return u0.DELAYS[a1]
    end

    return nil
end

function u0.decide(a1, a2, a3) -- Line: 105; upvalues: u0 (val); types: a1: string?, a2: table, a3: table
    local v1, v2 = u0.qualifies(a2)

    if not v1 then
        return {expose = false, send = false, why = v2}
    end

    if a2.elapsed < u0.EXPOSE_AT then
        return {expose = false, send = false, why = "too early"}
    end

    v2 = not a3.exposed
    v1 = u0.delayOf(a1)

    if not v1 then
        return {send = false, why = "control", expose = v2}
    end

    if a3.active then
        return {send = false, why = "visit on", expose = v2}
    end

    if u0.MAX_VISITS <= a3.visits then
        return {send = false, why = "done", expose = v2}
    end

    if a2.elapsed < v1 then
        return {send = false, why = "too early", expose = v2}
    end

    if 0 < a3.visits then
        local elapsed_2 = a2.elapsed
        local endedAt = a3.endedAt or a2.elapsed

        if elapsed_2 - endedAt < u0.RETRY_AFTER then
            return {send = false, why = "retry wait", expose = v2}
        end
    end

    if a2.sheltered then
        return {send = false, why = "sheltered", expose = v2}
    end

    return {
        send = true,
        expose = v2,
        why = string.format("unengaged %ds", (math.floor(a2.elapsed))),
    }
end

function u0.arrived(a1, a2) -- Line: 132; upvalues: u0 (val); types: a1: number, a2: number
    local v1 = true

    if not (a1 <= u0.HOME_RADIUS) then
        v1 = a2 <= u0.MEET_RADIUS
    end

    return v1
end

function u0.alert(a1, a2) -- Line: 138; upvalues: u0 (val); types: a2: number
    if a1 == "incoming" and a2 < u0.ALERT_MAX then
        return "incoming"
    end

    if a1 == "defend" and a2 < u0.DEFEND_FLASH then
        return "defend"
    end

    return "none"
end

function u0.endStage(a1, a2) -- Line: 149; types: a1: string, a2: boolean
    if a1 == "beaten" then
        return "player_won"
    end

    if a1 == "player died" and a2 then
        return "player_lost"
    end

    return "gave_up"
end

return u0