-- Script path: game:GetService("ReplicatedStorage").Shared.VipTrial
-- Decompile time: 7.12 ms

local Config = require(script.Parent.Config)
local u5 = {KEY = "m6_vip_trial", ARM = "test", TRAIL = Config.passes.vip.trail}
u5.PERKS = table.freeze({
    ("%*x coins from every reward"):format(Config.passes.vip.coins),
    "1 free Save My Loot each day",
    "The Gold Trail",
    "[VIP] badge in chat",
})

local function given(a1) -- Line: 36
    local v1 = false

    if type(a1) == "number" then
        v1 = a1 > 0
    end

    return v1
end

function u5.reachesMoment(a1, a2, a3)
    -- Line: 40
    -- upvalues: Config (val)
    -- types: a1: number, a2: boolean, a3: number?
    local v1 = false

    if a1 == Config.vipTrial.afterGames then
        v1 = not a2

        if v1 then
            local v2 = false

            if type(a3) == "number" then
                v2 = a3 > 0
            end

            v1 = not v2
        end
    end

    return v1
end

function u5.shouldStart(a1, a2, a3, a4)
    -- Line: 44
    -- upvalues: u5 (val)
    -- types: a1: string?, a2: number, a3: boolean, a4: number?
    local v1 = false

    if a1 == u5.ARM then
        v1 = u5.reachesMoment(a2, a3, a4)
    end

    return v1
end

function u5.endsAt(a1) -- Line: 48; upvalues: Config (val); types: a1: number
    return a1 + Config.vipTrial.seconds
end

function u5.active(a1, a2, a3) -- Line: 52; types: a1: number?, a2: boolean, a3: number
    local v1 = not a2

    if v1 then
        v1 = false

        if type(a1) == "number" then
            v1 = a1 > 0
        end

        if v1 then
            v1 = a3 < a1
        end
    end

    return v1
end

function u5.stage(a1, a2, a3, a4) -- Line: 59; types: a1: number?, a2: boolean, a3: table?, a4: number
    local v1 = false

    if type(a1) == "number" then
        v1 = a1 > 0
    end

    if not v1 then
        return "none"
    end

    if a2 then
        return "done"
    end

    v1 = a3 or {}

    if a4 < a1 then
        if v1.started then
            return "running"
        end

        return "welcome"
    end

    if v1.ended then
        return "done"
    end

    return "ended"
end

function u5.chipText(a1) -- Line: 76; types: a1: number
    local v1 = math.max(0, a1)

    if v1 >= 3600 then
        return (("VIP %*H LEFT"):format((math.ceil(v1 / 3600 - 1e-09))))
    end

    return (("VIP %*M LEFT"):format((math.max(1, (math.ceil(v1 / 60 - 1e-09))))))
end

function u5.wornTrail(a1, a2, a3, a4)
    -- Line: 87
    -- upvalues: u5 (val)
    -- types: a1: string, a2: string, a3: boolean, a4: boolean
    if not a4 then
        if a1 == u5.TRAIL and not a3 and not a4 then
            return a2
        end

        return a1
    end

    if a1 ~= "" and a1 ~= a2 then
        if a1 == u5.TRAIL and not a3 and not a4 then
            return a2
        end

        return a1
    end

    return u5.TRAIL
end

return table.freeze(u5)