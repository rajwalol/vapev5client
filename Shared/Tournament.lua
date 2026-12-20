-- Script path: game:GetService("ReplicatedStorage").Shared.Tournament
-- Decompile time: 48.88 ms

local u0 = {
    MODE_ID = "knockout",
    MATCH_MODE_ID = "knockout_1v1",
    POOL = "tournament",
    SIZE = 8,
    ROUNDS = 3,
    UNLOCK_AT = 1796837400,
}
u0.MAPS = table.freeze({"compass", "oldtown", "harbor", "flamingo", "speedway"})
u0.REWARDS = table.freeze({
    roundWin = table.freeze({coins = 75, xp = 50}),
    second = table.freeze({coins = 400, xp = 250, crate = "brawl"}),
    first = table.freeze({coins = 1200, xp = 600, crate = "mythic", title = "title_knockout_champ"}),
})
u0.TIMINGS = table.freeze({introSeconds = 6, intermissionSeconds = 8, finaleSeconds = 18})

function u0.isMode(a1) -- Line: 142; upvalues: u0 (val)
    local v1 = true

    if a1 ~= u0.MODE_ID then
        v1 = a1 == u0.MATCH_MODE_ID
    end

    return v1
end

function u0.isQueueMode(a1) -- Line: 146; upvalues: u0 (val)
    return a1 == u0.MODE_ID
end

function u0.bracketSize(a1) -- Line: 151; types: a1: number
    if a1 <= 2 then
        return 2
    end

    if a1 <= 4 then
        return 4
    end

    if a1 <= 8 then
        return 8
    end

    return 16
end

function u0.roundCount(a1) -- Line: 162; types: a1: number
    local v1 = 0
    local v2 = a1

    while v2 > 1 do
        v2 = v2 // 2
        v1 = v1 + 1
    end

    return (math.max(1, v1))
end

function u0.roundName(a1, a2) -- Line: 173; types: a1: number, a2: number
    local v1 = a2 - a1

    if v1 <= 0 then
        return "FINAL"
    end

    if v1 == 1 then
        return "SEMIFINALS"
    end

    if v1 == 2 then
        return "QUARTERFINALS"
    end

    if v1 == 3 then
        return "ROUND OF 16"
    end

    return (("ROUND %*"):format(a1))
end

function u0.roundShort(a1, a2) -- Line: 188; types: a1: number, a2: number
    local v1 = a2 - a1

    if v1 <= 0 then
        return "FINAL"
    end

    if v1 == 1 then
        return "SEMIS"
    end

    if v1 == 2 then
        return "QUARTERS"
    end

    return (("ROUND %*"):format(a1))
end

function u0.placementLabel(a1) -- Line: 201; types: a1: number?
    if not a1 then
        return "COMPETING"
    end

    if a1 == 1 then
        return "1ST PLACE"
    end

    if a1 == 2 then
        return "2ND PLACE"
    end

    return (("TOP %*"):format(a1))
end

function u0.loserPlacement(a1, a2) -- Line: 214; types: a1: number, a2: number
    return (math.max(2, a1 // 2 ^ (a2 - 1)))
end

function u0.seedOrder(a1) -- Line: 221; types: a1: number
    local v1, v2
    local v3 = {1}

    while #v3 < a1 do
        v1 = #v3 * 2
        v2 = table.create(v1)

        for i, j in v3 do
            table.insert(v2, j)
            table.insert(v2, v1 + 1 - j)
        end

        v3 = v2
    end

    return v3
end

local function shuffleList(a1, a2) -- Line: 236; types: a1: table, a2: number?
    local v1, v2, v3
    local v4 = table.clone(a1)
    local u15 = a2

    local function nextInt(a1) -- Line: 239; upvalues: u15 (ref); types: a1: number
        if u15 == nil then
            return math.random(1, a1)
        end

        u15 = (u15 * 1103515245 + 12345) % 2147483648

        return u15 % a1 + 1
    end

    for i = #v4, 2, -1 do
        if u15 == nil then
            v2 = math.random(1, i)
        else
            u15 = (u15 * 1103515245 + 12345) % 2147483648
            v2 = u15 % i + 1
        end

        v3 = v4[v2]
        v1 = v4[i]
        v4[i] = v3
        v4[v2] = v1
    end

    return v4
end

local function placeInNextRound(a1, a2, a3, a4) -- Line: 254; types: a1: table, a2: number, a3: number, a4: number?
    if not (a1.totalRounds <= a2) and a4 then
        local v1 = (a3 + 1) // 2
        local v2 = a1.rounds[a2 + 1][v1]

        if a3 % 2 == 1 then
            v2.a = a4
            return
        end

        v2.b = a4
    end
end

function u0.isRoundComplete(a1, a2) -- Line: 268; types: a1: table, a2: number
    local v1 = a1.rounds[a2]

    if not v1 then
        return true
    end

    for i, j in v1 do
        if j.status ~= "done" and j.status ~= "bye" then
            return false
        end
    end

    return true
end

function u0.resolveWalkovers(a1, a2) -- Line: 283; upvalues: u0 (val); types: a1: table, a2: number
    local index, index_2, v1, v2, v3, v4, v5, v6, v7, winner, winner_2
    local v8 = {}
    local v9 = a1.rounds[a2]

    if not v9 then
        return v8
    end

    local v10 = u0.loserPlacement(a1.size, a2)
    local v11 = nil
    local v12 = nil
    local v13, v14 = a1, a2

    for i, j in v9, v11, v12 do
        if j.status == "pending" then
            v1 = if not j.a then nil else v13.entrants[j.a]
            v2 = if not j.b then nil else v13.entrants[j.b]
            v3 = false

            if v1 ~= nil then
                v3 = not v1.disconnected
            end

            v4 = false

            if v2 ~= nil then
                v4 = not v2.disconnected
            end

            if not v3 or not v4 then
                if not v3 then
                    if not v4 or v3 then
                        j.winner = nil
                        j.loser = nil
                        j.status = "bye"
                        j.walkover = true

                        if v1 then
                            v1.eliminated = true
                            v1.place = v10
                        end

                        if v2 then
                            v2.eliminated = true
                            v2.place = v10
                        end
                    else
                        j.winner = j.b
                        j.loser = j.a
                        v5 = if v1 ~= nil then "done" else "bye"
                        j.status = v5
                        j.walkover = true

                        if v1 then
                            v1.eliminated = true
                            v1.place = v10
                        end

                        index_2 = j.index
                        winner_2 = j.winner

                        if not (v13.totalRounds <= v14) and winner_2 then
                            v6 = (index_2 + 1) // 2
                            v7 = v13.rounds[v14 + 1][v6]

                            if index_2 % 2 ~= 1 then
                                v7.b = winner_2
                            else
                                v7.a = winner_2
                            end
                        end
                    end
                elseif not v4 then
                    j.winner = j.a
                    j.loser = j.b
                    v5 = if v2 ~= nil then "done" else "bye"
                    j.status = v5
                    j.walkover = true

                    if v2 then
                        v2.eliminated = true
                        v2.place = v10
                    end

                    index = j.index
                    winner = j.winner

                    if not (v13.totalRounds <= v14) and winner then
                        v6 = (index + 1) // 2
                        v7 = v13.rounds[v14 + 1][v6]

                        if index % 2 ~= 1 then
                            v7.b = winner
                        else
                            v7.a = winner
                        end
                    end
                elseif not v4 or v3 then
                    j.winner = nil
                    j.loser = nil
                    j.status = "bye"
                    j.walkover = true

                    if v1 then
                        v1.eliminated = true
                        v1.place = v10
                    end

                    if v2 then
                        v2.eliminated = true
                        v2.place = v10
                    end
                else
                    j.winner = j.b
                    j.loser = j.a
                    v5 = if v1 ~= nil then "done" else "bye"
                    j.status = v5
                    j.walkover = true

                    if v1 then
                        v1.eliminated = true
                        v1.place = v10
                    end

                    index_2 = j.index
                    winner_2 = j.winner

                    if not (v13.totalRounds <= v14) and winner_2 then
                        v6 = (index_2 + 1) // 2
                        v7 = v13.rounds[v14 + 1][v6]

                        if index_2 % 2 ~= 1 then
                            v7.b = winner_2
                        else
                            v7.a = winner_2
                        end
                    end
                end

                table.insert(v8, j)
            end
        end
    end

    return v8
end

function u0.create(a1, a2, a3, a4)
    -- Line: 345
    -- upvalues: shuffleList (val), u0 (val)
    -- types: a1: string, a2: table, a3: string, a4: number?
    local v1, v2, v3
    local v4 = shuffleList(a2, a4)
    local v5 = u0.bracketSize(#v4)
    local v6 = u0.roundCount(v5)
    local v7 = {}
    local v8 = {}

    for i, j in v4 do
        if v5 < i then
            break
        end

        v2 = {
            eliminated = false,
            disconnected = false,
            roundWins = 0,
            coinsEarned = 0,
            xpEarned = 0,
            userId = j.userId,
            name = j.name,
            seed = i,
        }
        v7[j.userId] = v2

        table.insert(v8, j.userId)
    end

    v4 = table.create(v6)
    local v9 = v5 // 2
    local v10, v11 = a1, a3

    for k = 1, v6 do
        v1 = table.create(v9)

        for n = 1, v9 do
            table.insert(
                v1,
                {status = "pending", round = k, index = n}
            )
        end

        v4[k] = v1
        v9 = v9 // 2
    end

    v9 = u0.seedOrder(v5)
    local v12 = v4[1]
    local v13 = #v12

    for m = 1, v13 do
        v2 = v9[(m - 1) * 2 + 1]
        v3 = v9[(m - 1) * 2 + 2]
        v12[m].a = v8[v2]
        v12[m].b = v8[v3]
    end

    v12 = {
        currentRound = 1,
        phase = "intro",
        phaseEndsAt = 0,
        id = v10,
        size = v5,
        totalRounds = v6,
        mapId = v11,
        entrants = v7,
        order = v8,
        rounds = v4,
    }
    u0.resolveWalkovers(v12, 1)

    return v12
end

function u0.markLive(a1, a2, a3, a4) -- Line: 428; types: a1: table, a2: number, a3: number, a4: string
    local v1 = a1.rounds[a2] and a1.rounds[a2][a3]

    if v1 and v1.status == "pending" then
        v1.status = "live"
        v1.matchId = a4
    end
end

function u0.pendingMatches(a1, a2) -- Line: 437; types: a1: table, a2: number
    local v1 = {}
    local v2 = a1.rounds[a2]

    if not v2 then
        return v1
    end

    for i, j in v2 do
        if j.status == "pending" and j.a ~= nil and j.b ~= nil then
            table.insert(v1, j)
        end
    end

    return v1
end

function u0.liveMatches(a1) -- Line: 452; types: a1: table
    local v1 = {}
    local v2 = a1.rounds[a1.currentRound]

    if not v2 then
        return v1
    end

    for i, j in v2 do
        if j.status == "live" then
            table.insert(v1, j)
        end
    end

    return v1
end

function u0.tiebreaker(a1, a2, a3, a4) -- Line: 475; types: a1: number, a2: table, a3: number, a4: table
    if a2.alive ~= a4.alive then
        return if not a2.alive then a3 else a1, "last standing"
    end

    if a2.bedIntact ~= a4.bedIntact then
        return if not a2.bedIntact then a3 else a1, "bed intact"
    end

    if a2.bedsBroken ~= a4.bedsBroken then
        return if not (a4.bedsBroken < a2.bedsBroken) then a3 else a1, "bed broken"
    end

    if a2.kills ~= a4.kills then
        return if not (a4.kills < a2.kills) then a3 else a1, "more kills"
    end

    return a1, "higher seed"
end

function u0.recordResult(a1, a2, a3, a4)
    -- Line: 492
    -- upvalues: u0 (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1 = a1.rounds[a2]
    local v2 = v1 and v1[a3]

    if v2 and v2.status ~= "done" and v2.status ~= "bye" then
        local v3, v4

        if a4 ~= v2.a and a4 ~= v2.b then
            return {
                recorded = false,
                roundComplete = false,
                tournamentComplete = a1.phase == "finished",
            }
        end

        local b = if a4 ~= v2.a then v2.a else v2.b
        local v5 = u0.loserPlacement(a1.size, a2)
        v2.winner = a4
        v2.loser = b
        v2.status = "done"
        v2.matchId = nil
        v2 = a1.entrants[a4]

        if v2 then
            v2.roundWins = v2.roundWins + 1
        end

        if b then
            v3 = a1.entrants[b]

            if v3 then
                v3.eliminated = true
                v3.place = v5
            end
        end

        if not (a1.totalRounds <= a2) and a4 then
            v3 = (a3 + 1) // 2
            v4 = a1.rounds[a2 + 1][v3]

            if a3 % 2 ~= 1 then
                v4.b = a4
            else
                v4.a = a4
            end
        end

        v3 = u0.isRoundComplete(a1, a2)
        v4 = false

        if v3 then
            if not (a1.totalRounds <= a2) then
                local v6, v7
                local v8 = a2 + 1

                while v8 <= a1.totalRounds do
                    a1.currentRound = v8
                    u0.resolveWalkovers(a1, v8)

                    if not u0.isRoundComplete(a1, v8) then
                        break
                    end

                    if v8 == a1.totalRounds then
                        v6 = a1.rounds[v8][1]
                        a1.phase = "finished"
                        a1.champion = v6.winner
                        a1.runnerUp = v6.loser

                        if v6.winner and a1.entrants[v6.winner] then
                            v7 = a1.entrants[v6.winner]
                            v7.place = 1
                        end

                        v4 = true
                        break
                    end

                    v8 = v8 + 1
                end
            else
                v4 = true
                a1.phase = "finished"
                a1.champion = a4
                a1.runnerUp = b

                if v2 then
                    v2.place = 1
                end
            end
        end

        return {
            recorded = true,
            roundComplete = v3,
            tournamentComplete = v4,
            winnerId = a4,
            loserId = b,
            loserPlace = if not b then nil else v5,
        }
    end

    return {recorded = false, roundComplete = false, tournamentComplete = a1.phase == "finished"}
end

function u0.handleDisconnect(a1, a2) -- Line: 587; upvalues: u0 (val); types: a1: table, a2: number
    local v1 = a1.entrants[a2]

    if not v1 then
        return {}
    end

    v1.disconnected = true

    if a1.phase == "finished" then
        return {}
    end

    v1 = u0.resolveWalkovers(a1, a1.currentRound)

    if #v1 > 0 and u0.isRoundComplete(a1, a1.currentRound) then
        local v2, v3

        if not (a1.totalRounds <= a1.currentRound) then
            local v4
            v2 = a1.currentRound + 1

            while v2 <= a1.totalRounds do
                a1.currentRound = v2
                u0.resolveWalkovers(a1, v2)

                if not u0.isRoundComplete(a1, v2) then
                    break
                end

                if v2 == a1.totalRounds then
                    v3 = a1.rounds[v2][1]
                    a1.phase = "finished"
                    a1.champion = v3.winner
                    a1.runnerUp = v3.loser

                    if not v3.winner or not a1.entrants[v3.winner] then
                        break
                    end

                    v4 = a1.entrants[v3.winner]
                    v4.place = 1

                    return v1
                end

                v2 = v2 + 1
            end
        else
            v2 = a1.rounds[a1.totalRounds][1]
            a1.phase = "finished"
            a1.champion = v2.winner
            a1.runnerUp = v2.loser

            if v2.winner and a1.entrants[v2.winner] then
                v3 = a1.entrants[v2.winner]
                v3.place = 1

                return v1
            end
        end
    end

    return v1
end

function u0.mapForRound(a1, a2, a3) -- Line: 633; upvalues: u0 (val); types: a1: string, a2: number, a3: boolean?
    local MAPS = u0.MAPS
    local v1 = table.find(MAPS, a1)

    if not v1 then
        if a2 == 1 and a1 ~= "" then
            return a1
        end

        v1 = 1
    end

    local v2 = (v1 - 1 + (a2 - 1)) % #MAPS + 1

    if a3 then
        return MAPS[v2] .. "bedfight"
    end

    return MAPS[v2]
end

function u0.serialize(a1) -- Line: 647; upvalues: u0 (val); types: a1: table
    local v1, v2
    local v3 = {}
    local v4 = {}

    for i, j in a1.entrants do
        v1 = {
            userId = j.userId,
            name = j.name,
            seed = j.seed,
            eliminated = j.eliminated,
            disconnected = j.disconnected,
            place = j.place,
            roundWins = j.roundWins,
            coinsEarned = j.coinsEarned,
            xpEarned = j.xpEarned,
            crateEarned = j.crateEarned,
            titleEarned = j.titleEarned,
        }
        v3[i] = v1

        table.insert(v4, v1)
    end

    local v5 = table.create(#a1.rounds)
    local v6 = nil
    local v7 = nil
    local v8 = a1

    for k, n in a1.rounds, v6, v7 do
        v2 = table.create(#n)

        for m, i5 in n do
            table.insert(
                v2,
                {
                    round = i5.round,
                    index = i5.index,
                    a = i5.a,
                    b = i5.b,
                    winner = i5.winner,
                    loser = i5.loser,
                    status = i5.status,
                    matchId = i5.matchId,
                    walkover = i5.walkover,
                }
            )
        end

        v5[k] = v2
    end

    return {
        id = v8.id,
        size = v8.size,
        totalRounds = v8.totalRounds,
        currentRound = v8.currentRound,
        roundName = u0.roundName(v8.currentRound, v8.totalRounds),
        phase = v8.phase,
        phaseEndsAt = v8.phaseEndsAt,
        mapId = v8.mapId,
        champion = v8.champion,
        runnerUp = v8.runnerUp,
        liveCount = #u0.liveMatches(v8),
        entrants = v3,
        entrantList = v4,
        rounds = v5,
    }
end

function u0.isUnlocked(a1, a2) -- Line: 704; upvalues: u0 (val); types: a1: number, a2: number?
    local UNLOCK_AT = a2 or u0.UNLOCK_AT

    if UNLOCK_AT <= 0 then
        return true
    end

    return UNLOCK_AT <= a1
end

function u0.unlockCountdown(a1, a2) -- Line: 713; upvalues: u0 (val); types: a1: number, a2: number?
    local UNLOCK_AT = a2 or u0.UNLOCK_AT

    if UNLOCK_AT <= 0 then
        return nil
    end

    local v1 = math.ceil(UNLOCK_AT - a1)

    if v1 <= 0 then
        return nil
    end

    return string.format("%d:%02d:%02d", v1 // 3600, v1 % 3600 // 60, v1 % 60)
end

return table.freeze(u0)