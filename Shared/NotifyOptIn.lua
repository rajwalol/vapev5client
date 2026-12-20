-- Script path: game:GetService("ReplicatedStorage").Shared.NotifyOptIn
-- Decompile time: 3.92 ms

local u0 = {
    KEY = "n2_notify_optin",
    MOMENTS = {win = true, daily = true, rewards = true},
    STEPS = {
        shown = true,
        accepted = true,
        declined = true,
        away = true,
        system_closed = true,
        unavailable = true,
    },
    MIN_SESSION = 120,
    MIN_GAMES = 1,
    DECLINE_DAYS = {2, 7, 21},
    MAX_DECLINES = 3,
    ACCEPT_DAYS = 30,
    FOREVER = 315360000,
}

function u0.gate(a1) -- Line: 56; upvalues: u0 (val); types: a1: table
    if a1.moment ~= nil and u0.MOMENTS[a1.moment] then
        if a1.askedThisSession then
            return "asked"
        end

        if a1.inMatch then
            return "in_match"
        end

        if (a1.games or 0) < u0.MIN_GAMES then
            return "new_player"
        end

        if a1.sessionSeconds < u0.MIN_SESSION then
            return "early"
        end

        if a1.waitUntil and a1.now < a1.waitUntil then
            return "waiting"
        end

        if not a1.lobbyClear then
            return "busy"
        end

        return "ok"
    end

    return "no_moment"
end

function u0.waitAfter(a1, a2) -- Line: 82; upvalues: u0 (val); types: a1: string, a2: number?
    if a1 == "accepted" then
        return u0.ACCEPT_DAYS * 86400
    end

    local v1 = math.max(1, (math.floor(a2 or 1)))

    if u0.MAX_DECLINES + 1 <= v1 then
        return u0.FOREVER
    end

    return u0.DECLINE_DAYS[math.min(v1, #u0.DECLINE_DAYS)] * 86400
end

function u0.copy(a1) -- Line: 97; types: a1: string?
    return {
        title = "GET NOTIFIED",
        sub = "We'll tell you when your daily reward, free crates & pass rewards are ready.",
        head = if a1 ~= "daily" then
            if a1 ~= "win" then "More free rewards are on the way" else "Nice win! Never miss a free reward"
        else
            "Your next daily reward unlocks tomorrow",
    }
end

function u0.rewardsReadyAt(a1, a2, a3) -- Line: 108; types: a1: number, a2: number, a3: number
    local v1 = a1 // 86400
    return (math.max(if not (v1 <= a2) then a1 else (v1 + 1) * 86400, a1 + a3))
end

return u0