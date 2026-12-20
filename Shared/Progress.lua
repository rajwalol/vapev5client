-- Script path: game:GetService("ReplicatedStorage").Shared.Progress
-- Decompile time: 114.04 ms

local v1, v2
local Catalog = require(script.Parent.Catalog)
local Config = require(script.Parent.Config)
local KeyCrates = require(script.Parent.KeyCrates)
local QuestFlow = require(script.Parent.QuestFlow)
local u310 = {}
local u23 = os.time({
    year = 2026,
    month = 11,
    day = 30,
    hour = 0,
    min = 0,
    sec = 0,
})
u310.SEASON_WEEKS = 6

function u310.passSeason(a1) -- Line: 191; upvalues: u23 (val); types: a1: number?
    local v1 = a1 or os.time()

    if v1 < u23 then
        return 1
    end

    return (v1 - u23) // 3628800 + 1
end

function u310.passSeasonEnds(a1) -- Line: 199; upvalues: u23 (val); types: a1: number
    return u23 + math.max(1, a1) * 3628800
end

function u310.passSeasonWeek(a1) -- Line: 203; upvalues: u23 (val), u310 (val); types: a1: number?
    local v1 = a1 or os.time()

    if v1 < u23 then
        return 1
    end

    return (math.clamp((v1 - u23) % 3628800 // 604800 + 1, 1, u310.SEASON_WEEKS))
end

function u310.passSeasonName(a1) -- Line: 212; types: a1: number
    return (("Season %*: Starfall"):format((math.max(1, a1))))
end

local v3 = {
    {coins = 200},
    {crate = "brawl"},
    {coins = 250},
    {xpBoost = 900},
    {crate = "brawl", rentalTickets = 1},
    {coins = 300},
    {coinBoost = 900},
    {coins = 350},
    {crate = "brawl"},
    {item = "emote_dance", coins = 200},
    {coins = 350},
    {crate = "brawl"},
    {coins = 400},
    {xpBoost = 1800},
    {item = "title_grinder", rentalTickets = 1},
    {coins = 450},
    {crate = "brawl", crateCount = 2},
    {coins = 450},
    {coinBoost = 1800},
    {item = "bedbreak_eclipse"},
    {coins = 500},
    {crate = "brawl"},
    {coins = 550},
    {xpBoost = 1800, streakFreezes = 1},
    {item = "weapon_copper", crate = "brawl"},
    {coins = 600},
    {crate = "brawl"},
    {coins = 650},
    {coinBoost = 3600},
    {item = "title_veteran", crate = "brawl", crateCount = 2, coins = 1000},
    {coins = 700},
    {crate = "brawl"},
    {coins = 750},
    {xpBoost = 2700},
    {item = "kill_plasma", rentalTickets = 1},
    {coins = 800},
    {crate = "brawl", crateCount = 2},
    {coins = 850},
    {coinBoost = 3600},
    {item = "gadget_fireworks", crate = "brawl", crateCount = 2},
    {coins = 900},
    {crate = "brawl", crateCount = 2},
    {coins = 950},
    {xpBoost = 3600, streakFreezes = 1},
    {item = "emote_crown", coins = 500},
    {coins = 1000},
    {crate = "brawl", crateCount = 2},
    {coins = 1100},
    {coinBoost = 3600},
    {item = "title_season_hero", crate = "mythic", crateCount = 1, coins = 2500},
}
local v4 = {
    {item = "trail_starlight", xpBoost = 3600, rentalTickets = 1},
    {coins = 450},
    {item = "weapon_emerald"},
    {crate = "brawl"},
    {coinBoost = 3600, coins = 400},
    {coins = 550},
    {crate = "brawl"},
    {item = "weapon_cherry"},
    {coins = 650},
    {item = "bedbreak_feathers", crate = "mythic"},
    {coins = 700},
    {item = "title_elite"},
    {crate = "brawl", crateCount = 2},
    {coins = 750},
    {item = "weapon_void", xpBoost = 3600},
    {coins = 850},
    {crate = "brawl"},
    {item = "weapon_lucky"},
    {coins = 950},
    {item = "weapon_gold", rentalTickets = 1},
    {coinBoost = 7200},
    {crate = "brawl", coins = 1000},
    {coins = 1050},
    {xpBoost = 7200, streakFreezes = 1},
    {item = "win_star", crate = "mythic"},
    {coins = 1150},
    {crate = "brawl", crateCount = 2},
    {item = "title_legend", coinBoost = 7200},
    {item = "cape_legend", coins = 1250},
    {item = "kit_phantom", crate = "brawl", coins = 1500},
    {coins = 1300},
    {crate = "brawl"},
    {coins = 1400},
    {xpBoost = 7200},
    {item = "bed_celestial", rentalTickets = 2},
    {coins = 1500},
    {crate = "brawl", crateCount = 2},
    {coins = 1600},
    {coinBoost = 7200},
    {item = "killmsg_mythic", crate = "mythic"},
    {coins = 1700},
    {crate = "brawl", crateCount = 2},
    {coins = 1800},
    {xpBoost = 7200, streakFreezes = 2},
    {item = "bedbreak_celestial", coins = 1500},
    {coins = 2000},
    {item = "kill_supernova"},
    {item = "win_supernova", coins = 2000},
    {crate = "brawl", crateCount = 2},
    {item = "title_season_mythic", crate = "mythic", crateCount = 1, coins = 5000},
}
local v5 = {}

for i = 1, 50 do
    table.insert(
        v5,
        {
            tier = i,
            free = table.freeze(
                v3[i] or {coins = 100}
            ),
            premium = table.freeze(
                v4[i] or {coins = 300}
            ),
        }
    )
end

u310.PASS = table.freeze(v5)
u310.PREMIUM_INSTANT = 1
local u184 = {}
local u185 = {[0] = 0}
local xpPerTier = Config.pass.xpPerTier
local v6 = Config.pass.xpGrowth or 1.045
local v7 = 0

for j = 1, 50 do
    v1 = math.max(xpPerTier, (math.floor(xpPerTier * v6 ^ (j - 1) / 50 + 0.5)) * 50)
    u184[j] = v1
    v7 = v7 + v1
    u185[j] = v7
end

function u310.passTierCost(a1) -- Line: 353; upvalues: u184 (val), Config (val); types: a1: number
    local v1 = math.floor(a1)

    if v1 <= 1 then
        return u184[1]
    end

    if v1 <= 50 then
        return u184[v1]
    end

    return Config.pass.overflowXp or 3000
end

function u310.passTierTotal(a1) -- Line: 364; upvalues: u185 (val), Config (val); types: a1: number
    local v1 = math.floor(a1)

    if v1 <= 0 then
        return 0
    end

    if v1 <= 50 then
        return u185[v1]
    end

    return u185[50] + (v1 - 50) * (Config.pass.overflowXp or 3000)
end

function u310.passOverflowEarned(a1) -- Line: 375; upvalues: u185 (val), Config (val); types: a1: number
    local v1 = u185[50]
    local v2 = Config.pass.overflowXp or 3000

    if a1 <= v1 then
        return 0, 0, v2
    end

    local v3 = a1 - v1

    return v3 // v2, v3 % v2, v2
end

function u310.passOverflowReward(a1) -- Line: 385; types: a1: number
    if a1 % 5 == 0 then
        return {coins = 1000, crate = "brawl", crateCount = 2}
    end

    if a1 % 2 == 0 then
        return {coins = 600, crate = "brawl", crateCount = 1}
    end

    return {coins = 500, crate = "brawl", crateCount = 1}
end

function u310.passTier(a1) -- Line: 395; upvalues: u185 (val), u184 (val); types: a1: number
    local v1 = math.max(0, a1)

    if u185[50] <= v1 then
        local v2 = u184[50]
        return 50, v2, v2
    end

    local v3 = 0

    for i = 1, 50 do
        if not (u185[i] <= v1) then
            break
        end

        v3 = i
    end

    return v3, v1 - u185[v3], u184[v3 + 1]
end

function u310.passSkipXp(a1, a2) -- Line: 417; upvalues: u310 (val), Config (val); types: a1: number, a2: number
    local v1 = math.max(0, (math.floor(a2)))

    if v1 == 0 then
        return 0
    end

    local v2 = u310.passTier((math.max(0, a1)))

    if v2 >= 50 then
        return v1 * (Config.pass.overflowXp or 3000)
    end

    return (u310.passTierTotal(v2 + v1)) - u310.passTierTotal(v2)
end

function u310.passReached(a1, a2) -- Line: 431; upvalues: u310 (val); types: a1: number, a2: string
    local v1 = u310.passTier(a1)

    if a2 == "premium" then
        return (math.max(v1, u310.PREMIUM_INSTANT))
    end

    return v1
end

function u310.recordSkip(a1, a2, a3) -- Line: 438; upvalues: u310 (val); types: a1: table, a2: number, a3: number
    for i = u310.passTier(a2) + 1, (u310.passTier(a3)) do
        a1[(("skip_%*"):format(i))] = true
    end
end

function u310.passReward(a1, a2, a3, a4)
    -- Line: 444
    -- upvalues: u310 (val), KeyCrates (val)
    -- types: a1: number, a2: string, a3: table, a4: boolean
    local v1 = u310.PASS[a1]
    local premium = if a2 ~= "premium" then v1.free else v1.premium
    v1 = true

    if a2 ~= "premium" then
        v1 = a3[("skip_%*"):format(a1)] == true
    end

    if v1 and a4 and premium.crate then
        local v2 = table.clone(premium)
        v2.crate = nil
        v2.crateCount = nil
        v2.coins = (premium.coins or 0)
            + (premium.crateCount or 1) * KeyCrates.RESTRICTED_COINS[premium.crate]

        return v2, true
    end

    return premium, v1
end

function u310.passState(a1, a2, a3, a4, a5)
    -- Line: 466
    -- upvalues: u310 (val)
    -- types: a1: number, a2: table, a3: boolean, a4: number, a5: string
    if a2[("%*_%*"):format(a5, a4)] then
        return "claimed"
    end

    if a5 == "premium" and not a3 then
        return "premiumLocked"
    end

    if u310.passReached(a1, a5) < a4 then
        return "locked"
    end

    return "claim"
end

function u310.passReady(a1, a2, a3) -- Line: 484; upvalues: u310 (val); types: a1: number, a2: table, a3: boolean
    local v1 = {}

    for i = 1, (math.min(u310.passReached(a1, if not a3 then "free" else "premium"), 50)) do
        for j, k in {"free", "premium"} do
            if u310.passState(v2, v3, v4, i, k) == "claim" then
                table.insert(
                    v1,
                    {tier = i, track = k}
                )
            end
        end
    end

    return v1
end

function u310.passValue(a1) -- Line: 512; upvalues: u310 (val), Catalog (val); types: a1: string
    local premium, v1
    local v2 = {
        items = 0,
        exclusives = 0,
        crates = 0,
        boosts = 0,
        boostHours = 0,
        coins = 0,
    }
    local v3 = nil
    local v4 = nil

    for i, j in u310.PASS, v3, v4 do
        premium = if a1 ~= "premium" then j.free else j.premium

        if premium.item then
            v2.items = v2.items + 1
            v1 = Catalog.get(premium.item)

            if v1 and v1.source == "pass" then
                v2.exclusives = v2.exclusives + 1
            end
        end

        if premium.crate then
            v2.crates = v2.crates + math.max(1, premium.crateCount or 1)
        end

        for k, n in {premium.xpBoost or 0, premium.coinBoost or 0} do
            if n > 0 then
                v2.boosts = v2.boosts + 1
                v2.boostHours = v2.boostHours + n / 3600
            end
        end

        v2.coins = v2.coins + (premium.coins or 0)
    end

    return v2
end

u310.DUPE_COINS = table.freeze({
    common = 150,
    uncommon = 250,
    rare = 400,
    epic = 800,
    legendary = 1500,
    mythic = 2500,
})

function u310.dupeCoins(a1) -- Line: 548; upvalues: Catalog (val), u310 (val); types: a1: string
    local v1 = Catalog.get(a1)

    if v1 then
        return u310.DUPE_COINS[v1.rarity] or 150
    end

    return 150
end

local level = Config.level
local u265 = math.max(1, (math.floor(level.flatFrom)))

local function curveCost(a1) -- Line: 567; upvalues: level (val); types: a1: number
    return (math.max(50, (math.floor((level.base + level.linear * a1 + level.square * a1 * a1) / 50 + 0.5)) * 50))
end

local u267 = {}
local u268 = {[0] = 0}

for k = 0, u265 do
    v2 = (math.floor((level.base + level.linear * k + level.square * k * k) / 50 + 0.5))
        * 50
    u267[k] = (math.max(50, v2))
    u268[k + 1] = u268[k] + u267[k]
end

function u310.levelCost(a1) -- Line: 580; upvalues: u267 (val), u265 (val); types: a1: number
    return u267[math.min(math.max(0, (math.floor(a1))), u265)]
end

function u310.levelTotal(a1) -- Line: 585; upvalues: u265 (val), u268 (val), u267 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1)))

    if v1 <= u265 then
        return u268[v1]
    end

    return u268[u265] + (v1 - u265) * u267[u265]
end

function u310.level(a1) -- Line: 594; upvalues: u268 (val), u265 (val), u267 (val), u310 (val); types: a1: number
    local v1 = if a1 ~= a1 then 0 else math.max(0, a1)
    local v2 = 0

    if not (u268[u265] <= v1) then
        while u268[v2 + 1] <= v1 do
            v2 = v2 + 1
        end
    else
        v2 = u265 + math.floor((v1 - u268[u265]) / u267[u265])
    end

    return v2, v1 - u310.levelTotal(v2), u310.levelCost(v2)
end

function u310.legacyLevelCost(a1) -- Line: 608; types: a1: number
    return math.max(0, (math.floor(a1))) * 25 + 100
end

function u310.legacyLevel(a1) -- Line: 612; upvalues: u310 (val); types: a1: number
    local v1, v2
    local v3 = math.max(0, (math.floor(((math.sqrt((if a1 ~= a1 then 0 else math.max(0, a1)) * 50 + 7656.25)) + -87.5) / 25)))

    local function total(a1) -- Line: 616; types: a1: number
        return a1 * 100 + a1 * 12.5 * (a1 - 1)
    end

    while v3 > 0 do
        if not (v1 < v3 * 100 + v3 * 12.5 * (v3 - 1)) then
            break
        end

        v3 = v3 - 1
    end

    while true do
        v2 = v3 + 1

        if not (v2 * 100 + v2 * 12.5 * (v2 - 1) <= v1) then
            break
        end

        v3 = v3 + 1
    end

    return v3, v1 - (v3 * 100 + v3 * 12.5 * (v3 - 1)), u310.legacyLevelCost(v3)
end

function u310.migrateLevelXp(a1) -- Line: 630; upvalues: u310 (val); types: a1: number
    local v1, v2, v3 = u310.legacyLevel(a1)
    return (u310.levelTotal(v1)) + math.floor(v2 / v3 * (u310.levelCost(v1)))
end

function u310.migrateLevel(a1) -- Line: 639; upvalues: level (val), u310 (val); types: a1: table
    if level.version <= (a1.LevelVersion or 0) then
        return false, 0, 0
    end

    local v1 = u310.legacyLevel(a1.Exp or 0)
    a1.LevelXp = u310.migrateLevelXp(a1.Exp or 0)
    a1.LevelVersion = level.version

    return true, v1, (u310.level(a1.LevelXp))
end

u310.QUESTS = table.freeze({
    {
        id = "play3",
        name = "Play 3 games",
        stat = "game",
        goal = 3,
        coins = 60,
        xp = 150,
    },
    {
        id = "win1",
        name = "Win a game",
        stat = "win",
        goal = 1,
        coins = 80,
        xp = 200,
    },
    {
        id = "kill10",
        name = "Get 10 kills",
        stat = "kill",
        goal = 10,
        coins = 60,
        xp = 150,
    },
    {
        id = "final3",
        name = "Get 3 final kills",
        stat = "finalKill",
        goal = 3,
        coins = 70,
        xp = 175,
    },
    {
        id = "bed1",
        name = "Break a bed",
        stat = "bed",
        goal = 1,
        coins = 60,
        xp = 150,
    },
    {
        id = "bed3",
        name = "Break 3 beds",
        stat = "bed",
        goal = 3,
        coins = 100,
        xp = 250,
    },
    {
        id = "win3",
        name = "Win 3 games",
        stat = "win",
        goal = 3,
        coins = 150,
        xp = 350,
    },
})
u310.SQUAD_QUESTS = table.freeze({
    {
        id = "squad_play2",
        name = "Play 2 games with a friend",
        stat = "friendGame",
        goal = 2,
        coins = 150,
        xp = 300,
    },
    {
        id = "squad_win1",
        name = "Win a game with a friend",
        stat = "friendWin",
        goal = 1,
        coins = 200,
        xp = 400,
    },
    {
        id = "squad_kill5",
        name = "Get 5 kills with a friend",
        stat = "friendKill",
        goal = 5,
        coins = 150,
        xp = 300,
    },
})
u310.QUEST_BONUS = table.freeze({coins = 200, xp = 300})

function u310.questsDone(a1, a2, a3) -- Line: 678; upvalues: u310 (val); types: a1: number, a2: table, a3: table?
    for i, j in a3 or u310.dailyQuests(a1) do
        if not a2[j.id] then
            return false
        end
    end

    return true
end

u310.WEEKLY_QUESTS = table.freeze({
    {
        id = "wk_games12",
        name = "Play 12 games",
        stat = "game",
        goal = 12,
        coins = 450,
        xp = 600,
        crate = "iron",
    },
    {
        id = "wk_wins5",
        name = "Win 5 games",
        stat = "win",
        goal = 5,
        coins = 600,
        xp = 750,
        crate = "gold",
    },
    {
        id = "wk_beds10",
        name = "Break 10 beds",
        stat = "bed",
        goal = 10,
        coins = 550,
        xp = 700,
        crate = "iron",
    },
    {
        id = "wk_kills35",
        name = "Get 35 kills",
        stat = "kill",
        goal = 35,
        coins = 500,
        xp = 650,
        crate = "iron",
    },
    {
        id = "wk_finals12",
        name = "Get 12 final kills",
        stat = "finalKill",
        goal = 12,
        coins = 650,
        xp = 800,
        crate = "gold",
    },
    {
        id = "wk_wins10",
        name = "Win 10 games",
        stat = "win",
        goal = 10,
        coins = 900,
        xp = 1000,
        crate = "diamond",
    },
})

function u310.weeklyQuests(a1) -- Line: 705; upvalues: u310 (val); types: a1: number
    local v1 = Random.new(a1 * 3137 + 91)
    local v2 = table.clone(u310.WEEKLY_QUESTS)
    local v3 = {}

    for i = 1, 4 do
        table.insert(v3, (table.remove(v2, (v1:NextInteger(1, #v2)))))
    end

    return v3
end

u310.WEEKLY_PASS_QUESTS = table.freeze({
    {
        id = "pw_1_games",
        week = 1,
        name = "Play 10 matches",
        stat = "game",
        goal = 10,
        coins = 250,
        xp = 750,
    },
    {
        id = "pw_1_beds",
        week = 1,
        name = "Break 6 beds",
        stat = "bed",
        goal = 6,
        coins = 250,
        xp = 750,
    },
    {
        id = "pw_1_kills",
        week = 1,
        name = "Get 25 kills",
        stat = "kill",
        goal = 25,
        coins = 250,
        xp = 750,
    },
    {
        id = "pw_1_wins",
        week = 1,
        name = "Win 4 matches",
        stat = "win",
        goal = 4,
        coins = 350,
        xp = 1000,
    },
    {
        id = "pw_2_finals",
        week = 2,
        name = "Get 10 final kills",
        stat = "finalKill",
        goal = 10,
        coins = 300,
        xp = 800,
    },
    {
        id = "pw_2_beds",
        week = 2,
        name = "Break 8 beds",
        stat = "bed",
        goal = 8,
        coins = 300,
        xp = 800,
    },
    {
        id = "pw_2_games",
        week = 2,
        name = "Play 15 matches",
        stat = "game",
        goal = 15,
        coins = 300,
        xp = 850,
    },
    {
        id = "pw_2_wins",
        week = 2,
        name = "Win 6 matches",
        stat = "win",
        goal = 6,
        coins = 400,
        xp = 1100,
    },
    {
        id = "pw_3_kills",
        week = 3,
        name = "Get 40 kills",
        stat = "kill",
        goal = 40,
        coins = 300,
        xp = 850,
    },
    {
        id = "pw_3_finals",
        week = 3,
        name = "Get 12 final kills",
        stat = "finalKill",
        goal = 12,
        coins = 350,
        xp = 900,
    },
    {
        id = "pw_3_beds",
        week = 3,
        name = "Break 12 beds",
        stat = "bed",
        goal = 12,
        coins = 350,
        xp = 950,
    },
    {
        id = "pw_3_wins",
        week = 3,
        name = "Win 7 matches",
        stat = "win",
        goal = 7,
        coins = 450,
        xp = 1200,
    },
    {
        id = "pw_4_games",
        week = 4,
        name = "Play 20 matches",
        stat = "game",
        goal = 20,
        coins = 350,
        xp = 950,
    },
    {
        id = "pw_4_kills",
        week = 4,
        name = "Get 50 kills",
        stat = "kill",
        goal = 50,
        coins = 350,
        xp = 950,
    },
    {
        id = "pw_4_beds",
        week = 4,
        name = "Break 15 beds",
        stat = "bed",
        goal = 15,
        coins = 400,
        xp = 1000,
    },
    {
        id = "pw_4_wins",
        week = 4,
        name = "Win 8 matches",
        stat = "win",
        goal = 8,
        coins = 500,
        xp = 1250,
    },
    {
        id = "pw_5_finals",
        week = 5,
        name = "Get 18 final kills",
        stat = "finalKill",
        goal = 18,
        coins = 400,
        xp = 1000,
    },
    {
        id = "pw_5_beds",
        week = 5,
        name = "Break 18 beds",
        stat = "bed",
        goal = 18,
        coins = 400,
        xp = 1050,
    },
    {
        id = "pw_5_kills",
        week = 5,
        name = "Get 60 kills",
        stat = "kill",
        goal = 60,
        coins = 400,
        xp = 1050,
    },
    {
        id = "pw_5_wins",
        week = 5,
        name = "Win 10 matches",
        stat = "win",
        goal = 10,
        coins = 550,
        xp = 1350,
    },
    {
        id = "pw_6_games",
        week = 6,
        name = "Play 25 matches",
        stat = "game",
        goal = 25,
        coins = 450,
        xp = 1200,
    },
    {
        id = "pw_6_finals",
        week = 6,
        name = "Get 25 final kills",
        stat = "finalKill",
        goal = 25,
        coins = 450,
        xp = 1200,
    },
    {
        id = "pw_6_beds",
        week = 6,
        name = "Break 20 beds",
        stat = "bed",
        goal = 20,
        coins = 500,
        xp = 1250,
    },
    {
        id = "pw_6_wins",
        week = 6,
        name = "Win 12 matches",
        stat = "win",
        goal = 12,
        coins = 600,
        xp = 1500,
    },
})

function u310.passWeeklyQuests(a1) -- Line: 765; upvalues: u310 (val); types: a1: number
    local v1 = {}

    for i, j in u310.WEEKLY_PASS_QUESTS do
        if (j.week or 1) <= a1 then
            table.insert(v1, j)
        end
    end

    return v1
end

local u377 = {}
local u378 = {}
local u379 = {}
local u380 = {}

for n, m in u310.QUESTS do
    u377[m.id] = m
end

for i5, i6 in u310.SQUAD_QUESTS do
    u377[i6.id] = i6
    u378[i6.id] = true
end

for i7, i8 in QuestFlow.QUESTS do
    u377[i8.id] = i8
end

for i9, i10 in u310.WEEKLY_QUESTS do
    u377[i10.id] = i10
    u379[i10.id] = true
end

for i11, i12 in u310.WEEKLY_PASS_QUESTS do
    u377[i12.id] = i12
    u380[i12.id] = true
end

function u310.isWeekly(a1) -- Line: 799; upvalues: u379 (val); types: a1: string
    return u379[a1] == true
end

function u310.isPassWeekly(a1) -- Line: 803; upvalues: u380 (val); types: a1: string
    return u380[a1] == true
end

function u310.quest(a1) -- Line: 807; upvalues: u377 (val); types: a1: string
    return u377[a1]
end

function u310.today() -- Line: 812
    return os.time() // 86400
end

function u310.dailyQuests(a1) -- Line: 817; upvalues: QuestFlow (val); types: a1: number
    return (table.clone(QuestFlow.ladder(a1)))
end

function u310.legacyDailyQuests(a1) -- Line: 822; upvalues: u310 (val); types: a1: number
    local v1 = Random.new(a1)
    local v2 = table.clone(u310.QUESTS)
    local v3 = {}

    for i = 1, 3 do
        table.insert(v3, (table.remove(v2, (v1:NextInteger(1, #v2)))))
    end

    return v3
end

function u310.squadQuest(a1) -- Line: 833; upvalues: u310 (val); types: a1: number
    local SQUAD_QUESTS = u310.SQUAD_QUESTS
    return SQUAD_QUESTS[a1 % #SQUAD_QUESTS + 1]
end

function u310.allQuests(a1, a2) -- Line: 839; upvalues: u310 (val); types: a1: number, a2: boolean?
    local v1
    local v2 = u310.squadQuest(a1)

    table.insert(if not a2 then u310.dailyQuests(a1) else u310.legacyDailyQuests(a1), v2)

    return v1
end

function u310.isSquad(a1) -- Line: 846; upvalues: u378 (val); types: a1: string
    return u378[a1] == true
end

function u310.week() -- Line: 851
    return (os.time() - 345600) // 604800
end

function u310.weekEnds(a1) -- Line: 857; types: a1: number
    return (a1 + 1) * 604800 + 345600
end

u310.DAILY = table.freeze({
    {coins = 200, xpBoost = 900},
    {item = "cape_storm", crate = "brawl", coins = 150},
    {item = "bedbreak_lightning", coins = 300, xp = 300},
    {item = "shot_ember", crate = "brawl", coins = 200, coinBoost = 900},
    {item = "spray_crown", coins = 400, xp = 500},
    {crate = "brawl", coins = 300, xpBoost = 1800},
    {
        crate = "brawl",
        crateCount = 2,
        coins = 1500,
        xp = 1000,
        coinBoost = 3600,
    },
})

function u310.dailyStreakWithFreeze(a1, a2, a3, a4)
    -- Line: 890
    -- types: a1: number, a2: number, a3: number, a4: number
    if a1 == a3 then
        return a2, false
    end

    if a1 == a3 - 1 then
        return a2 + 1, false
    end

    if a1 == a3 - 2 and a2 > 0 and a4 > 0 then
        return a2 + 1, true
    end

    return 1, false
end

function u310.dailyStreak(a1, a2, a3) -- Line: 906; types: a1: number, a2: number, a3: number
    if a1 == a3 - 1 then
        return a2 + 1
    end

    if a1 == a3 then
        return a2
    end

    return 1
end

function u310.dailyIndex(a1) -- Line: 911; upvalues: u310 (val); types: a1: number
    return (math.max(1, a1) - 1) % #u310.DAILY + 1
end

function u310.monthKey(a1) -- Line: 916; types: a1: number?
    local v1 = os.date("!*t", a1 or os.time())
    return v1.year * 12 + v1.month
end

local v8 = {}

for i13 = 1, 30 do
    if i13 == 30 then
        v8[i13] = {
            coins = 3000,
            crate = "brawl",
            crateCount = 3,
            xp = 2000,
            rentalTickets = 2,
            streakFreezes = 1,
        }
    elseif i13 == 28 then
        v8[i13] = {
            coins = 1500,
            crate = "brawl",
            crateCount = 2,
            xp = 1000,
            coinBoost = 3600,
        }
    elseif i13 == 21 then
        v8[i13] = {
            coins = 1200,
            crate = "brawl",
            crateCount = 2,
            xp = 800,
            rentalTickets = 1,
        }
    elseif i13 == 14 then
        v8[i13] = {
            coins = 900,
            crate = "brawl",
            crateCount = 2,
            xp = 600,
            streakFreezes = 1,
        }
    elseif i13 == 7 then
        v8[i13] = {
            coins = 750,
            crate = "brawl",
            crateCount = 1,
            xp = 500,
            rentalTickets = 1,
        }
    else
        v2 = if i13 % 5 == 0 then
            {xp = 400, xpBoost = 1800, coins = i13 * 15 + 350}
        else
            if i13 % 3 == 0 then
                {crate = "brawl", coins = i13 * 10 + 250}
            else
                if i13 % 2 ~= 0 then
                    {xp = 200, coins = i13 * 10 + 200}
                else
                    {crate = "brawl", coins = i13 * 10 + 200}
        v8[i13] = v2
    end

    v8[i13] = (table.freeze(v8[i13]))
end

u310.MONTHLY_DAILY = table.freeze(v8)

function u310.monthlyReward(a1) -- Line: 947; upvalues: u310 (val); types: a1: number
    return u310.MONTHLY_DAILY[math.clamp(math.floor(a1), 1, #u310.MONTHLY_DAILY)]
end

u310.COLLECTION_MILESTONES = table.freeze({
    table.freeze({
        id = "25",
        percent = 25,
        name = "Quarter Vault",
        coins = 1500,
        crate = "brawl",
        crateCount = 2,
    }),
    table.freeze({
        id = "50",
        percent = 50,
        name = "Halfway Hoard",
        coins = 3500,
        crate = "brawl",
        crateCount = 2,
        item = "title_collector",
    }),
    table.freeze({
        id = "75",
        percent = 75,
        name = "Master Curator",
        coins = 7500,
        crate = "brawl",
        crateCount = 2,
        item = "win_eclipse",
    }),
    (table.freeze({
        id = "100",
        percent = 100,
        name = "Complete Archive",
        coins = 15000,
        crate = "mythic",
        crateCount = 1,
        item = "title_completionist",
    })),
})

function u310.collectionProgress(a1) -- Line: 983; upvalues: Catalog (val); types: a1: table?
    local v1 = 0
    local v2 = 0

    for i, j in Catalog.all() do
        if not j.free then
            v1 = v1 + 1

            if a1 and a1[j.id] then
                v2 = v2 + 1
            end
        end
    end

    return v2, v1, if not (v1 > 0) then 0 else math.floor(v2 / v1 * 100)
end

u310.CRATES = table.freeze({
    {
        id = "wood",
        name = "1 Win Reward",
        wins = 1,
        xp = 50,
        icon = "block_planks",
        tint = "orange",
        coins = {30, 30},
    },
    {
        id = "iron",
        name = "3 Win Reward",
        wins = 3,
        xp = 120,
        icon = "icon_iron",
        tint = "blue",
        key = "brawl",
        capCoins = 150,
        coins = {70, 70},
    },
    {
        id = "gold",
        name = "5 Win Reward",
        wins = 5,
        xp = 200,
        icon = "icon_gold",
        tint = "yellow",
        tickets = 1,
        coins = {140, 140},
    },
    {
        id = "diamond",
        name = "8 Win Reward",
        wins = 8,
        xp = 300,
        icon = "icon_diamond",
        tint = "sky",
        key = "brawl",
        capCoins = 150,
        coins = {250, 250},
    },
})
u310.WIN_KEYS_A_DAY = 4
u310.KEYS = table.freeze({
    {
        id = "brawl",
        name = "Brawl Key",
        wins = 0,
        xp = 0,
        icon = "ui_chest_cosmetic",
        tint = "green",
        coins = {0, 0},
    },
    {
        id = "mythic",
        name = "Mythic Key",
        wins = 0,
        xp = 0,
        icon = "ui_chest_epic",
        tint = "purple",
        coins = {0, 0},
    },
})
local freeze_11 = table.freeze
local v9 = table.clone(u310.CRATES)

for i14, i15 in u310.KEYS do
    table.insert(v9, i15)
end

u310.ALL_CRATES = freeze_11(v9)
u310.CRATE_ITEM_CHANCE = 0

function u310.winCrate(a1) -- Line: 1100; upvalues: u310 (val); types: a1: string
    for i, j in u310.CRATES do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u310.crate(a1) -- Line: 1109; upvalues: u310 (val); types: a1: string
    local v1 = u310.winCrate(a1)

    if v1 then
        return v1
    end

    for i, j in u310.KEYS do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u310.crateWindow() -- Line: 1123; upvalues: Config (val)
    return os.time() // Config.lobby.crateWindow
end

function u310.waiting(a1) -- Line: 1144; upvalues: u310 (val); types: a1: table
    local crateWins, v1
    local v2 = {}
    local v3 = if not a1.dailyClaimed then 1 else 0
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in u310.CRATES, v4, v5 do
        v1 = math.max(0, v6.bonus[j.id] or 0)
        crateWins = v6.crateWins

        if j.wins <= crateWins and not v6.crateClaimed[j.id] then
            v1 = v1 + 1
        end

        if v1 > 0 then
            table.insert(
                v2,
                {id = j.id, n = v1}
            )

            v3 = v3 + v1
        end
    end

    local v7 = {}

    if v6.quests then
        local v8

        for k, n in v6.quests do
            v8 = u310.quest(n.id)

            if v8 and not n.claimed and v8.goal <= n.progress then
                table.insert(v7, n.id)

                v3 = v3 + 1
            end
        end
    end

    v4 = {}
    v5 = {}
    local passReady = u310.passReady
    local passXP = v6.passXP
    local passClaimed = v6.passClaimed

    for m, i5 in passReady(passXP, passClaimed, v6.premium == true) do
        table.insert(if i5.track ~= "premium" then v4 else v5, i5.tier)

        v3 = v3 + 1
    end

    return {
        daily = not v6.dailyClaimed,
        crates = v2,
        quests = v7,
        pass = v4,
        premiumPass = v5,
        count = v3,
    }
end

function u310.waitingIn(a1) -- Line: 1192; upvalues: u310 (val); types: a1: table
    local waiting = u310.waiting
    local v1 = {
        dailyClaimed = a1.daily.claimed,
        crateWins = a1.crates.wins,
        crateClaimed = a1.crates.claimed,
    }
    local bonus = a1.crates.bonus or {}
    v1.bonus = bonus
    v1.quests = a1.quests
    v1.passXP = a1.passXP
    v1.passClaimed = a1.passClaimed
    v1.premium = a1.premium

    return waiting(v1)
end

function u310.tomorrowDaily(a1) -- Line: 1207; upvalues: u310 (val); types: a1: number
    return a1 % #u310.DAILY + 1
end

u310.BOOST_ICON = table.freeze({xpBoost = "icon_potion_jump", coinBoost = "ui_coin"})

local function comma(a1) -- Line: 1229; types: a1: number
    return (string.gsub(string.reverse((string.gsub(string.reverse((tostring((math.floor(a1))))), "(%d%d%d)", "%1,"))), "^(-?),", "%1"))
end

u310.comma = comma

function u310.duration(a1) -- Line: 1237; types: a1: number
    local v1 = math.floor(a1 / 60 + 0.5)

    if v1 < 60 then
        return (("%*m"):format(v1))
    end

    local v2 = v1 // 60
    local v3 = v1 % 60

    if v3 == 0 then
        return (("%*h"):format(v2))
    end

    return (("%*h %*m"):format(v2, v3))
end

function u310.rewardParts(a1) -- Line: 1246; upvalues: Catalog (val), u310 (val), comma (val); types: a1: table?
    local v1
    local v2 = {}

    if not a1 then
        return v2
    end

    local v3 = if not a1.item then nil else Catalog.get(a1.item)

    if v3 then
        table.insert(
            v2,
            {
                kind = "item",
                amount = 1,
                ref = v3.id,
                text = v3.name,
                icon = if v3.icon ~= "block_bed_red" then v3.icon else "icon3d_bed_red",
                rarity = v3.rarity,
            }
        )
    end

    v3 = if not a1.crate then nil else u310.crate(a1.crate)

    if v3 then
        v1 = math.max(1, a1.crateCount or 1)
        local v4 = {kind = "crate", amount = v1, ref = v3.id}
        local name_2 = if not (v1 > 1) then v3.name else ("%*x %*"):format(v1, v3.name)
        v4.text = name_2
        v4.icon = v3.icon

        table.insert(v2, v4)
    end

    if a1.coins and 0 < a1.coins then
        table.insert(
            v2,
            {
                kind = "coins",
                icon = "ui_coin",
                amount = a1.coins,
                text = ("+%* Coins"):format((comma(a1.coins))),
            }
        )
    end

    if a1.xp and 0 < a1.xp then
        table.insert(
            v2,
            {
                kind = "xp",
                icon = "ui_pass",
                amount = a1.xp,
                text = ("+%* Pass XP"):format((comma(a1.xp))),
            }
        )
    end

    if a1.xpBoost and 0 < a1.xpBoost then
        table.insert(
            v2,
            {
                kind = "xpBoost",
                amount = a1.xpBoost,
                text = ("2x XP %*"):format((u310.duration(a1.xpBoost))),
                icon = u310.BOOST_ICON.xpBoost,
            }
        )
    end

    if a1.coinBoost and 0 < a1.coinBoost then
        table.insert(
            v2,
            {
                kind = "coinBoost",
                amount = a1.coinBoost,
                text = ("2x Coins %*"):format((u310.duration(a1.coinBoost))),
                icon = u310.BOOST_ICON.coinBoost,
            }
        )
    end

    if a1.rentalTickets and 0 < a1.rentalTickets then
        v3 = math.floor(a1.rentalTickets)
        table.insert(
            v2,
            {
                kind = "rentalTicket",
                icon = "ui_icon_ticket",
                amount = v3,
                text = if not (v3 > 1) then "Kit Rental Ticket" else ("%*x Kit Rental"):format(v3),
            }
        )
    end

    if a1.streakFreezes and 0 < a1.streakFreezes then
        v1 = math.floor(a1.streakFreezes)
        table.insert(
            v2,
            {
                kind = "streakFreeze",
                icon = "icon_diamond",
                amount = v1,
                text = if not (v1 > 1) then "Streak Freeze" else ("%*x Streak Freeze"):format(v1),
            }
        )
    end

    return v2
end

function u310.rewardHeadline(a1) -- Line: 1323; upvalues: u310 (val), Catalog (val), comma (val); types: a1: table?
    local v1
    local v2 = u310.rewardParts(a1)
    local v3 = v2[1]

    if not v3 then
        return {name = "Nothing", sub = "", extra = 0}
    end

    if v3.kind ~= "item" then
        v1 = if v3.kind ~= "crate" then
            if v3.kind ~= "coins" then
                if v3.kind ~= "xp" then
                    if v3.kind ~= "rentalTicket" then
                        if v3.kind ~= "streakFreeze" then "Boost" else "Streak Protection"
                    else
                        "3-Match Kit Rental"
                else
                    "Pass XP"
            else
                "Coins"
        else
            "Bonus Crate"
    else
        local v4 = Catalog.get(v3.ref)
        local v5 = Catalog.RARITY[v4.rarity]
        local v6 = "Cosmetic"

        for i, j in Catalog.SLOTS do
            if j.id == v4.slot then
                v6 = string.gsub(j.name, "s$", "")
            end
        end

        v1 = ("%* %*"):format(if not v5 then v4.rarity else v5.name, v6)
    end

    local text = if v3.kind ~= "coins" then v3.text else ("+%*"):format((comma(v3.amount)))

    return {part = v3, name = text, sub = v1, extra = #v2 - 1}
end

function u310.rewardLabel(a1, a2) -- Line: 1359; upvalues: u310 (val); types: a1: table?, a2: number?
    local v1 = {}
    local v2 = a2

    for i, j in u310.rewardParts(a1) do
        if v2 and v2 < i then
            break
        end

        table.insert(v1, if not (i > 1) then j.text else string.gsub(j.text, "^%+", ""))
    end

    if #v1 > 0 then
        return (table.concat(v1, " + "))
    end

    return "Nothing"
end

function u310.rewardIcon(a1) -- Line: 1371; upvalues: u310 (val); types: a1: table?
    local v1 = u310.rewardParts(a1)[1]

    if v1 then
        return v1.icon
    end

    return "ui_coin"
end

function u310.dailyReward(a1) -- Line: 1377; upvalues: u310 (val); types: a1: number
    return u310.DAILY[(math.max(1, (math.floor(a1))) - 1) % #u310.DAILY + 1]
end

function u310.dailySummary(a1, a2) -- Line: 1382; upvalues: u310 (val); types: a1: number, a2: number?
    return u310.rewardLabel(u310.dailyReward(a1), a2)
end

u310.BADGES = table.freeze({
    {
        id = "rookie",
        name = "Veteran Player",
        description = "Play matches across Bedbrawl",
        stat = "GamesPlayed",
        goal = 1,
        title = "title_rookie",
        icon = "ui_badges",
        tiers = table.freeze({
            {tier = 1, goal = 1, coins = 150, title = "title_rookie"},
            {tier = 2, goal = 15, coins = 350, crate = "brawl"},
            {tier = 3, goal = 50, coins = 750, crate = "brawl"},
            {tier = 4, goal = 150, coins = 1500, crate = "brawl"},
            {
                tier = 5,
                goal = 500,
                coins = 3500,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "winner",
        name = "Victor",
        description = "Win matches",
        stat = "Wins",
        goal = 1,
        icon = "ui_win",
        tiers = table.freeze({
            {tier = 1, goal = 1, coins = 200},
            {tier = 2, goal = 5, coins = 400, crate = "brawl"},
            {tier = 3, goal = 25, coins = 900, crate = "brawl"},
            {
                tier = 4,
                goal = 100,
                coins = 2000,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 300,
                coins = 5000,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "champion",
        name = "Champion",
        description = "Stack up match victories",
        stat = "Wins",
        goal = 10,
        title = "title_champion",
        icon = "ui_win",
        tiers = table.freeze({
            {tier = 1, goal = 10, coins = 350, title = "title_champion"},
            {tier = 2, goal = 35, coins = 750, crate = "brawl"},
            {tier = 3, goal = 100, coins = 1500, crate = "brawl"},
            {
                tier = 4,
                goal = 250,
                coins = 3000,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 750,
                coins = 7500,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "bedbreaker",
        name = "Bed Breaker",
        description = "Destroy enemy beds",
        stat = "BedsDestroyed",
        goal = 25,
        title = "title_bedbreaker",
        icon = "icon3d_bed_red",
        tiers = table.freeze({
            {tier = 1, goal = 5, coins = 200},
            {
                tier = 2,
                goal = 25,
                coins = 500,
                crate = "brawl",
                title = "title_bedbreaker",
            },
            {tier = 3, goal = 100, coins = 1200, crate = "brawl"},
            {
                tier = 4,
                goal = 350,
                coins = 2500,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 1000,
                coins = 6000,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "fighter",
        name = "Fighter",
        description = "Eliminate opponents in combat",
        stat = "Kills",
        goal = 50,
        icon = "icon_sword_iron",
        tiers = table.freeze({
            {tier = 1, goal = 15, coins = 150},
            {tier = 2, goal = 50, coins = 400, crate = "brawl"},
            {tier = 3, goal = 200, coins = 1000, crate = "brawl"},
            {
                tier = 4,
                goal = 750,
                coins = 2200,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 2500,
                coins = 5500,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "slayer",
        name = "Slayer",
        description = "Score final kills",
        stat = "FinalKills",
        goal = 100,
        title = "title_slayer",
        icon = "icon_sword_diamond",
        tiers = table.freeze({
            {tier = 1, goal = 10, coins = 200},
            {tier = 2, goal = 35, coins = 450, crate = "brawl"},
            {
                tier = 3,
                goal = 100,
                coins = 1200,
                crate = "brawl",
                title = "title_slayer",
            },
            {
                tier = 4,
                goal = 350,
                coins = 2800,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 1000,
                coins = 6500,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "streak",
        name = "On Fire",
        description = "Win matches in a row",
        stat = "BestWinStreak",
        goal = 5,
        icon = "ui_kill",
        tiers = table.freeze({
            {tier = 1, goal = 3, coins = 250},
            {tier = 2, goal = 5, coins = 500, crate = "brawl"},
            {tier = 3, goal = 10, coins = 1200, crate = "brawl"},
            {
                tier = 4,
                goal = 20,
                coins = 2500,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 40,
                coins = 6000,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "squad_up",
        name = "Squad Up",
        description = "Play games with a friend",
        stat = "FriendGames",
        goal = 5,
        icon = "ui_quests",
        tiers = table.freeze({
            {tier = 1, goal = 5, coins = 250},
            {tier = 2, goal = 15, coins = 500, crate = "brawl"},
            {tier = 3, goal = 40, coins = 1000, crate = "brawl"},
            {
                tier = 4,
                goal = 100,
                coins = 2000,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 250,
                coins = 4500,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "dynamic_duo",
        name = "Dynamic Duo",
        description = "Win games with a friend",
        stat = "FriendWins",
        goal = 5,
        title = "title_duo",
        icon = "ui_win",
        tiers = table.freeze({
            {tier = 1, goal = 5, coins = 300, title = "title_duo"},
            {tier = 2, goal = 15, coins = 650, crate = "brawl"},
            {tier = 3, goal = 40, coins = 1400, crate = "brawl"},
            {
                tier = 4,
                goal = 100,
                coins = 2800,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 250,
                coins = 6000,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
    {
        id = "recruiter",
        name = "Recruiter",
        description = "Invite new players to Bedbrawl",
        stat = "Invites",
        goal = 3,
        title = "title_recruiter",
        icon = "ui_badges",
        tiers = table.freeze({
            {tier = 1, goal = 1, coins = 300},
            {
                tier = 2,
                goal = 3,
                coins = 750,
                crate = "brawl",
                title = "title_recruiter",
            },
            {tier = 3, goal = 5, coins = 1500, crate = "brawl"},
            {
                tier = 4,
                goal = 10,
                coins = 3000,
                crate = "brawl",
                crateCount = 2,
            },
            {
                tier = 5,
                goal = 20,
                coins = 6000,
                crate = "mythic",
                crateCount = 1,
            },
        }),
    },
})

function u310.badge(a1) -- Line: 1547; upvalues: u310 (val); types: a1: string
    for i, j in u310.BADGES do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u310.badgeTierReached(a1, a2) -- Line: 1556; types: a1: table, a2: number
    local tier = 0

    for i, j in a1.tiers do
        if j.goal <= a2 then
            tier = j.tier
        end
    end

    return tier
end

return table.freeze(u310)