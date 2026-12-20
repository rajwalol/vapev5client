-- Script path: game:GetService("ReplicatedStorage").Shared.RookieBotVoid
-- Decompile time: 4.37 ms

local u0 = {KEY = "v2_rookie_bot_void", UNDER_GAMES = 3, LOW_DIFFICULTY = 0.35}
u0.ARMS = table.freeze({"control", "soft_kb", "bot_void_net"})
u0.BOT_NET_MAX = 2
u0.TOUCH_KB_SCALE = 0.45
u0.OTHER_KB_SCALE = 0.65

function u0.kbScale(a1, a2, a3) -- Line: 23; upvalues: u0 (val); types: a1: string?, a2: string?, a3: number?
    if a1 == "soft_kb" and type(a3) == "number" and not (u0.UNDER_GAMES <= a3) then
        if a2 == "touch" then
            return u0.TOUCH_KB_SCALE
        end

        return u0.OTHER_KB_SCALE
    end

    return 1
end

function u0.scaleHorizontal(a1, a2) -- Line: 34; types: a1: vector?, a2: number
    if a1 and a2 ~= 1 then
        return (Vector3.new(a1.X * a2, a1.Y, a1.Z * a2))
    end

    return a1
end

function u0.allowBotVoidRescue(a1, a2, a3, a4, a5)
    -- Line: 44
    -- upvalues: u0 (val)
    -- types: a1: string?, a2: number?, a3: boolean, a4: number, a5: number?
    if a1 ~= "bot_void_net" then
        return false
    end

    local v1 = false

    if type(a2) == "number" then
        v1 = a2 < u0.UNDER_GAMES
    end

    local v2 = false

    if type(a5) == "number" then
        v2 = a5 < u0.LOW_DIFFICULTY
    end

    if not v1 and not v2 then
        return false
    end

    return a3 and a4 < u0.BOT_NET_MAX
end

return table.freeze(u0)