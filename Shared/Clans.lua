-- Script path: game:GetService("ReplicatedStorage").Shared.Clans
-- Decompile time: 34.14 ms

local Ranked = require(script.Parent.Ranked)
local u5 = {
    CREATE_COST = 10000,
    CREATE_ROBUX = 79,
    MAX_MEMBERS = 25,
    MIN_NAME = 3,
    MAX_NAME = 18,
    MIN_TAG = 2,
    MAX_TAG = 5,
    MAX_MIN_WINS = 10000,
}
u5.WIN_REQ_OPTIONS = table.freeze({0, 5, 10, 25, 50, 100, 250, 500})
u5.RANK_REQ_OPTIONS = table.freeze({"", "silver", "gold", "platinum", "diamond", "emerald", "master"})
local u35 = {}

for i, j in u5.RANK_REQ_OPTIONS do
    u35[j] = true
end

u5.XP = table.freeze({game = 40, win = 100, bed = 30, kill = 8})
u5.EXTRA_WINS_PER_LEVEL = 40
u5.LEVELS = table.freeze({
    table.freeze({
        level = 1,
        winsRequired = 0,
        passXpBonus = 0,
        coinBonus = 0,
        label = "New Clan",
    }),
    table.freeze({
        level = 2,
        winsRequired = 3,
        passXpBonus = 0.05,
        coinBonus = 0,
        label = "+5% Pass XP",
    }),
    table.freeze({
        level = 3,
        winsRequired = 8,
        passXpBonus = 0.05,
        coinBonus = 0.03,
        label = "+5% XP, +3% Coins",
    }),
    table.freeze({
        level = 4,
        winsRequired = 15,
        passXpBonus = 0.08,
        coinBonus = 0.03,
        label = "+8% XP, +3% Coins",
    }),
    table.freeze({
        level = 5,
        winsRequired = 25,
        passXpBonus = 0.1,
        coinBonus = 0.05,
        label = "+10% XP, +5% Coins",
    }),
    table.freeze({
        level = 6,
        winsRequired = 40,
        passXpBonus = 0.1,
        coinBonus = 0.07,
        label = "+10% XP, +7% Coins",
    }),
    table.freeze({
        level = 7,
        winsRequired = 60,
        passXpBonus = 0.12,
        coinBonus = 0.08,
        label = "+12% XP, +8% Coins",
    }),
    table.freeze({
        level = 8,
        winsRequired = 85,
        passXpBonus = 0.15,
        coinBonus = 0.08,
        label = "+15% XP, +8% Coins",
    }),
    table.freeze({
        level = 9,
        winsRequired = 115,
        passXpBonus = 0.15,
        coinBonus = 0.1,
        label = "+15% XP, +10% Coins",
    }),
    (table.freeze({
        level = 10,
        winsRequired = 150,
        passXpBonus = 0.2,
        coinBonus = 0.12,
        label = "+20% XP, +12% Coins",
    })),
})
u5.CHEST_TIERS = table.freeze({
    table.freeze({
        tier = 1,
        xpGoal = 2000,
        name = "Iron Clan Chest",
        coins = 300,
        crate = "brawl",
        crateCount = 1,
    }),
    table.freeze({
        tier = 2,
        xpGoal = 6500,
        name = "Gold Clan Chest",
        coins = 750,
        crate = "brawl",
        crateCount = 1,
    }),
    (table.freeze({
        tier = 3,
        xpGoal = 15000,
        name = "Diamond Clan Chest",
        coins = 1500,
        crate = "brawl",
        crateCount = 2,
    })),
})

function u5.canManage(a1) -- Line: 154; types: a1: string?
    local v1 = true

    if a1 ~= "leader" then
        v1 = a1 == "officer"
    end

    return v1
end

function u5.canKick(a1, a2) -- Line: 159; types: a1: string?, a2: string?
    if a2 == "leader" then
        return false
    end

    if a1 ~= "leader" then
        if a1 == "officer" then
            return a2 == "member"
        end

        return false
    end

    local v1 = true

    if a2 ~= "officer" then
        v1 = a2 == "member"
    end

    return v1
end

function u5.canPromote(a1, a2) -- Line: 173; types: a1: string?, a2: string?
    local v1 = false

    if a1 == "leader" then
        v1 = a2 == "member"
    end

    return v1
end

function u5.canDemote(a1, a2) -- Line: 177; types: a1: string?, a2: string?
    local v1 = false

    if a1 == "leader" then
        v1 = a2 == "officer"
    end

    return v1
end

function u5.sanitizeMinWins(a1) -- Line: 183; upvalues: u5 (val)
    if type(a1) == "number" and a1 == a1 then
        return (math.clamp(math.floor(a1), 0, u5.MAX_MIN_WINS))
    end

    return 0
end

function u5.sanitizeMinRank(a1) -- Line: 190; upvalues: u35 (val)
    if type(a1) ~= "string" then
        return ""
    end

    local v1 = string.lower(a1)

    if u35[v1] then
        return v1
    end

    return ""
end

function u5.rankName(a1) -- Line: 201; upvalues: Ranked (val); types: a1: string?
    if type(a1) == "string" and a1 ~= "" then
        local v1 = Ranked.tierById(a1)

        if v1 then
            return v1.name
        end

        return "Any Rank"
    end

    return "Any Rank"
end

function u5.requirementLabel(a1, a2) -- Line: 210; upvalues: u5 (val); types: a1: number?, a2: string?
    local v1 = if type(a1) ~= "number" then 0 else if not (a1 > 0) then 0 else math.floor(a1)
    local v2 = u5.sanitizeMinRank(a2)

    if v1 > 0 and v2 ~= "" then
        return (("%*+ Wins · %*+"):format(v1, (u5.rankName(v2))))
    end

    if v1 > 0 then
        return (("%*+ Wins"):format(v1))
    end

    if v2 ~= "" then
        return (("%*+ Rank"):format((u5.rankName(v2))))
    end

    return nil
end

function u5.meetsRequirements(a1, a2, a3)
    -- Line: 224
    -- upvalues: u5 (val), Ranked (val)
    -- types: a1: table, a2: number, a3: number
    local v1 = u5.sanitizeMinWins(a1.minWins)
    local v2 = u5.sanitizeMinRank(a1.minRank)
    local v3 = v1 <= a2
    local v4 = true

    if v2 ~= "" then
        v4 = Ranked.meetsTier(a3, v2)
    end

    if v3 and v4 then
        return true, nil
    end

    if not v3 and not v4 then
        return false, (("Needs %*+ wins & %*+ rank"):format(v1, (u5.rankName(v2))))
    end

    if not v3 then
        return false, (("Needs %*+ wins"):format(v1))
    end

    return false, (("Needs %*+ rank"):format((u5.rankName(v2))))
end

function u5.levelOf(a1) -- Line: 248; upvalues: u5 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    local v2 = u5.LEVELS[#u5.LEVELS]

    if v2.winsRequired <= v1 then
        local v3 = math.floor((v1 - v2.winsRequired) / u5.EXTRA_WINS_PER_LEVEL)
        local v4 = v2.level + v3
        local v5 = v2.winsRequired + v3 * u5.EXTRA_WINS_PER_LEVEL

        return {
            level = v4,
            winsRequired = v5,
            passXpBonus = v2.passXpBonus,
            coinBonus = v2.coinBonus,
            label = v2.label,
        },
            {
                level = v4 + 1,
                winsRequired = v5 + u5.EXTRA_WINS_PER_LEVEL,
                passXpBonus = v2.passXpBonus,
                coinBonus = v2.coinBonus,
                label = ("Lv %* · %*"):format(v4 + 1, v2.label),
            }
    end

    v2 = u5.LEVELS[1]

    for i, j in u5.LEVELS do
        if not (j.winsRequired <= v1) then
            return v2, j
        else
            v2 = j
        end
    end

    return v2, nil
end

function u5.chestTierReached(a1) -- Line: 284; upvalues: u5 (val); types: a1: number
    local tier = 0

    for i, j in u5.CHEST_TIERS do
        if j.xpGoal <= a1 then
            tier = j.tier
        end
    end

    return tier
end

function u5.validateName(a1) -- Line: 295; upvalues: u5 (val)
    if type(a1) ~= "string" then
        return false, "Enter a clan name."
    end

    local v1 = string.gsub(string.match(a1, "^%s*(.-)%s*$") or "", "%s+", " ")

    if not (#v1 < u5.MIN_NAME) and not (u5.MAX_NAME < #v1) then
        if not string.match(v1, "^[A-Za-z0-9 ]+$") then
            return false, "Name may only contain letters, numbers, and spaces."
        end

        return true, v1
    end

    return false, (("Name must be %*-%* characters."):format(u5.MIN_NAME, u5.MAX_NAME))
end

function u5.validateTag(a1) -- Line: 311; upvalues: u5 (val)
    if type(a1) ~= "string" then
        return false, "Enter a clan tag."
    end

    local v1 = string.upper(string.match(a1, "^%s*(.-)%s*$") or "")

    if not (#v1 < u5.MIN_TAG) and not (u5.MAX_TAG < #v1) then
        if not string.match(v1, "^[A-Z0-9]+$") then
            return false, "Tag may only contain letters and numbers."
        end

        return true, v1
    end

    return false, (("Tag must be %*-%* letters or numbers."):format(u5.MIN_TAG, u5.MAX_TAG))
end

local function num(a1) -- Line: 356
    if type(a1) == "number" and a1 == a1 then
        return a1
    end

    return 0
end

function u5.rollWeek(a1, a2) -- Line: 361; types: a1: table, a2: number
    if a1.weekId ~= a2 then
        a1.weekId = a2
        a1.weekXp = 0

        for i, j in a1.members do
            j.weekXp = 0
        end
    end
end

function u5.normalizeRecord(a1, a2) -- Line: 372; upvalues: u5 (val); types: a2: number
    if type(a1) == "table" and type(a1.id) == "string" then
        local name_4, role_2, totalXp, v1, weekXp_2, wins_2
        local name_2 = if type(a1.name) ~= "string" then a1.id else a1.name
        a1.name = name_2
        a1.tag = if type(a1.tag) ~= "string" then "" else a1.tag
        local wins = a1.wins
        a1.wins = math.max(0, if type(wins) ~= "number" then 0 else if wins ~= wins then 0 else wins)
        local xp = a1.xp
        a1.xp = math.max(0, if type(xp) ~= "number" then 0 else if xp ~= xp then 0 else xp)
        local weekId = a1.weekId
        a1.weekId = if type(weekId) ~= "number" then 0 else if weekId ~= weekId then 0 else weekId
        local weekXp = a1.weekXp
        a1.weekXp = math.max(0, if type(weekXp) ~= "number" then 0 else if weekXp ~= weekXp then 0 else weekXp)
        a1.open = a1.open ~= false
        a1.minWins = u5.sanitizeMinWins(a1.minWins)
        a1.minRank = u5.sanitizeMinRank(a1.minRank)

        if type(a1.members) ~= "table" then
            a1.members = {}
        end

        local members_2 = a1.members
        local v2 = nil
        local v3 = nil
        local v4, v5 = a1, a2

        for i, j in members_2, v2, v3 do
            wins_2 = j.wins
            v1 = if type(wins_2) ~= "number" then 0 else if wins_2 ~= wins_2 then 0 else wins_2
            j.wins = v1
            weekXp_2 = j.weekXp
            v1 = if type(weekXp_2) ~= "number" then
                0
            else
                if weekXp_2 ~= weekXp_2 then 0 else weekXp_2
            j.weekXp = v1
            totalXp = j.totalXp
            v1 = if type(totalXp) ~= "number" then 0 else if totalXp ~= totalXp then 0 else totalXp
            j.totalXp = v1
            role_2 = if type(j.role) ~= "string" then "member" else j.role
            j.role = role_2
            name_4 = if type(j.name) ~= "string" then "?" else j.name
            j.name = name_4
        end

        u5.rollWeek(v4, v5)

        return v4
    end

    return nil
end

function u5.newDelta() -- Line: 400
    return {members = {}}
end

function u5.addToDelta(a1, a2, a3, a4) -- Line: 405; types: a1: table, a2: string, a3: number, a4: boolean
    local v1 = a1.members[a2]

    if not v1 then
        a1.members[a2] = {xp = 0, wins = 0}
    end

    v1.xp = v1.xp + math.max(0, a3)

    if a4 then
        v1.wins = v1.wins + 1
    end
end

function u5.mergeDelta(a1, a2) -- Line: 418; types: a1: table, a2: table
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a2.members, v2, v3 do
        v1 = v4.members[i]

        if not v1 then
            v4.members[i] = {xp = 0, wins = 0}
        end

        v1.xp = v1.xp + j.xp
        v1.wins = v1.wins + j.wins
    end
end

function u5.applyDelta(a1, a2, a3) -- Line: 432; upvalues: u5 (val); types: a1: table, a2: table, a3: number
    local v1
    u5.rollWeek(a1, a3)

    local level = u5.levelOf(a1.wins or 0).level
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a2.members, v2, v3 do
        v1 = v4.members[i]

        if v1 then
            if 0 < j.xp then
                v4.xp = v4.xp + j.xp
                v4.weekXp = v4.weekXp + j.xp
                v1.weekXp = (v1.weekXp or 0) + j.xp
                v1.totalXp = (v1.totalXp or 0) + j.xp
            end

            if 0 < j.wins then
                v4.wins = (v4.wins or 0) + j.wins
                v1.wins = (v1.wins or 0) + j.wins
            end
        end
    end

    return level, u5.levelOf(v4.wins or 0).level
end

function u5.chatTag(a1) -- Line: 454; types: a1: string?
    if type(a1) == "string" and a1 ~= "" then
        return (("&b[%*]"):format(a1))
    end

    return nil
end

return table.freeze(u5)