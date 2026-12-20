-- Script path: game:GetService("ReplicatedStorage").Shared.FriendFollow
-- Decompile time: 63.72 ms

local u0 = {
    EARLY_WINDOW = 90,
    ACTIVE_TTL = 1500,
    HANDOFF_TTL = 120,
    RECORD_VERSION = 1,
    LOBBY_TTL = 600,
    LOBBY_REFRESH = 240,
    SOLO_PAIR = 2,
}

local function positive(a1) -- Line: 124
    local v1 = tonumber(a1)

    if v1 and v1 > 0 and v1 == math.floor(v1) then
        return v1
    end

    return nil
end

function u0.targetOf(a1, a2, a3) -- Line: 135; types: a3: number
    local v1 = tonumber(a1)
    local v2 = if not v1 then
        nil
    else
        if not (v1 > 0) then nil else if v1 ~= math.floor(v1) then nil else v1

    if v2 and v2 ~= a3 then
        return v2, "follow"
    end

    if type(a2) == "table" then
        local v3 = tonumber(a2.ReferredByPlayerId)
        v2 = if not v3 then
            nil
        else
            if not (v3 > 0) then nil else if v3 ~= math.floor(v3) then nil else v3

        if v2 and v2 ~= a3 then
            return v2, "referral"
        end

        local LaunchData = a2.LaunchData

        if type(LaunchData) == "string" then
            local v4 = tonumber((string.match(LaunchData, "^invite:(%d+)$")))
            v1 = if not v4 then
                nil
            else
                if not (v4 > 0) then nil else if v4 ~= math.floor(v4) then nil else v4

            if v1 and v1 ~= a3 then
                return v1, "invite"
            end
        end
    end

    return 0, nil
end

function u0.trackable(a1, a2, a3) -- Line: 158; types: a1: string?, a2: string?, a3: boolean?
    local v1 = false

    if type(a1) == "string" then
        v1 = false

        if a1 ~= "" then
            v1 = false

            if a1 ~= "tutorial" then
                v1 = false

                if a1 ~= "practice" then
                    v1 = false

                    if a1 ~= "knockout" then
                        v1 = false

                        if a1 ~= "knockout_1v1" then
                            v1 = false

                            if a2 == nil then
                                v1 = a3 ~= true
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

function u0.activeRecord(a1) -- Line: 169; upvalues: u0 (val); types: a1: table
    return {
        v = u0.RECORD_VERSION,
        access = a1.access,
        place = a1.place,
        matchId = a1.matchId,
        privateServerId = a1.privateServerId,
        mode = a1.mode,
        map = a1.map,
        phase = a1.phase,
        startedAt = a1.startedAt,
        team = a1.team,
        name = a1.name,
        at = a1.now,
    }
end

function u0.validActive(a1, a2) -- Line: 200; upvalues: u0 (val); types: a2: number
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.access) == "string"
        and a1.access ~= ""
        and type(a1.place) == "number"
        and type(a1.matchId) == "string"
        and type(a1.mode) == "string"
        and type(a1.phase) == "string"
        and type(a1.at) == "number" then
        if a1.phase ~= "waiting" and a1.phase ~= "running" then
            return nil
        end

        if u0.ACTIVE_TTL < a2 - a1.at then
            return nil
        end

        if type(a1.startedAt) == "number" and u0.ACTIVE_TTL < a2 - a1.startedAt then
            return nil
        end

        if not u0.trackable(a1.mode, nil, nil) then
            return nil
        end

        return a1
    end

    return nil
end

function u0.lobbyRoute(a1, a2, a3, a4, a5)
    -- Line: 234
    -- types: a1: number, a2: boolean, a3: table?, a4: table?, a5: string?
    if a1 <= 0 then
        return "none", "no_target"
    end

    if a2 then
        return "party", "friend_here"
    end

    if a3 then
        return "teleport", a3.phase
    end

    if a4 and a4.jobId ~= "" and a4.jobId ~= a5 then
        return "lobby", "other_lobby"
    end

    return "none", "no_match"
end

function u0.lobbyRecord(a1, a2, a3, a4)
    -- Line: 256
    -- upvalues: u0 (val)
    -- types: a1: string, a2: number, a3: string?, a4: number
    return {
        v = u0.RECORD_VERSION,
        jobId = a1,
        place = a2,
        name = a3,
        at = a4,
    }
end

function u0.validLobby(a1, a2) -- Line: 261; upvalues: u0 (val); types: a2: number
    if type(a1) == "table" and type(a1.jobId) == "string" and a1.jobId ~= "" then
        if type(a1.place) == "number" and type(a1.at) == "number" then
            if not (u0.LOBBY_TTL < a2 - a1.at) and not (30 < a1.at - a2) then
                return a1
            end

            return nil
        end

        return nil
    end

    return nil
end

function u0.lobbyHandoff(a1, a2, a3, a4)
    -- Line: 274
    -- upvalues: u0 (val)
    -- types: a1: number, a2: string, a3: string, a4: number
    return {
        v = u0.RECORD_VERSION,
        friend = a1,
        jobId = a2,
        source = a3,
        ts = a4,
    }
end

function u0.validLobbyHandoff(a1, a2, a3) -- Line: 279; upvalues: u0 (val); types: a2: string, a3: number
    if type(a1) == "table" and type(a1.friend) == "number" and not (a1.friend <= 0) then
        if type(a1.jobId) == "string" and a1.jobId == a2 then
            if type(a1.ts) == "number"
                and not (u0.HANDOFF_TTL < a3 - a1.ts)
                and not (30 < a1.ts - a3) then
                return a1
            end

            return nil
        end

        return nil
    end

    return nil
end

function u0.handoff(a1, a2, a3, a4, a5)
    -- Line: 292
    -- upvalues: u0 (val)
    -- types: a1: number, a2: string, a3: string, a4: string, a5: number
    return {
        v = u0.RECORD_VERSION,
        friend = a1,
        matchId = a2,
        mode = a3,
        source = a4,
        ts = a5,
    }
end

function u0.validHandoff(a1, a2, a3) -- Line: 304; upvalues: u0 (val); types: a2: string?, a3: number
    if type(a1) == "table"
        and type(a1.friend) == "number"
        and type(a1.matchId) == "string" then
        if type(a1.ts) == "number"
            and not (u0.HANDOFF_TTL < a3 - a1.ts)
            and not (30 < a1.ts - a3) then
            if a2 ~= nil and a1.matchId == a2 then
                return a1
            end

            return nil
        end

        return nil
    end

    return nil
end

function u0.matchAge(a1, a2) -- Line: 318; types: a1: number?, a2: number
    if type(a1) == "number" and not (a1 <= 0) then
        return a2 - a1
    end

    return 0
end

function u0.isEarly(a1, a2) -- Line: 326; upvalues: u0 (val); types: a1: number, a2: number?
    return a1 <= (a2 or u0.EARLY_WINDOW)
end

local function openPlaces(a1, a2) -- Line: 331; types: a1: table, a2: number
    return (math.max(0, a2 - a1.humans - #a1.bots - (a1.reserved or 0)))
end

local function playable(a1) -- Line: 335; types: a1: table
    return a1.bed and not a1.eliminated
end

local function slotOn(a1, a2) -- Line: 340; types: a1: table, a2: number
    local bed = a1.bed and not a1.eliminated

    if not bed then
        return false, nil
    end

    if (math.max(0, a2 - a1.humans - #a1.bots - (a1.reserved or 0))) > 0 then
        return true, nil
    end

    local v1 = a1.bots[1]

    if v1 then
        return true, v1
    end

    return false, nil
end

function u0.place(a1) -- Line: 359; upvalues: u0 (val); types: a1: table
    if a1.tutorial then
        return {outcome = "lobby_fallback", reason = "not_trackable"}
    end

    if a1.phase ~= "over" and a1.matchPhase ~= "ended" then
        local bed_2, bed_3, v1, v2, v3, v4, v5, v6

        if not a1.friendPresent then
            return {outcome = "lobby_fallback", reason = "friend_left"}
        end

        if a1.phase ~= "running" then
            return {outcome = "lobby_fallback", reason = "not_running"}
        end

        if not a1.friendInMatch then
            return {outcome = "spectate_autoparty", reason = "friend_out"}
        end

        if not u0.isEarly(a1.age, a1.window) then
            return {outcome = "spectate_autoparty", reason = "late"}
        end

        local v7 = math.max(1, a1.perTeam)
        local v8 = nil
        local v9 = nil

        for i, j in a1.teams, v9 do
            if j.id == a1.friendTeam then
                v8 = j
                break
            end
        end

        if v8 and v7 > 1 then
            local v10
            local bed = v8.bed and not v8.eliminated

            if bed then
                local v11 = math.max(0, v7 - v8.humans - #v8.bots - (v8.reserved or 0))

                if not (v11 > 0) then
                    v11 = v8.bots[1]

                    if not v11 then
                        v10 = false
                        v9 = nil
                    else
                        v10 = true
                        v9 = v11
                    end
                else
                    v10 = true
                    v9 = nil
                end
            else
                v10 = false
                v9 = nil
            end

            if v10 then
                return {
                    outcome = "joined_early_team",
                    team = v8.id,
                    bot = v9,
                    reason = if not v9 then "open_place" else "bot_teammate",
                }
            end
        end

        local v12 = a1

        for k = 1, 2 do
            v5 = nil
            v6 = nil

            for n, m in v12.teams, v5, v6 do
                if m.id ~= v12.friendTeam then
                    v1 = if k ~= 1 then 0 < m.humans else m.humans == 0

                    if v1 then
                        bed_2 = m.bed and not m.eliminated

                        if bed_2 then
                            v3 = math.max(0, v7 - m.humans - #m.bots - (m.reserved or 0))

                            if not (v3 > 0) then
                                v3 = m.bots[1]

                                if not v3 then
                                    v1 = false
                                    v2 = nil
                                else
                                    v1 = true
                                    v2 = v3
                                end
                            else
                                v1 = true
                                v2 = nil
                            end
                        else
                            v1 = false
                            v2 = nil
                        end

                        if v1 then
                            v3 = {outcome = "joined_early_match", team = m.id, bot = v2}

                            if v7 <= 1 then
                                v4 = "solo"
                            elseif not v8 then
                                v4 = "friend_bed_gone"
                            else
                                bed_3 = v8.bed and not v8.eliminated
                                v4 = if bed_3 then "friend_team_full" else "friend_bed_gone"
                            end

                            v3.reason = v4

                            return v3
                        end
                    end
                end
            end
        end

        return {outcome = "spectate_autoparty", reason = "no_place"}
    end

    return {outcome = "lobby_fallback", reason = "match_over"}
end

function u0.waitingGroup(a1, a2, a3, a4, a5)
    -- Line: 422
    -- types: a1: table, a2: number?, a3: number, a4: number, a5: function
    local v1 = 0

    for i, j in a1 do
        v1 = v1 + j
    end

    if a4 < v1 + 1 then
        return nil
    end

    if a2 and a1[a2] and a3 > 1 and a1[a2] + 1 <= a3 then
        v1 = table.clone(a1)
        v1[a2] = v1[a2] + 1

        if a5(v1) then
            return a2
        end
    end

    local v2 = table.clone(a1)
    table.insert(v2, 1)

    if a5(v2) then
        return 0
    end

    return nil
end

function u0.autoParty(a1, a2) -- Line: 456; upvalues: u0 (val); types: a1: number, a2: number
    local SOLO_PAIR = if not (a2 <= 1) then a2 else u0.SOLO_PAIR
    return a1 + 1 <= SOLO_PAIR
end

function u0.requeueMode(a1, a2, a3) -- Line: 464; types: a1: string?, a2: number, a3: table
    if a1 == nil then
        return nil, false
    end

    local v1 = nil

    for i, j in a3 do
        if j.id == a1 then
            v1 = j
            break
        end
    end

    if v1 and a2 <= v1.perTeam then
        return a1, false
    end

    if not v1 and a2 <= 1 then
        return a1, false
    end

    v1 = nil
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for k, n in a3, v2, v3 do
        if v5 <= n.perTeam then
            if v1 == nil or n.perTeam < v1.perTeam then
                v1 = n
            end
        end
    end

    if not v1 then
        return v4, false
    end

    local id = v1.id

    return id, v1.id ~= v4
end

function u0.bonusPercent(a1) -- Line: 494; types: a1: number
    return (math.floor(a1 * 100 + 0.5))
end

function u0.ctaLabel(a1, a2) -- Line: 499; upvalues: u0 (val); types: a1: number, a2: boolean?
    local v1 = u0.bonusPercent(a1)

    if a2 then
        return (("PLAY WITH FRIENDS (+%*%% COINS & XP)"):format(v1))
    end

    return (("PLAY DUOS / SQUADS WITH FRIENDS (+%*%% COINS & XP)"):format(v1))
end

function u0.showCta(a1, a2) -- Line: 508; types: a1: boolean, a2: number
    return not a1 and a2 <= 1
end

return u0