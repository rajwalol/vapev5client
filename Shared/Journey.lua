-- Script path: game:GetService("ReplicatedStorage").Shared.Journey
-- Decompile time: 12.33 ms

local Config = require(script.Parent.Config)
local Progress = require(script.Parent.Progress)
local VipTrial = require(script.Parent.VipTrial)
local u15 = {FIRST = "first_journey", TOMORROW = "tomorrow_reward", STEPS = Config.starterGoal.games}

function u15.eligible(a1) -- Line: 12; upvalues: u15 (val); types: a1: number
    local v1 = false

    if a1 >= 1 then
        v1 = false

        if a1 <= u15.STEPS then
            v1 = a1 % 1 == 0
        end
    end

    return v1
end

function u15.goal(a1, a2, a3, a4)
    -- Line: 17
    -- upvalues: u15 (val), Config (val), Progress (val)
    -- types: a1: number, a2: boolean, a3: boolean, a4: boolean
    if a1 ~= u15.STEPS then
        if a4 and a1 == Config.vipTrial.afterGames - 1 then
            return (("Next · %*h VIP trial"):format(Config.vipTrial.seconds / 3600))
        end

        return (("Goal · 2x XP for %*"):format((Progress.duration(Config.starterGoal.xpBoost))))
    end

    if a3 then
        return "VIP trial active!"
    end

    if a2 then
        return "Starter bonus earned!"
    end

    return "Starter goal complete!"
end

function u15.canPreviewVip(a1, a2, a3)
    -- Line: 30
    -- upvalues: VipTrial (val), Config (val)
    -- types: a1: string?, a2: boolean?, a3: number?
    local v1 = false

    if a2 == false then
        v1 = VipTrial.shouldStart(a1, Config.vipTrial.afterGames, false, a3)
    end

    return v1
end

function u15.preview(a1, a2) -- Line: 37; upvalues: Progress (val); types: a2: number
    if a1 and a1.daily and a1.saleDay == a2 then
        local daily = a1.daily
        local v1 = Progress.tomorrowDaily(daily.day)
        local v2 = Progress.rewardParts((Progress.dailyReward(v1)))
        local v3 = v2[1]
        local v4 = nil
        local v5 = nil

        for i, j in v2, v4, v5 do
            if j.kind == "item" and j.ref and a1.owned[j.ref] then
                continue
            end

            if j.kind ~= "coins" then
                v3 = j
                break
            end
        end

        local v6 = {day = v1, claimed = daily.claimed}
        local streak = daily.streak or daily.day
        v6.streak = streak
        v6.reward = if v3.ref ~= "cape_storm" then v3.text else "Storm Cape"
        v6.art = if v3.ref ~= "cape_storm" then
            if v3.ref ~= "bedbreak_lightning" then
                if v3.ref ~= "shot_ember" then
                    if v3.ref ~= "spray_crown" then nil else "daily_crown_spray"
                else
                    "daily_ember_trail"
            else
                "daily_lightning_strike"
        else
            "daily_storm_cape"
        v6.icon = v3.icon

        return v6
    end

    return nil
end

return u15