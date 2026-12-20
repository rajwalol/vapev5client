-- Script path: game:GetService("ReplicatedStorage").Shared.ModeRules
-- Decompile time: 15.13 ms

local u0 = {}
u0.DEFAULT = table.freeze({})

function u0.of(a1) -- Line: 85; upvalues: u0 (val)
    local rules = if type(a1) ~= "table" then nil else a1.rules

    if type(rules) == "table" then
        return rules
    end

    return u0.DEFAULT
end

function u0.hasBeds(a1) -- Line: 91; upvalues: u0 (val)
    return u0.of(a1).beds ~= false
end

function u0.respawnTime(a1, a2) -- Line: 96; upvalues: u0 (val); types: a2: number
    local respawnTime = u0.of(a1).respawnTime

    if type(respawnTime) == "number" and respawnTime >= 0 then
        return respawnTime
    end

    return a2
end

function u0.humanShare(a1, a2) -- Line: 103; upvalues: u0 (val); types: a2: number
    local humanShare = u0.of(a1).humanShare

    if type(humanShare) == "number" and humanShare > 0 then
        return (math.min(humanShare, 1))
    end

    return a2
end

function u0.staging(a1, a2) -- Line: 111; upvalues: u0 (val); types: a2: table
    local staging = u0.of(a1).staging

    if type(staging) ~= "table" then
        return a2
    end

    local countdown_2 = if type(staging.countdown) ~= "number" then
        a2.countdown
    else
        staging.countdown
    local full_2 = if type(staging.full) ~= "number" then a2.full else staging.full
    local close_2 = if type(staging.close) ~= "number" then a2.close else staging.close

    return {
        countdown = countdown_2,
        full = math.min(full_2, countdown_2),
        lock = a2.lock,
        close = math.max(close_2, a2.lock),
    }
end

u0.MAX_ISLAND_RATE = 4

function u0.islandRate(a1, a2, a3, a4) -- Line: 141; upvalues: u0 (val); types: a2: string, a3: number, a4: number
    local islandSupply = u0.of(a1).islandSupply

    if type(islandSupply) == "table" and not (a3 <= 0) and not (a4 <= 0) then
        local v1 = islandSupply[a2]

        if type(v1) == "number" and not (islandSupply.players <= 0) then
            return (math.clamp(v1 * a4 / (islandSupply.players * a3), 1, u0.MAX_ISLAND_RATE))
        end

        return 1
    end

    return 1
end

function u0.upgradePrice(a1, a2) -- Line: 154; upvalues: u0 (val); types: a2: number
    local upgradePrice = u0.of(a1).upgradePrice

    if type(upgradePrice) == "number" and upgradePrice > 0 then
        return (math.max(1, (math.floor(a2 * upgradePrice + 0.5))))
    end

    return a2
end

function u0.baseRadius(a1, a2) -- Line: 160; upvalues: u0 (val); types: a2: number
    local baseRadius = u0.of(a1).baseRadius

    if type(baseRadius) == "number" and baseRadius > 0 then
        return baseRadius
    end

    return a2
end

function u0.paysKill(a1, a2) -- Line: 166; upvalues: u0 (val); types: a2: number
    local rewardKills = u0.of(a1).rewardKills
    local v1 = true

    if type(rewardKills) == "number" then
        v1 = a2 <= rewardKills
    end

    return v1
end

function u0.rewardedKills(a1, a2) -- Line: 172; upvalues: u0 (val); types: a2: table
    local v1 = a2.kills or 0
    local rewardKills = u0.of(a1).rewardKills

    if rewardKills then
        v1 = math.min(v1, (math.max(0, rewardKills - (a2.killsBefore or 0))))
    end

    local v2 = math.clamp((a2.finalKills or 0) - (a2.unpaidFinalKills or 0), 0, v1)

    return v1 - v2, v2
end

function u0.joinInProgress(a1) -- Line: 191; upvalues: u0 (val)
    local joinInProgress = u0.of(a1).joinInProgress

    if type(joinInProgress) == "table"
        and type(joinInProgress.cutoff) == "number"
        and 0 < joinInProgress.cutoff then
        return joinInProgress
    end

    return nil
end

function u0.joinOpen(a1, a2) -- Line: 198; upvalues: u0 (val); types: a2: number
    local v1 = u0.joinInProgress(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = a2 < v1.cutoff
    end

    return v2
end

function u0.joinAdmits(a1, a2) -- Line: 205; upvalues: u0 (val); types: a2: number
    local v1 = u0.joinInProgress(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = a2 < v1.cutoff + (v1.arriveGrace or 0)
    end

    return v2
end

function u0.resultCounts(a1, a2, a3) -- Line: 213; upvalues: u0 (val); types: a2: number?, a3: number
    if a2 == nil then
        return true
    end

    local v1 = u0.joinInProgress(a1)

    return (v1 and v1.resultAfter or 0) <= a3 - math.max(0, a2)
end

function u0.leader(a1) -- Line: 224; types: a1: table
    local v1 = nil
    local v2 = (-1 / 0)
    local v3 = false

    for i, j in a1 do
        if v2 < j then
            v1 = i
            v2 = j
            v3 = false
        elseif j == v2 then
            v3 = true
        end
    end

    if not v3 and not (v2 <= 0) then
        return v1
    end

    return nil
end

return table.freeze(u0)