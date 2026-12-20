-- Script path: game:GetService("ReplicatedStorage").Shared.Modes
-- Decompile time: 28.90 ms

local BridgeArena = require(script.Parent.BridgeArena)
local FourVFour = require(script.Parent.FourVFour)
local ModeRules = require(script.Parent.ModeRules)
local PlayerQueues = require(script.Parent.PlayerQueues)
local Tournament = require(script.Parent.Tournament)
local TwentyVTwenty = require(script.Parent.TwentyVTwenty)
local v1 = table.freeze({"compassduel", "oldtownduel"})
local v2 = {
    beds = false,
    shop = false,
    generators = false,
    timeoutWinner = "leading",
    kit = {
        armor = 3,
        items = {
            {id = "sword_stone", count = 1},
            {id = "wool", count = 64},
            {id = "bow", count = 1},
            {id = "arrow", count = 12},
            {id = "golden_apple", count = 2},
            {id = "pickaxe_wood", count = 1},
        },
    },
    events = {{at = 300, id = "gameend"}},
    headline = {title = "DUEL!", subtitle = "One life. Last one standing wins!"},
}
local v3 = table.freeze({"skyrelay"})
local v4 = {
    beds = false,
    shop = false,
    generators = false,
    respawnTime = 2,
    balanceTeams = true,
    humanShare = 1,
    rewardKills = 6,
    kit = v2.kit,
    staging = {countdown = 7, full = 7, close = 5},
    events = {{id = "gameend", at = BridgeArena.LIMIT}},
    headline = {title = "THE BRIDGE!", subtitle = "Build across. Jump into their goal!"},
}
local v5 = {
    balanceTeams = true,
    timeoutWinner = "leading",
    humanShare = TwentyVTwenty.HUMAN_SHARE,
    staging = TwentyVTwenty.STAGING,
    forgeRate = TwentyVTwenty.FORGE_RATE,
    islandSupply = TwentyVTwenty.ISLAND_SUPPLY,
    upgradePrice = TwentyVTwenty.UPGRADE_PRICE,
    baseRadius = TwentyVTwenty.BASE_RADIUS,
    rewardKills = TwentyVTwenty.REWARD_KILLS,
    events = TwentyVTwenty.EVENTS,
    joinInProgress = TwentyVTwenty.JOIN,
    headline = {title = "20 VS 20!", subtitle = "Protect your bed. Break theirs!"},
}
local v6 = {}
local v7 = {
    id = "4v4",
    name = "4v4",
    teams = 2,
    perTeam = 4,
    upgradeCosts = "team",
    maps = FourVFour.MAPS,
}
local v8 = {
    id = "knockout",
    name = "1v1 Knockout",
    perTeam = 1,
    upgradeCosts = "solo",
    tournament = true,
    kind = "event",
    poster = "solo",
    blurb = "8-player 1v1 bracket tournament",
    teams = Tournament.SIZE,
    maps = Tournament.MAPS,
}
local v9 = {
    id = "20v20",
    name = "20 VS 20",
    upgradeCosts = "team",
    kind = "event",
    poster = "squads",
    blurb = "20 vs 20 on giant islands",
    teams = TwentyVTwenty.TEAMS,
    perTeam = TwentyVTwenty.PER_TEAM,
    rules = v5,
    maps = TwentyVTwenty.MAPS,
}
v6[1] = {
    id = "solo",
    name = "Solo",
    teams = 8,
    perTeam = 1,
    upgradeCosts = "solo",
}
v6[2] = {
    id = "doubles",
    name = "Duos",
    teams = 8,
    perTeam = 2,
    upgradeCosts = "solo",
}
v6[3] = {
    id = "trios",
    name = "Trios",
    teams = 4,
    perTeam = 3,
    upgradeCosts = "team",
}
v6[4] = {
    id = "squads",
    name = "Squads",
    teams = 4,
    perTeam = 4,
    upgradeCosts = "team",
}
v6[5] = v7
v6[6] = {
    id = "ranked_solo",
    name = "Ranked Solo",
    teams = 8,
    perTeam = 1,
    upgradeCosts = "solo",
    ranked = true,
}
v6[7] = {
    id = "ranked_doubles",
    name = "Ranked Duos",
    teams = 8,
    perTeam = 2,
    upgradeCosts = "solo",
    ranked = true,
}
v6[8] = {
    id = "duels_1v1",
    name = "Duels 1v1",
    teams = 2,
    perTeam = 1,
    upgradeCosts = "solo",
    kind = "duel",
    poster = "solo",
    blurb = "1v1, one life",
    rules = v2,
    maps = v1,
}
v6[9] = {
    id = "duels_2v2",
    name = "Duels 2v2",
    teams = 2,
    perTeam = 2,
    upgradeCosts = "solo",
    kind = "duel",
    poster = "doubles",
    blurb = "2v2, one life",
    rules = v2,
    maps = v1,
}
v6[10] = {
    id = "bridge_1v1",
    name = "Bridge 1v1",
    teams = 2,
    perTeam = 1,
    upgradeCosts = "solo",
    kind = "event",
    poster = "4v4",
    blurb = "Build across. Jump into their goal!",
    rules = v4,
    maps = v3,
}
v6[11] = {
    id = "bridge_2v2",
    name = "Bridge 2v2",
    teams = 2,
    perTeam = 2,
    upgradeCosts = "solo",
    kind = "event",
    poster = "4v4",
    blurb = "Build across. Jump into their goal!",
    rules = v4,
    maps = v3,
}
v6[12] = v8
v6[13] = v9
v4 = table.freeze({
    id = "tutorial",
    name = "Tutorial",
    teams = 2,
    perTeam = 1,
    upgradeCosts = "solo",
})
v3 = table.freeze({
    id = "practice",
    name = "Practice",
    teams = 8,
    perTeam = 1,
    upgradeCosts = "solo",
})
v2 = table.freeze({
    id = "knockout_1v1",
    name = "1v1 Knockout",
    teams = 2,
    perTeam = 1,
    upgradeCosts = "solo",
    tournament = true,
    kind = "event",
    poster = "solo",
    blurb = "1v1 Knockout bracket round",
    rules = {
        respawnTime = 3,
        beds = true,
        shop = true,
        generators = true,
        forgeRate = 1.6,
        islandRate = 1.5,
        timeoutWinner = "leading",
        events = {
            {at = 45, id = "diamond2"},
            {at = 90, id = "emerald2"},
            {at = 150, id = "bedgone"},
            {at = 210, id = "suddendeath"},
            {at = 240, id = "gameend"},
        },
        headline = {title = "1V1 KNOCKOUT!", subtitle = "Break their bed. Win to advance!"},
    },
    maps = Tournament.MAPS,
})
local u113 = {tutorial = v4, practice = v3, knockout_1v1 = v2}

for i, j in v6 do
    table.freeze(j)

    u113[j.id] = j
end

local v10 = {}
local v11 = {}
local v12 = {}
local v13 = {}
local v14 = {}
local u145 = {}
local u146 = {}

for k, n in {"solo", "doubles", "squads", "4v4"} do
    table.insert(v12, u113[n])
    table.insert(v14, u113[n])

    u145[n] = true
    u146[n] = true
end

for m, i5 in {"ranked_solo", "ranked_doubles"} do
    table.insert(v13, u113[i5])
    table.insert(v14, u113[i5])

    u146[i5] = true
end

for i6, i7 in {"duels_1v1", "duels_2v2"} do
    table.insert(v10, u113[i7])
    table.insert(v14, u113[i7])

    u146[i7] = true
end

for i8, i9 in {"bridge_1v1", "bridge_2v2", "knockout", "20v20"} do
    table.insert(v11, u113[i9])
    table.insert(v14, u113[i9])

    u146[i9] = true
end

v1 = {
    ALL = table.freeze(v6),
    OFFERED = table.freeze(v12),
    RANKED = table.freeze(v13),
    ALL_OFFERED = table.freeze(v14),
    DUELS = table.freeze(v10),
    EVENTS = table.freeze(v11),
    QUICK = "quick",
    TUTORIAL = v4,
    PRACTICE = v3,
    KNOCKOUT_1V1 = v2,
    isOffered = function(a1) -- Line: 313; upvalues: u145 (val)
        local v1 = false

        if type(a1) == "string" then
            v1 = u145[a1] == true
        end

        return v1
    end,
    isRanked = function(a1) -- Line: 317; upvalues: u113 (val)
        if type(a1) ~= "string" then
            return false
        end

        local v1 = u113[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1.ranked == true
        end

        return v2
    end,
    isBridge = function(a1) -- Line: 325
        local v1 = true

        if a1 ~= "bridge_1v1" then
            v1 = a1 == "bridge_2v2"
        end

        return v1
    end,
    isTournament = function(a1) -- Line: 329; upvalues: u113 (val)
        if type(a1) ~= "string" then
            return false
        end

        local v1 = u113[a1]
        local v2 = false

        if v1 ~= nil then
            v2 = v1.tournament == true
        end

        return v2
    end,
    isPlayable = function(a1) -- Line: 338; upvalues: u146 (val), u113 (val)
        if type(a1) ~= "string" or u146[a1] ~= true then
            return false
        end

        local v1 = true

        if u113[a1].ranked == true then
            v1 = require(script.Parent.RankedRelease).live()
        end

        return v1
    end,
    counts = function(a1) -- Line: 350
        local v1 = false

        if type(a1) == "string" then
            v1 = false

            if a1 ~= "" then
                v1 = false

                if a1 ~= "tutorial" then
                    v1 = a1 ~= "practice"
                end
            end
        end

        return v1
    end,
    isPractice = function(a1) -- Line: 354
        return a1 == "practice"
    end,
}
local u229 = {}

for i10, i11 in v6 do
    if PlayerQueues.casual(i11.id) then
        v13 = table.clone(i11)
        v12 = table.clone(ModeRules.of(i11))
        v12.humanShare = 1
        v12.balanceTeams = true
        v12.joinInProgress = table.freeze({cutoff = 720, resultAfter = 30, botCalm = 5, botClear = 24})
        v13.rules = table.freeze(v12)
        u229[i11.id] = (table.freeze(v13))
    end
end

function v1.forPool(a1, a2) -- Line: 380; upvalues: PlayerQueues (val), u229 (val); types: a1: table
    if PlayerQueues.instant(a2) then
        return u229[a1.id] or a1
    end

    return a1
end

function v1.get(a1) -- Line: 384; upvalues: u113 (val); types: a1: string
    return u113[a1]
end

function v1.playAgain(a1) -- Line: 390; upvalues: u113 (val); types: a1: string
    if a1 == "practice" then
        return nil
    end

    if a1 == "knockout_1v1" then
        return u113.knockout
    end

    return u113[if a1 ~= "tutorial" then a1 else "solo"]
end

function v1.capacity(a1) -- Line: 400; types: a1: table
    return a1.teams * a1.perTeam
end

function v1.activeTeams(a1, a2) -- Line: 407; types: a1: table, a2: number
    if a1.mapTeams == nil and a1.tournament ~= true and a1.maps == nil then
        return nil
    end

    if a1.teams < a2 then
        return a1.teams
    end

    return nil
end

local function nameKey(a1) -- Line: 415; types: a1: string
    return (string.gsub(string.gsub(string.lower(a1), "%s+", ""), "vs", "v"))
end

function v1.mapName(a1, a2) -- Line: 422; upvalues: u113 (val); types: a2: string
    local v1, v2, v3

    if (if type(a1) ~= "string" then nil else u113[a1]) == nil then
        return a2
    end

    local v4 = string.gsub(string.gsub(string.lower(v1.name), "%s+", ""), "vs", "v")
    v1 = 1
    local v5 = a2

    while true do
        v2, v3 = string.find(v5, "%s+", v1)

        if v2 == nil or v3 == nil then
            break
        end

        if v2 > 1
            and string.gsub(string.gsub(string.lower((string.sub(v5, v3 + 1))), "%s+", ""), "vs", "v")
                == v4 then
            return (string.sub(v5, 1, v2 - 1))
        end

        v1 = v3 + 1
    end

    return v5
end

function v1.mapTeams(a1) -- Line: 442; types: a1: table
    return a1.mapTeams or a1.teams
end

return table.freeze(v1)