-- Script path: game:GetService("ReplicatedStorage").Shared.Ranked
-- Decompile time: 41.67 ms

local u0 = {
    MIN_GAMES = 5,
    GRANDMASTER_TOP = 50,
    SHIELD_CHARGES = 2,
    COMBAT_RP_CAP = 15,
    BED_RP = 4,
    FINAL_RP = 3,
    BED_POINTS = 5,
    FINAL_POINTS = 3,
    MIN_PARTICIPATION_SECONDS = 90,
}
local u12 = os.time({
    year = 2026,
    month = 11,
    day = 30,
    hour = 0,
    min = 0,
    sec = 0,
})
local u13 = {35, 18, 10, 2, -8, -14, -18, -22}
local u22 = {50, 20, 10, 5, 4, 4, 4, 4}
local u31 = {"I", "II", "III"}
u0.TIERS = table.freeze({
    table.freeze({
        id = "bronze",
        name = "Bronze",
        index = 1,
        minRp = 0,
        maxRp = 300,
        divisions = 3,
        hex = "CD7F32",
        multiplier = 1,
        lossScale = 0.5,
        promoBonus = 0,
        color = Color3.fromRGB(205, 127, 50),
    }),
    table.freeze({
        id = "silver",
        name = "Silver",
        index = 2,
        minRp = 300,
        maxRp = 700,
        divisions = 3,
        hex = "C8D4E6",
        multiplier = 1.15,
        lossScale = 0.6,
        promoBonus = 75,
        color = Color3.fromRGB(200, 212, 230),
    }),
    table.freeze({
        id = "gold",
        name = "Gold",
        index = 3,
        minRp = 700,
        maxRp = 1200,
        divisions = 3,
        hex = "FFD23C",
        multiplier = 1.3,
        lossScale = 0.85,
        promoBonus = 150,
        color = Color3.fromRGB(255, 210, 60),
    }),
    table.freeze({
        id = "platinum",
        name = "Platinum",
        index = 4,
        minRp = 1200,
        maxRp = 1850,
        divisions = 3,
        hex = "4EE6DC",
        multiplier = 1.5,
        lossScale = 1,
        promoBonus = 250,
        color = Color3.fromRGB(78, 230, 220),
    }),
    table.freeze({
        id = "diamond",
        name = "Diamond",
        index = 5,
        minRp = 1850,
        maxRp = 2650,
        divisions = 3,
        hex = "46A6FF",
        multiplier = 1.75,
        lossScale = 1,
        promoBonus = 400,
        color = Color3.fromRGB(70, 166, 255),
    }),
    table.freeze({
        id = "emerald",
        name = "Emerald",
        index = 6,
        minRp = 2650,
        maxRp = 3600,
        divisions = 3,
        hex = "3CE678",
        multiplier = 2,
        lossScale = 1.1,
        promoBonus = 650,
        color = Color3.fromRGB(60, 230, 120),
    }),
    table.freeze({
        id = "master",
        name = "Master",
        index = 7,
        minRp = 3600,
        divisions = 1,
        hex = "C662FF",
        multiplier = 2.5,
        lossScale = 1.15,
        promoBonus = 1000,
        color = Color3.fromRGB(198, 98, 255),
    }),
    (table.freeze({
        id = "grandmaster",
        name = "Grandmaster",
        index = 8,
        minRp = 3600,
        divisions = 1,
        hex = "FF5272",
        multiplier = 2.5,
        lossScale = 1.15,
        promoBonus = 0,
        grandmaster = true,
        color = Color3.fromRGB(255, 82, 114),
    })),
})
local u102 = {}

for i, j in u0.TIERS do
    u102[j.id] = j
end

u0.MILESTONES = table.freeze({
    table.freeze({
        id = "rw_wins_3",
        name = "Win 3 Ranked Matches",
        stat = "wins",
        goal = 3,
        points = 120,
        icon = "ui_win",
    }),
    table.freeze({
        id = "rw_beds_8",
        name = "Break 8 Ranked Beds",
        stat = "beds",
        goal = 8,
        points = 100,
        icon = "ui_bed_break",
    }),
    table.freeze({
        id = "rw_finals_10",
        name = "Get 10 Ranked Final Kills",
        stat = "finals",
        goal = 10,
        points = 120,
        icon = "ui_kill",
    }),
    table.freeze({
        id = "rw_games_15",
        name = "Play 15 Ranked Matches",
        stat = "games",
        goal = 15,
        points = 150,
        icon = "icon_sword_diamond",
    }),
    (table.freeze({
        id = "rw_wins_10",
        name = "Win 10 Ranked Matches",
        stat = "wins",
        goal = 10,
        points = 350,
        icon = "ui_badges",
    })),
})

function u0.isRankedMode(a1) -- Line: 259
    local v1 = true

    if a1 ~= "ranked_solo" then
        v1 = a1 == "ranked_doubles"
    end

    return v1
end

function u0.tierById(a1) -- Line: 263; upvalues: u102 (val); types: a1: string?
    if type(a1) ~= "string" then
        return nil
    end

    return u102[a1]
end

function u0.season(a1) -- Line: 270; upvalues: u12 (val); types: a1: number?
    local v1 = a1 or os.time()

    if v1 < u12 then
        return 1
    end

    return math.floor((v1 - u12) / 3628800) + 1
end

function u0.seasonEnds(a1) -- Line: 278; upvalues: u12 (val); types: a1: number
    return u12 + math.max(1, (math.floor(a1))) * 3628800
end

function u0.seasonTimeLeft(a1) -- Line: 282; upvalues: u0 (val); types: a1: number?
    local v1 = a1 or os.time()
    local v2 = math.max(0, (u0.seasonEnds((u0.season(v1)))) - v1)

    return v2 // 86400, v2 % 86400 // 3600, v2
end

function u0.rankOf(a1, a2) -- Line: 292; upvalues: u0 (val), u102 (val), u31 (val); types: a1: number, a2: number?
    local v1
    local v2 = math.max(0, (math.floor(a1)))
    local grandmaster = u0.TIERS[1]

    for i = 1, 7 do
        v1 = u0.TIERS[i]

        if not (v1.minRp <= v2) then
            break
        end

        grandmaster = v1
    end

    local v3 = false

    if grandmaster.id == "master" then
        v3 = false

        if type(a2) == "number" then
            v3 = false

            if a2 >= 1 then
                v3 = a2 <= u0.GRANDMASTER_TOP
            end
        end
    end

    if v3 then
        grandmaster = u102.grandmaster
    end

    local v4 = 1
    local v5 = ""
    v1 = nil
    local v6 = 1

    if 1 < grandmaster.divisions and grandmaster.maxRp then
        local maxRp
        local v7 = (grandmaster.maxRp - grandmaster.minRp) / grandmaster.divisions
        v4 = math.clamp(math.floor((v2 - grandmaster.minRp) / v7) + 1, 1, grandmaster.divisions)
        v5 = u31[v4] or "I"
        local v8 = grandmaster.minRp + math.floor((v4 - 1) * v7)
        v1 = if v4 ~= grandmaster.divisions then
            grandmaster.minRp + math.floor(v4 * v7)
        else
            grandmaster.maxRp
        v6 = if not (v8 < maxRp) then 1 else math.clamp((v2 - v8) / (maxRp - v8), 0, 1)
    end

    local name_2 = if v5 == "" then grandmaster.name else ("%* %*"):format(grandmaster.name, v5)

    return {
        tier = grandmaster,
        division = v4,
        roman = v5,
        label = name_2,
        shortLabel = if v3 then
            "GM"
        else
            if v5 == "" then
                string.upper(grandmaster.name)
            else
                ("%* %*"):format(string.upper(grandmaster.name), v5),
        rp = v2,
        floorRp = grandmaster.minRp,
        nextRp = v1,
        progress = v6,
        isGrandmaster = v3,
    }
end

function u0.meetsTier(a1, a2, a3)
    -- Line: 348
    -- upvalues: u102 (val), u0 (val)
    -- types: a1: number, a2: string?, a3: number?
    if type(a2) == "string" and a2 ~= "" then
        local v1 = u102[a2]

        if not v1 then
            return true
        end

        return v1.index <= (u0.rankOf(a1, a3)).tier.index
    end

    return true
end

function u0.rpWindow(a1) -- Line: 361; types: a1: number
    if a1 < 15 then
        return 250
    end

    if a1 < 30 then
        return 500
    end

    if a1 < 45 then
        return 900
    end

    return (1 / 0)
end

function u0.softResetRp(a1) -- Line: 373; types: a1: number
    if a1 <= 0 then
        return 0
    end

    return (math.floor(a1 * 0.55))
end

function u0.leavePenaltySeconds(a1) -- Line: 381; types: a1: number
    if a1 <= 1 then
        return 120
    end

    if a1 == 2 then
        return 300
    end

    return 900
end

function u0.evaluateMatch(a1) -- Line: 391; upvalues: u0 (val), u13 (val), u22 (val); types: a1: table
    local v1, v2, v3
    local v4 = math.max(0, (math.floor(a1.rp)))
    local v5 = math.max(v4, (math.floor(a1.peakRp)))
    local v6 = math.max(0, (math.floor(a1.shield)))
    local v7 = u0.rankOf(v4)
    local v8 = math.max(2, a1.teamsCount or 8)
    local v9 = math.clamp(math.floor(a1.placement), 1, v8)
    local v10 = false

    if v9 == 1 then
        v10 = a1.forfeit ~= true
    end

    local v11 = if v8 ~= 8 then
        math.clamp(math.round((v9 - 1) / (v8 - 1) * 7) + 1, 1, 8)
    else
        v9
    v9 = if not a1.forfeit then u13[v11] else u13[8]
    v8 = if not (v9 < 0) then v9 else math.round(v9 * v7.tier.lossScale)
    v9 = math.max(0, (math.floor(a1.bedsBroken)))
    local v12 = math.max(0, (math.floor(a1.humanFinalKills)))
    local v13 = if not a1.forfeit then
        math.min(u0.COMBAT_RP_CAP, v9 * u0.BED_RP + v12 * u0.FINAL_RP)
    else
        0
    local v14 = if not v10 then 0 else math.max(0, (math.floor(a1.streak))) + 1
    local v15 = 0

    if v10 and v14 >= 2 then
        v2 = if not (v14 >= 4) then 0.25 else 0.5
        v15 = math.round((v8 + v13) * v2)
    end

    v2 = v8 + v13 + v15

    if v10 and v2 < 10 then
        v2 = 10
    end

    local floorRp = math.max(0, v4 + v2)
    local SHIELD_CHARGES = v6
    local v16 = false

    if v2 < 0 and floorRp < v7.floorRp and 0 < v7.floorRp and v6 > 0 then
        floorRp = v7.floorRp
        SHIELD_CHARGES = v6 - 1
        v16 = true
    end

    v2 = math.max(0, floorRp)
    local v17 = v2 - v4
    v6 = math.max(v5, v2)
    v5 = u0.rankOf(v2)
    v4 = v7.tier.index < v5.tier.index
    local v18 = v5.tier.index < v7.tier.index

    if v4 then
        SHIELD_CHARGES = u0.SHIELD_CHARGES
    elseif v18 then
        SHIELD_CHARGES = 0
    end

    local v19 = 0
    local v20 = {}
    local promoClaimed = a1.promoClaimed or {}

    for i = 2, 7 do
        v3 = u0.TIERS[i]

        if v3.minRp <= v6 and not promoClaimed[v3.id] and 0 < v3.promoBonus then
            v19 = v19 + v3.promoBonus
            table.insert(v20, v3.id)
        end
    end

    local multiplier = v7.tier.multiplier
    local v21 = 0

    if not v1.forfeit then
        local v22 = u22[v11] or 0

        if v11 >= 4 and v1.matchSeconds < u0.MIN_PARTICIPATION_SECONDS then
            v22 = 0
        end

        v21 = math.round((v22 + (v9 * u0.BED_POINTS + v12 * u0.FINAL_POINTS)) * multiplier)
    end

    return {
        won = v10,
        rpDelta = v17,
        newRp = v2,
        newPeakRp = v6,
        newShield = SHIELD_CHARGES,
        newStreak = v14,
        shieldUsed = v16,
        promoted = v4,
        demoted = v18,
        oldTier = v7,
        newTier = v5,
        placementRp = v8,
        combatRp = v13,
        streakBonusRp = v15,
        pointsEarned = v21,
        promoBonusPoints = v19,
        promoTierIds = v20,
        multiplier = multiplier,
    }
end

u0.EOS_REWARDS = table.freeze({
    bronze = table.freeze({
        tierId = "bronze",
        points = 50,
        coins = 250,
        crate = "brawl",
        crateCount = 1,
    }),
    silver = table.freeze({
        tierId = "silver",
        points = 125,
        coins = 500,
        crate = "brawl",
        crateCount = 2,
    }),
    gold = table.freeze({
        tierId = "gold",
        points = 250,
        coins = 1000,
        crate = "brawl",
        crateCount = 2,
        title = "title_eos_gold",
    }),
    platinum = table.freeze({
        tierId = "platinum",
        points = 400,
        coins = 1500,
        crate = "brawl",
        crateCount = 3,
        title = "title_eos_platinum",
    }),
    diamond = table.freeze({
        tierId = "diamond",
        points = 650,
        coins = 2500,
        crate = "brawl",
        crateCount = 2,
        title = "title_eos_diamond",
    }),
    emerald = table.freeze({
        tierId = "emerald",
        points = 1000,
        coins = 4000,
        crate = "brawl",
        crateCount = 2,
        title = "title_eos_emerald",
    }),
    master = table.freeze({
        tierId = "master",
        points = 1500,
        coins = 6000,
        crate = "brawl",
        crateCount = 2,
        title = "title_eos_master",
    }),
    grandmaster = table.freeze({
        tierId = "grandmaster",
        points = 2500,
        coins = 10000,
        crate = "mythic",
        crateCount = 1,
        title = "title_eos_gm",
    }),
})
local u175 = {
    bronze = "&6",
    silver = "&7",
    gold = "&e&l",
    platinum = "&3&l",
    diamond = "&b&l",
    emerald = "&a&l",
    master = "&d&l",
    grandmaster = "&c&l",
}
local u176 = {
    bronze = "BRZ",
    silver = "SLV",
    gold = "GLD",
    platinum = "PLT",
    diamond = "DIA",
    emerald = "EMR",
    master = "MST",
    grandmaster = "GM",
}

function u0.chatTag(a1) -- Line: 585; upvalues: u176 (val), u175 (val); types: a1: string?
    if type(a1) == "string" and a1 ~= "" and a1 ~= "bronze" then
        local v1 = u176[a1]
        local v2 = u175[a1]

        if v1 and v2 then
            return (("%*[%*]"):format(v2, v1))
        end

        return nil
    end

    return nil
end

function u0.freshSeason(a1, a2) -- Line: 601; upvalues: u0 (val); types: a2: number?
    local v1 = u0.season(a2)

    if a1.RankedSeason == v1 then
        return false
    end

    local v2 = a1.RankedSeason or 0
    local v3 = math.max(a1.RankedPeakRP or 0, a1.RankedRP or 0)

    if v2 > 0 then
        local v4 = a1.RankedGames or 0

        if v4 > 0 then
            v4 = tostring(v2)
            local RankedEosClaimed = a1.RankedEosClaimed or {}
            a1.RankedEosClaimed = RankedEosClaimed

            if not a1.RankedEosClaimed[v4] then
                local v5 = u0.rankOf(v3, nil)
                local v6 = u0.EOS_REWARDS[v5.tier.id]

                if v6 then
                    a1.RankedEosClaimed[v4] = true
                    a1.RankedPoints = (a1.RankedPoints or 0) + v6.points
                    a1.Coins = (a1.Coins or 0) + v6.coins

                    if v6.crate then
                        local BonusCrates = a1.BonusCrates or {}
                        a1.BonusCrates = BonusCrates
                        a1.BonusCrates[v6.crate] = (a1.BonusCrates[v6.crate] or 0)
                            + (v6.crateCount or 1)
                    end

                    if v6.title then
                        local Owned = a1.Owned or {}
                        a1.Owned = Owned
                        a1.Owned[v6.title] = true
                    end

                    a1.RankedLastSeasonPeak = {
                        season = v2,
                        tier = v5.tier.id,
                        rp = v3,
                        points = v6.points,
                        title = v6.title,
                    }
                end
            end
        end
    end

    a1.RankedRP = if not (v2 > 0) then 0 else u0.softResetRp(a1.RankedRP or 0)
    a1.RankedSeason = v1
    a1.RankedPeakRP = a1.RankedRP
    a1.RankedShield = 0
    a1.RankedLeaveStrikes = 0
    a1.RankedLeavePenaltyUntil = 0
    v3 = {}

    for i = 2, 7 do
        v2 = u0.TIERS[i]

        if v2.minRp <= a1.RankedRP then
            v3[v2.id] = true
        end
    end

    a1.RankedPromoClaimed = v3

    return true
end

function u0.canQueue(a1, a2, a3) -- Line: 654; upvalues: u0 (val); types: a1: number, a2: number, a3: number
    local v1

    if a1 < u0.MIN_GAMES then
        v1 = u0.MIN_GAMES - math.max(0, (math.floor(a1)))
        return false, "min_games",
            (("Play %* more casual %* to unlock Ranked"):format(v1, if v1 ~= 1 then "games" else "game"))
    end

    if not (a3 < a2) then
        return true, nil, nil
    end

    v1 = math.ceil(a2 - a3)
    local v2 = v1 // 60
    local v3 = v1 % 60

    return false, "penalty",
        (("Ranked cooldown: %* remaining"):format(if not (v2 > 0) then ("%*s"):format(v3) else ("%*m %*s"):format(v2, v3)))
end

return table.freeze(u0)