-- Script path: game:GetService("ReplicatedStorage").Shared.FreeRewards
-- Decompile time: 21.64 ms

local u0 = {KEY = "r1_free_rewards_v2"}
u0.SUPPORTER = table.freeze({coins = 500, item = "balloon_gold_heart"})
u0.ONE_OFFS = table.freeze({
    group = {coins = 500, item = "kit_scout", crates = {brawl = 1}},
    favorite = {coins = 250},
    notify = {coins = 250, xpBoost = 900},
    invite = {coins = 500},
})
u0.GROUP_KIT = "kit_scout"
u0.GIFTS = table.freeze({
    {minutes = 5, text = "+100 Coins", reward = {coins = 100}},
    {minutes = 10, text = "2x XP (15m)", reward = {xpBoost = 900}},
    {minutes = 20, text = "+200 Coins", reward = {coins = 200}},
    {minutes = 30, text = "Brawl Key", reward = {crates = {brawl = 1}}},
    {minutes = 45, text = "+300 Coins", reward = {coins = 300}},
    {minutes = 60, text = "Brawl Key", reward = {crates = {brawl = 1}}},
})
u0.CODE_MAX = 24
u0.LIKE_STEPS = table.freeze({
    shown = true,
    opened = true,
    guide = true,
    menu = true,
    favorited = true,
    leave = true,
})

function u0.enabled(a1) -- Line: 85; types: a1: string?
    return a1 == "test"
end

function u0.oneOff(a1, a2, a3) -- Line: 91; upvalues: u0 (val); types: a1: string, a2: string?, a3: table?
    if u0.enabled(a2) then
        return u0.ONE_OFFS[a1]
    end

    local v1 = if not a3 then nil else a3[a1]

    if v1 then
        return {coins = v1}
    end

    return nil
end

function u0.isFreshJoin(a1, a2) -- Line: 104; types: a2: number
    if type(a1) ~= "table" then
        return true
    end

    local v1 = true

    if a1.SourceGameId ~= a2 then
        v1 = a1.TeleportData ~= nil
    end

    return not v1
end

function u0.rejoined(a1, a2) -- Line: 119; types: a1: table, a2: boolean
    local v1 = a2

    if v1 then
        v1 = false

        if 0 < a1.LikeOpenedAt then
            v1 = not a1.LikeRejoined and not a1.LikeClaimed
        end
    end

    return v1
end

function u0.supporterCheck(a1) -- Line: 123; types: a1: table
    if a1.LikeClaimed then
        return "claimed"
    end

    if not a1.LikeFavorited then
        return "favorite"
    end

    if not a1.LikeRejoined then
        return "rejoin"
    end

    return nil
end

function u0.day(a1) -- Line: 140; types: a1: number
    return a1 // 86400
end

function u0.nextReset(a1) -- Line: 145; upvalues: u0 (val); types: a1: number
    return (u0.day(a1) + 1) * 86400
end

function u0.freshDay(a1, a2) -- Line: 149; upvalues: u0 (val); types: a1: table, a2: number
    local v1 = u0.day(a2)

    if a1.PlaytimeDay == v1 then
        return false
    end

    a1.PlaytimeDay = v1
    a1.PlaytimeSeconds = 0
    a1.PlaytimeClaimed = {}

    return true
end

function u0.accrue(a1, a2, a3) -- Line: 161; upvalues: u0 (val); types: a1: table, a2: number, a3: number
    u0.freshDay(a1, a3)

    local v1 = math.max(a2, (u0.day(a3)) * 86400)

    if v1 < a3 then
        a1.PlaytimeSeconds = a1.PlaytimeSeconds + (a3 - v1)
    end
end

function u0.giftStatus(a1, a2) -- Line: 169; upvalues: u0 (val); types: a1: table, a2: number
    local v1 = u0.GIFTS[a2]

    if not v1 then
        return nil
    end

    if a1.PlaytimeClaimed[tostring(a2)] then
        return "claimed"
    end

    local PlaytimeSeconds = a1.PlaytimeSeconds

    if v1.minutes * 60 <= PlaytimeSeconds then
        return "ready"
    end

    return "locked"
end

function u0.normalizeCode(a1) -- Line: 181; upvalues: u0 (val)
    if type(a1) == "string" then
        local v1 = #a1

        if not (u0.CODE_MAX * 4 < v1) then
            v1 = string.upper((string.gsub(a1, "%s+", "")))

            if v1 ~= "" and not (u0.CODE_MAX < #v1) and string.match(v1, "^[%w_%-]+$") then
                return v1
            end

            return nil
        end
    end

    return nil
end

function u0.redeem(a1, a2, a3, a4) -- Line: 195; upvalues: u0 (val); types: a1: table, a2: table, a4: number
    local v1 = u0.normalizeCode(a3)

    if not v1 then
        return nil, nil, "invalid"
    end

    local v2 = a1[v1]

    if not v2 then
        return v1, nil, "unknown"
    end

    if v2.expires and v2.expires <= a4 then
        return v1, nil, "expired"
    end

    if a2[v1] then
        return v1, nil, "claimed"
    end

    return v1, v2.reward, nil
end

function u0.state(a1, a2, a3) -- Line: 236; upvalues: u0 (val); types: a2: number, a3: boolean
    return {
        enabled = a3,
        supporter = {
            opened = 0 < a1.LikeOpenedAt,
            favorited = a1.LikeFavorited,
            rejoined = a1.LikeRejoined,
            claimed = a1.LikeClaimed,
        },
        notify = a1.NotifyRewardClaimed,
        group = a1.GroupRewardClaimed,
        favorite = a1.FavoriteRewardClaimed,
        playSeconds = a1.PlaytimeSeconds,
        playClaimed = table.clone(a1.PlaytimeClaimed),
        syncedAt = a2,
        nextResetAt = u0.nextReset(a2),
        xpBoostUntil = a1.XpBoostUntil,
    }
end

function u0.playedNow(a1, a2, a3) -- Line: 260; types: a1: table, a2: number, a3: number?
    if a3 and a1.nextResetAt <= a3 then
        return (math.max(0, a3 - a1.nextResetAt))
    end

    return a1.playSeconds + math.max(0, a2)
end

function u0.giftStatusFor(a1, a2, a3) -- Line: 268; upvalues: u0 (val); types: a1: table, a2: number, a3: number
    local v1 = u0.GIFTS[a2]

    if not v1 then
        return nil
    end

    if a1.playClaimed[tostring(a2)] then
        return "claimed"
    end

    if v1.minutes * 60 <= a3 then
        return "ready"
    end

    return "locked"
end

function u0.supporterReady(a1) -- Line: 281; types: a1: table
    local supporter = a1.supporter
    return not supporter.claimed and supporter.favorited and supporter.rejoined
end

function u0.readyCount(a1, a2) -- Line: 287; upvalues: u0 (val); types: a1: table, a2: number
    if not a1.enabled then
        return 0
    end

    local v1 = 0

    if u0.supporterReady(a1) then
        v1 = v1 + 1
    end

    if not a1.notify then
        v1 = v1 + 1
    end

    for i in u0.GIFTS do
        if u0.giftStatusFor(a1, i, a2) == "ready" then
            v1 = v1 + 1
        end
    end

    return v1
end

function u0.nextGiftIn(a1, a2) -- Line: 307; upvalues: u0 (val); types: a1: table, a2: number
    for i, j in u0.GIFTS do
        if u0.giftStatusFor(a1, i, a2) == "locked" then
            return j.minutes * 60 - a2
        end
    end

    return nil
end

function u0.codeMessage(a1) -- Line: 317; types: a1: table?
    if type(a1) ~= "table" then
        return "Try again in a moment.", false
    end

    if not a1.ok then
        if a1.reason == "claimed" then
            return "Already redeemed", false
        end

        if a1.reason == "expired" then
            return "That code has expired", false
        end

        if a1.reason == "busy" then
            return "Slow down! Try again in a moment.", false
        end

        return "Invalid code", false
    end

    local v1 = {}

    if type(a1.coins) == "number" and 0 < a1.coins then
        table.insert(v1, (("+%* Coins"):format(a1.coins)))
    end

    if type(a1.items) == "table" and #a1.items > 0 then
        table.insert(v1, (("+%* item%*"):format(#a1.items, if #a1.items ~= 1 then "s" else "")))
    end

    if type(a1.crates) == "table" and next(a1.crates) then
        table.insert(v1, "+crates")
    end

    return if not (#v1 > 0) then "Redeemed!" else ("Redeemed! %*"):format((table.concat(v1, ", "))), true
end

return table.freeze(u0)