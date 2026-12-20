-- Script path: game:GetService("ReplicatedStorage").Shared.QuestFlow
-- Decompile time: 44.09 ms

local v1, v2
local u364 = {VERSION = 1}
local v3 = {
    today = table.freeze({
        brawl = table.freeze({crate = "iron", count = 1}),
        mythic = table.freeze({crate = "diamond", count = 1}),
    }),
    brawl = table.freeze({
        brawl = table.freeze({crate = "brawl", count = 1}),
        mythic = table.freeze({crate = "mythic", count = 1}),
    }),
}
u364.LINEUPS = table.freeze(v3)
u364.LEGACY_SIZE = table.freeze({wood = "brawl", iron = "brawl", gold = "brawl", diamond = "mythic"})
local freeze_3 = table.freeze
local v4 = {
    weeklyCrates = false,
    tiers = table.freeze({
        table.freeze({
            name = "EASY",
            coins = 40,
            xp = 75,
            quests = table.freeze({
                table.freeze({id = "play1", name = "Play a game", stat = "game", goal = 1}),
                table.freeze({id = "bed1", name = "Break a bed", stat = "bed", goal = 1}),
                (table.freeze({id = "kill3", name = "Get 3 kills", stat = "kill", goal = 3})),
            }),
        }),
        table.freeze({
            name = "MEDIUM",
            coins = 60,
            xp = 125,
            orGames = 2,
            quests = table.freeze({
                table.freeze({id = "play2", name = "Play 2 games", stat = "game", goal = 2}),
                table.freeze({id = "kill10", name = "Get 10 kills", stat = "kill", goal = 10}),
                table.freeze({id = "bed2", name = "Break 2 beds", stat = "bed", goal = 2}),
                (table.freeze({id = "final4", name = "Get 4 final kills", stat = "finalKill", goal = 4})),
            }),
        }),
        (table.freeze({
            name = "HARD",
            coins = 90,
            xp = 175,
            orGames = 4,
            quests = table.freeze({
                table.freeze({id = "play3", name = "Play 3 games", stat = "game", goal = 3}),
                table.freeze({id = "kill12", name = "Get 12 kills", stat = "kill", goal = 12}),
                table.freeze({id = "bed3", name = "Break 3 beds", stat = "bed", goal = 3}),
                (table.freeze({id = "final5", name = "Get 5 final kills", stat = "finalKill", goal = 5})),
            }),
        })),
    }),
    crates = v3.brawl,
    stars = table.freeze({daily = 1, allDone = 1, weekly = 3}),
    track = table.freeze({
        table.freeze({stars = 3, reward = table.freeze({coins = 150})}),
        table.freeze({stars = 10, reward = table.freeze({crate = "brawl"})}),
        table.freeze({stars = 20, reward = table.freeze({crate = "brawl"})}),
        (table.freeze({stars = 30, reward = table.freeze({crate = "brawl", shards = 1})})),
    }),
    shards = table.freeze({perKey = 4, key = "mythic"}),
    streak = table.freeze({
        perDay = 0.1,
        cap = 0.3,
        firstKeyDay = 3,
        keyEvery = 7,
        mythicDay = 28,
        freezeEvery = 7,
        freezeMax = 1,
    }),
}
local freeze_16 = table.freeze
local v5 = {}
local v6 = table.freeze({
    id = "first_steps",
    name = "FIRST STEPS",
    coins = 50,
    xp = 20,
    lifetime = true,
    prize = table.freeze({crate = "brawl"}),
    tasks = table.freeze({
        table.freeze({name = "Play a game", stat = "games", goal = 1}),
        table.freeze({name = "Break a bed", stat = "beds", goal = 1}),
        table.freeze({name = "Get 5 kills", stat = "kills", goal = 5}),
        table.freeze({name = "Claim a daily reward", stat = "dailies", goal = 1}),
        (table.freeze({name = "Win a game", stat = "wins", goal = 1})),
    }),
})
local v7 = table.freeze({
    id = "brawler",
    name = "BRAWLER",
    coins = 100,
    xp = 20,
    lifetime = true,
    prize = table.freeze({crate = "brawl"}),
    tasks = table.freeze({
        table.freeze({name = "Play 10 games", stat = "games", goal = 10}),
        table.freeze({name = "Break 5 beds", stat = "beds", goal = 5}),
        table.freeze({name = "Get 25 kills", stat = "kills", goal = 25}),
        table.freeze({name = "Get 5 final kills", stat = "finals", goal = 5}),
        (table.freeze({name = "Win 3 games", stat = "wins", goal = 3})),
    }),
})
local v8 = table.freeze({
    id = "veteran",
    name = "VETERAN",
    coins = 200,
    xp = 20,
    lifetime = false,
    prize = table.freeze({crate = "brawl", count = 2, coins = 1000}),
    tasks = table.freeze({
        table.freeze({name = "Play 50 games", stat = "games", goal = 50}),
        table.freeze({name = "Break 25 beds", stat = "beds", goal = 25}),
        table.freeze({name = "Get 150 kills", stat = "kills", goal = 150}),
        table.freeze({name = "Get 30 final kills", stat = "finals", goal = 30}),
        (table.freeze({name = "Win 15 games", stat = "wins", goal = 15})),
    }),
})
local freeze_23 = table.freeze
local v9 = {
    id = "legend",
    name = "LEGEND",
    coins = 400,
    xp = 20,
    lifetime = false,
    prize = table.freeze({crate = "mythic", coins = 2500}),
}
local freeze_24 = table.freeze
local v10 = {
    table.freeze({name = "Play 150 games", stat = "games", goal = 150}),
    table.freeze({name = "Break 75 beds", stat = "beds", goal = 75}),
    table.freeze({name = "Get 500 kills", stat = "kills", goal = 500}),
    table.freeze({name = "Get 100 final kills", stat = "finals", goal = 100}),
    (table.freeze({name = "Win 50 games", stat = "wins", goal = 50})),
}
v9.tasks = freeze_24(v10)
v5[1] = v6
v5[2] = v7
v5[3] = v8
v5[4] = freeze_23(v9)
v4.chapters = freeze_16(v5)
v4.welcome = table.freeze({minGames = 10, reward = table.freeze({crate = "brawl"})})
v4.perMatch = table.freeze({
    game = 1,
    win = 0.5,
    kill = 5,
    finalKill = 2,
    bed = 0.5,
})
v4.bounds = table.freeze({
    dailyXp = 1200,
    dailyCoins = 720,
    weeklyXp = 11800,
    weeklyCoins = 8100,
    tasksXp = 1600,
    brawlKeysPerWeek = 4,
    mythicPerWeek = 0.25,
})
u364.CONFIG = freeze_3(v4)
local CONFIG = u364.CONFIG

function u364.crateOf(a1, a2) -- Line: 289; upvalues: CONFIG (val), u364 (val); types: a1: string, a2: table?
    local crates = a2 or CONFIG.crates
    local v1 = crates[a1] or crates[u364.LEGACY_SIZE[a1] or ""]

    if v1 then
        return v1.crate, v1.count
    end

    return a1, 1
end

function u364.weeklyCrate(a1, a2) -- Line: 299; upvalues: CONFIG (val), u364 (val); types: a1: table, a2: table?
    if CONFIG.weeklyCrates and a1.crate then
        return u364.crateOf(a1.crate, a2)
    end

    return nil, nil
end

function u364.reward(a1, a2) -- Line: 308; upvalues: u364 (val); types: a1: table, a2: table?
    local v1 = nil
    local v2 = nil

    if a1.crate then
        local v3, v4 = u364.crateOf(a1.crate, a2)
        v1 = v3
        v2 = v4 * math.max(1, a1.count or 1)
    end

    return table.freeze({
        coins = a1.coins,
        xp = a1.xp,
        crate = v1,
        crateCount = v2,
        shards = a1.shards,
    })
end

local function resolveTrack(a1) -- Line: 318; upvalues: CONFIG (val), u364 (val); types: a1: table?
    local reward, v1
    local v2 = {}

    for i, j in CONFIG.track do
        reward = j.reward
        v1 = u364.reward(reward, a1)

        table.insert(
            v2,
            (table.freeze({
                stars = j.stars,
                coins = v1.coins,
                crate = v1.crate,
                count = v1.crateCount or 0,
                shards = v1.shards,
                key = reward.crate,
            }))
        )
    end

    return table.freeze(v2)
end

u364.TRACK = resolveTrack()
u364.resolveTrack = resolveTrack
local u387 = {}
v4 = {}
v5 = nil
v6 = nil

for i, j in CONFIG.tiers, v5, v6 do
    u387[i] = {}

    for k, n in j.quests do
        v2 = table.freeze({
            id = n.id,
            name = n.name,
            stat = n.stat,
            goal = n.goal,
            coins = j.coins,
            xp = j.xp,
            tier = i,
            orGames = j.orGames,
        })
        table.insert(u387[i], v2)
        table.insert(v4, v2)
    end
end

u364.QUESTS = table.freeze(v4)

function u364.tier(a1) -- Line: 366; upvalues: u387 (val); types: a1: number
    return u387[a1] or {}
end

function u364.ladder(a1) -- Line: 373; upvalues: u387 (val); types: a1: number
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = {}
    local v7 = math.max(0, (math.floor(a1)))
    local v8 = nil
    local v9 = nil

    for i, j in u387, v8, v9 do
        v4 = #j
        v1 = (v7 + (i - 1)) % v4
        v2 = nil

        for k, n in {0, 2, 1, 3} do
            v3 = j[(v1 + n) % v4 + 1]

            if not v6[v3.stat] then
                v2 = v3
                break
            end
        end

        v4 = v2 or j[v1 + 1]
        v6[v4.stat] = true

        table.insert(v5, v4)
    end

    return v5
end

function u364.fallbackDone(a1, a2, a3) -- Line: 397; types: a1: table, a2: table, a3: number
    local v1 = {}

    for i, j in a1 do
        if j.orGames and j.orGames <= a3 and (a2[j.id] or 0) < j.goal then
            table.insert(v1, j)
        end
    end

    return v1
end

u364.GAMES_KEY = "_games"

function u364.starsFor(a1) -- Line: 413; upvalues: CONFIG (val); types: a1: string
    return CONFIG.stars[a1] or 0
end

function u364.trackReady(a1, a2) -- Line: 418; upvalues: u364 (val); types: a1: number, a2: table
    local v1 = {}

    for i, j in u364.TRACK do
        if j.stars <= a1 and not a2[tostring(i)] then
            table.insert(v1, i)
        end
    end

    return v1
end

function u364.rollWeek(a1, a2) -- Line: 431; upvalues: u364 (val); types: a1: table, a2: number
    if a1.QuestStarsWeek == a2 then
        return {}
    end

    local v1 = u364.trackReady(a1.QuestStars, a1.QuestTrackClaimed)

    for i, j in v1 do
        a1.QuestTrackClaimed[(tostring(j))] = true
    end

    a1.QuestStarsWeek = a2
    a1.QuestStars = 0
    a1.QuestTrackClaimed = {}

    return v1
end

function u364.addStars(a1, a2) -- Line: 447; upvalues: u364 (val); types: a1: table, a2: number
    local QuestStars_2
    local QuestStars = a1.QuestStars
    a1.QuestStars = QuestStars + math.max(0, (math.floor(a2)))
    local v1 = {}

    for i, j in u364.TRACK do
        if QuestStars < j.stars then
            QuestStars_2 = a1.QuestStars

            if j.stars <= QuestStars_2 then
                table.insert(v1, i)
            end
        end
    end

    return a1.QuestStars, v1
end

function u364.nextMilestone(a1) -- Line: 460; upvalues: u364 (val); types: a1: number
    for i, j in u364.TRACK do
        if a1 < j.stars then
            return j, j.stars - a1
        end
    end

    return nil, 0
end

function u364.nextKeyMilestone(a1) -- Line: 470; upvalues: u364 (val); types: a1: number
    for i, j in u364.TRACK do
        if a1 < j.stars and j.crate then
            return j, j.stars - a1
        end
    end

    return nil, 0
end

function u364.claimTrack(a1, a2, a3) -- Line: 481; upvalues: u364 (val); types: a1: table, a2: number, a3: number
    local v1 = u364.TRACK[a2]
    local v2 = tostring(a2)

    if a1.QuestStarsWeek == a3
        and v1
        and not (a1.QuestStars < v1.stars)
        and not a1.QuestTrackClaimed[v2] then
        a1.QuestTrackClaimed[v2] = true
        return v1
    end

    return nil
end

function u364.addShards(a1, a2) -- Line: 492; upvalues: CONFIG (val); types: a1: table, a2: number
    a1.QuestMythicShards = (a1.QuestMythicShards or 0) + math.max(0, (math.floor(a2)))
    local v1 = a1.QuestMythicShards // CONFIG.shards.perKey
    a1.QuestMythicShards = a1.QuestMythicShards - v1 * CONFIG.shards.perKey

    return v1
end

local streak = CONFIG.streak

function u364.streak(a1, a2) -- Line: 505; types: a1: table, a2: number
    if a1.QuestStreak <= 0 then
        return 0, false
    end

    local QuestStreakDay = a1.QuestStreakDay

    if a2 - 1 <= QuestStreakDay then
        local QuestStreak = a1.QuestStreak
        return QuestStreak, a1.QuestStreakDay == a2 - 1
    end

    if a1.QuestStreakDay == a2 - 2 and 0 < (a1.QuestStreakFreeze or 0) then
        return a1.QuestStreak, true
    end

    return 0, false
end

function u364.expireStreak(a1, a2) -- Line: 518; types: a1: table, a2: number
    if not (a1.QuestStreak <= 0) then
        local QuestStreakDay = a1.QuestStreakDay

        if not (a2 - 1 <= QuestStreakDay) then
            if a1.QuestStreakDay == a2 - 2 and 0 < (a1.QuestStreakFreeze or 0) then
                a1.QuestStreakFreeze = a1.QuestStreakFreeze - 1
                a1.QuestStreakDay = a2 - 1

                return 0, true
            end

            local QuestStreak = a1.QuestStreak
            a1.QuestStreak = 0

            return QuestStreak, false
        end
    end

    return 0, false
end

function u364.streakMilestone(a1) -- Line: 533; upvalues: streak (val); types: a1: number
    if a1 == streak.mythicDay then
        return "mythic"
    end

    if a1 == streak.firstKeyDay then
        return "brawl"
    end

    if a1 > 0 and a1 % streak.keyEvery == 0 then
        return "brawl"
    end

    return nil
end

function u364.nextStreakMilestone(a1) -- Line: 543; upvalues: u364 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1))) + 1

    while not u364.streakMilestone(v1) do
        v1 = v1 + 1
    end

    return v1, (u364.streakMilestone(v1))
end

function u364.advanceStreak(a1, a2) -- Line: 553; upvalues: u364 (val), streak (val); types: a1: table, a2: number
    if a1.QuestStreakDay == a2 and 0 < a1.QuestStreak then
        return a1.QuestStreak, false, 0, false, nil, false
    end

    local v1, v2 = u364.expireStreak(a1, a2)
    a1.QuestStreak = a1.QuestStreak + 1
    a1.QuestStreakDay = a2
    local QuestStreak = a1.QuestStreak
    local v3 = false

    if QuestStreak % streak.freezeEvery == 0
        and (a1.QuestStreakFreeze or 0) < streak.freezeMax then
        a1.QuestStreakFreeze = (a1.QuestStreakFreeze or 0) + 1
        v3 = true
    end

    return QuestStreak, true, v1, v2, (u364.streakMilestone(QuestStreak)), v3
end

function u364.streakBonus(a1) -- Line: 570; upvalues: streak (val); types: a1: number
    return (math.clamp((math.max(0, (math.floor(a1)))) * streak.perDay, 0, streak.cap))
end

function u364.streakCoins(a1, a2) -- Line: 575; upvalues: u364 (val); types: a1: number, a2: number
    return (math.max(a1, (math.floor(a1 * (1 + (u364.streakBonus(a2))) + 1e-06))))
end

local u360 = {}
local u366 = {}
v7 = nil
v8 = nil

for m, i5 in CONFIG.chapters, v7, v8 do
    table.insert(
        u366,
        {
            id = i5.id,
            name = i5.name,
            first = #u360 + 1,
            count = #i5.tasks,
            prize = u364.reward(i5.prize),
            lifetime = i5.lifetime,
        }
    )

    v10 = nil
    v1 = nil

    for i6, i7 in i5.tasks, v10, v1 do
        table.insert(
            u360,
            {
                index = #u360 + 1,
                chapter = m,
                step = i6,
                last = i6 == #i5.tasks,
                name = i7.name,
                stat = i7.stat,
                goal = i7.goal,
                coins = i5.coins,
                xp = i5.xp,
            }
        )
    end
end

u364.TASKS = table.freeze(u360)
u364.CHAPTERS = table.freeze(u366)

function u364.taskStats(a1) -- Line: 612; types: a1: table
    return {
        games = a1.GamesPlayed or 0,
        beds = a1.BedsDestroyed or 0,
        kills = a1.Kills or 0,
        finals = a1.FinalKills or 0,
        wins = a1.Wins or 0,
        dailies = if not (0 < (a1.DailyDay or 0)) then 0 else 1,
    }
end

function u364.taskProgress(a1, a2, a3) -- Line: 631; upvalues: u366 (val); types: a1: table, a2: table, a3: table?
    local v1 = a2[a1.stat] or 0

    if not u366[a1.chapter].lifetime and a3 then
        v1 = v1 - (a3[a1.stat] or 0)
    end

    return (math.max(0, v1))
end

function u364.currentTask(a1) -- Line: 640; upvalues: u360 (val); types: a1: number
    return u360[math.max(0, (math.floor(a1))) + 1]
end

function u364.taskReady(a1, a2, a3) -- Line: 645; upvalues: u364 (val); types: a1: number, a2: table, a3: table?
    local v1 = u364.currentTask(a1)
    local v2 = false

    if v1 ~= nil then
        v2 = v1.goal <= (u364.taskProgress(v1, a2, a3))
    end

    return v2
end

function u364.tasksReady(a1, a2, a3) -- Line: 651; upvalues: u364 (val); types: a1: number, a2: table, a3: table?
    local v1 = 0

    while u364.taskReady(a1 + v1, a2, a3) do
        v1 = v1 + 1
    end

    return v1
end

function u364.claimTask(a1, a2)
    -- Line: 662
    -- upvalues: u364 (val), u360 (val), u366 (val)
    -- types: a1: table, a2: table
    local v1 = math.max(0, (math.floor(a1.QuestTasksClaimed or 0)))

    if not u364.taskReady(v1, a2, a1.QuestTaskBase) then
        return nil, nil, false
    end

    local v2 = u360[v1 + 1]
    a1.QuestTasksClaimed = v1 + 1

    if not v2.last then
        return v2, nil, false
    end

    local v3 = u366[v2.chapter]

    return v2, v3, v2.chapter <= (a1.QuestTaskPrizeless or 0)
end

function u364.effort(a1, a2, a3) -- Line: 678; upvalues: CONFIG (val); types: a1: string, a2: number, a3: number?
    local v1 = CONFIG.perMatch[a1]
    v1 = math.max(1, (math.ceil((math.max(0, a2)) / (v1 or 1))))

    if a3 then
        v1 = math.min(v1, (math.max(1, a3)))
    end

    return v1
end

function u364.nextUp(a1) -- Line: 691; types: a1: table
    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        if 0 < j.goal and j.progress < j.goal then
            if v1 == nil or j.effort < v1.effort then
                v1 = j
            end
        end
    end

    return v1
end

function u364.readyCount(a1) -- Line: 703; upvalues: u364 (val); types: a1: table?
    if not a1 then
        return 0
    end

    local v1 = #u364.trackReady(a1.stars, a1.trackClaimed)

    if u364.taskReady(a1.tasksClaimed, a1.taskStats, a1.taskBase) then
        v1 = v1 + 1
    end

    return v1
end

function u364.migrate(a1, a2, a3, a4)
    -- Line: 727
    -- upvalues: u364 (val), u366 (val), u360 (val), CONFIG (val)
    -- types: a2: number, a3: number, a4: function
    local first, v1, v2, v3, v4

    if u364.VERSION <= (a1.QuestFlowVersion or 0) then
        return false, {}
    end

    a1.QuestFlowVersion = u364.VERSION
    a1.QuestStarsWeek = a3
    a1.QuestStars = 0
    a1.QuestTrackClaimed = {}
    a1.QuestTasksClaimed = 0
    a1.QuestStreak = 0
    a1.QuestStreakDay = 0
    a1.QuestStreakFreeze = 0
    a1.QuestMythicShards = 0
    a1.QuestLegacyDay = 0
    local v5 = u364.taskStats(a1)
    a1.QuestTaskBase = {
        games = v5.games,
        beds = v5.beds,
        kills = v5.kills,
        finals = v5.finals,
        wins = v5.wins,
    }
    local v6 = 0
    local v7 = nil
    local v8 = nil
    local v9, v10, v11, v12 = a1, a2, a4, a3

    for i, j in u366, v7, v8 do
        if not j.lifetime or v6 ~= i - 1 then
            break
        end

        v1 = true
        first = j.first
        v2 = j.first + j.count - 1

        for k = first, v2 do
            v3 = v1

            if v3 then
                v4 = v5[u360[k].stat] or 0
                v3 = u360[k].goal <= v4
            end

            v1 = v3
        end

        if v1 then
            v6 = i
        end
    end

    v9.QuestTaskPrizeless = v6
    v9.QuestWelcome = if not (CONFIG.welcome.minGames <= v5.games) then 0 else 1
    v6 = 0

    if v9.QuestDay == v10 then
        local v13 = 0
        v7 = 0

        for n, m in v9.QuestClaimed do
            if m then
                v13 = v13 + 1

                if not v11(n) then
                    v7 = v7 + 1
                end
            end
        end

        if next(v9.QuestProgress) ~= nil or v13 > 0 then
            v9.QuestLegacyDay = v10
        end

        v6 = v6 + v13 * CONFIG.stars.daily

        if #CONFIG.tiers <= v7 then
            v6 = v6 + CONFIG.stars.allDone
        end

        if v13 > 0 then
            v9.QuestStreak = 1
            v9.QuestStreakDay = v10
        end
    end

    if v9.WeeklyQuestWeek == v12 then
        for i5, i6 in v9.WeeklyQuestClaimed do
            if i6 then
                v6 = v6 + CONFIG.stars.weekly
            end
        end
    end

    _, v7 = u364.addStars(v9, v6)

    return true, v7
end

function u364.view(a1, a2) -- Line: 804; upvalues: u364 (val); types: a2: number
    local v1, v2 = u364.streak(a1, a2)
    return {
        stars = a1.QuestStars,
        trackClaimed = a1.QuestTrackClaimed,
        streak = v1,
        streakRisk = v2,
        freeze = a1.QuestStreakFreeze or 0,
        shards = a1.QuestMythicShards or 0,
        tasksClaimed = a1.QuestTasksClaimed,
        taskStats = u364.taskStats(a1),
        taskBase = a1.QuestTaskBase,
        prizeless = a1.QuestTaskPrizeless or 0,
        gamesToday = not (a1.QuestDay ~= a2) and a1.QuestProgress[u364.GAMES_KEY] or 0,
    }
end

return u364