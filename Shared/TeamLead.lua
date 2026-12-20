-- Script path: game:GetService("ReplicatedStorage").Shared.TeamLead
-- Decompile time: 21.72 ms

local u0 = {KEY = "t1_team_lead", FLAG = "ab-t1-team-lead", ARM = "test", UNDER_GAMES = 5}
u0.MODES = table.freeze({doubles = true, squads = true})
u0.ATTR = "TeamLead"
u0.BOT_FOR = "LeadFor"
u0.BOT_SAY = "LeadSay"
u0.BOT_SAY_AT = "LeadSayAt"
u0.BOT_STAGE = "LeadStage"
u0.START_AFTER = 40
u0.WOOL_WAIT = 70
u0.LATEST = 240
u0.FOLLOW_WINDOW = 45
u0.NUDGE_GRACE = 15
u0.BUDGET = 150
u0.SEGMENT = 5
u0.WAIT_FAR = 10
u0.WAIT_NEAR = 5
u0.PAUSE_MAX = 6
u0.PING_EVERY = 12
u0.OFF_HOME = 12
u0.FOLLOW_RADIUS = 8
u0.ARRIVE = 8
u0.BED_NEAR = 8
u0.BED_WINDOW = 20
u0.BED_WINDOW_NEAR = 45
u0.BOT_BLOCKS = 32
u0.BUBBLE_SECONDS = 5
u0.LINES = table.freeze({
    start = "Follow me! Let's break their bed!",
    ping = "This way!",
    nudge = "Come on! Bridge's ready",
    open = "Their bed's open! Break it!",
    bed = "Let's get their bed!",
})
u0.HUD = table.freeze({start = true, nudge = true, open = true})

function u0.qualifies(a1) -- Line: 92; upvalues: u0 (val); types: a1: table
    if a1.running and a1.real and u0.MODES[a1.mode] then
        local gamesPlayed = a1.gamesPlayed

        if gamesPlayed ~= nil and not (u0.UNDER_GAMES <= gamesPlayed) then
            local matchSeconds = a1.matchSeconds

            if not (matchSeconds < u0.START_AFTER) and not (u0.LATEST < matchSeconds) then
                if not a1.hasWool and matchSeconds < u0.WOOL_WAIT then
                    return false
                end

                local alive = a1.alive

                if alive then
                    alive = a1.bed

                    if alive then
                        alive = false

                        if a1.bedsBroken == 0 then
                            alive = false

                            if 0 < a1.mates then
                                alive = a1.target
                            end
                        end
                    end
                end

                return alive
            end

            return false
        end

        return false
    end

    return false
end

function u0.leads(a1) -- Line: 111; upvalues: u0 (val); types: a1: string?
    return a1 == u0.ARM
end

function u0.pickBot(a1) -- Line: 123; types: a1: table
    local distance, v1
    local v2 = nil
    local v3 = (1 / 0)
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        if not j.defending then
            distance = j.distance
            v1 = distance * (if j.role ~= "defender" then 1 else 2)

            if v1 < v3 then
                v2 = i
                v3 = v1
            end
        end
    end

    return v2
end

function u0.pickTarget(a1) -- Line: 142; types: a1: table
    local distance, v1
    local v2 = nil
    local v3 = (1 / 0)
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        distance = j.distance
        v1 = distance * (if not j.botsOnly then 1 else 0.7)

        if v1 < v3 then
            v2 = i
            v3 = v1
        end
    end

    return v2
end

function u0.new(a1) -- Line: 164; types: a1: number
    return {phase = "bridge", opened = false, startedAt = a1, pingAt = a1}
end

local function finish(a1, a2, a3) -- Line: 192; types: a1: table, a2: string?, a3: string?
    a1.phase = "done"
    return {action = "done", event = a2, why = a3}
end

function u0.step(a1, a2) -- Line: 198; upvalues: u0 (val); types: a1: table, a2: table
    local pauseAt, playerAlive, v1, v2

    if a1.phase == "done" then
        return {action = "done"}
    end

    local now = a2.now

    if not a2.playerHere then
        a1.phase = "done"
        return {action = "done", event = "gave_up", why = "player_gone"}
    end

    if not a2.botHere then
        a1.phase = "done"
        return {action = "done", event = "gave_up", why = "bot_gone"}
    end

    if not a2.bed then
        if a1.followedAt then
            a1.phase = "done"
            return {action = "done", event = "bed_broken"}
        end

        a1.phase = "done"

        return {action = "done", event = "gave_up", why = "bed_gone"}
    end

    local v3 = nil
    local v4 = nil

    if not a1.followedAt and a2.playerAlive and a2.playerOffHome then
        if a2.playerToBot <= u0.FOLLOW_RADIUS or a2.playerToBed <= u0.ARRIVE then
            a1.followedAt = now
            v3 = "followed"
        end
    end

    local followedAt = a1.followedAt

    if followedAt then
        if u0.BUDGET < now - followedAt then
            a1.phase = "done"
            return {action = "done", event = "gave_up", why = "time"}
        end

        if a1.phase ~= "bridge" then
            v1 = now - (a1.bedAt or now)
            playerAlive = a2.playerAlive and a2.playerToBed <= u0.BED_NEAR
            v2 = true

            if not (v1 < u0.BED_WINDOW) then
                v2 = playerAlive and v1 < u0.BED_WINDOW_NEAR
            end

            if a2.open and not a1.opened then
                a1.opened = true

                if v2 and not v4 then
                    v4 = "open"
                end
            end

            return {action = "bed", spare = v2, say = v4, event = v3}
        end

        if a2.botToBed <= u0.ARRIVE then
            if followedAt then
                a1.phase = "bed"
                a1.bedAt = now
                a1.pauseAt = nil

                return {action = "bed", spare = true, say = v4 or "bed", event = v3}
            end

            if not v4 and u0.PING_EVERY <= now - a1.pingAt then
                v4 = "ping"
            end

            if v4 then
                a1.pingAt = now
            end

            return {action = "wait", say = v4, event = v3}
        end

        pauseAt = a1.pauseAt

        if pauseAt then
            if not (a2.playerToBot <= u0.WAIT_NEAR)
                and not (u0.PAUSE_MAX <= now - pauseAt) then
                return {action = "pause", say = v4, event = v3}
            end

            a1.pauseAt = nil

            return {action = "go", mark = true, say = v4, event = v3}
        end

        if a2.botOffHome and u0.SEGMENT <= a2.sinceMark then
            if not (u0.WAIT_FAR < a2.playerToBot) then
                return {action = "go", mark = true, say = v4, event = v3}
            end

            a1.pauseAt = now

            if not v4 and u0.PING_EVERY <= now - a1.pingAt then
                v4 = "ping"
            end

            if v4 then
                a1.pingAt = now
            end

            return {action = "pause", mark = true, say = v4, event = v3}
        end

        return {action = "go", say = v4, event = v3}
    end

    local nudgedAt = a1.nudgedAt

    if nudgedAt then
        if u0.NUDGE_GRACE <= now - nudgedAt then
            a1.phase = "done"
            return {action = "done", event = "gave_up", why = "no_follow"}
        end

        if a1.phase ~= "bridge" then
            v1 = now - (a1.bedAt or now)
            playerAlive = a2.playerAlive and a2.playerToBed <= u0.BED_NEAR
            v2 = true

            if not (v1 < u0.BED_WINDOW) then
                v2 = playerAlive and v1 < u0.BED_WINDOW_NEAR
            end

            if a2.open and not a1.opened then
                a1.opened = true

                if v2 and not v4 then
                    v4 = "open"
                end
            end

            return {action = "bed", spare = v2, say = v4, event = v3}
        end

        if a2.botToBed <= u0.ARRIVE then
            if followedAt then
                a1.phase = "bed"
                a1.bedAt = now
                a1.pauseAt = nil

                return {action = "bed", spare = true, say = v4 or "bed", event = v3}
            end

            if not v4 and u0.PING_EVERY <= now - a1.pingAt then
                v4 = "ping"
            end

            if v4 then
                a1.pingAt = now
            end

            return {action = "wait", say = v4, event = v3}
        end

        pauseAt = a1.pauseAt

        if pauseAt then
            if not (a2.playerToBot <= u0.WAIT_NEAR)
                and not (u0.PAUSE_MAX <= now - pauseAt) then
                return {action = "pause", say = v4, event = v3}
            end

            a1.pauseAt = nil

            return {action = "go", mark = true, say = v4, event = v3}
        end

        if a2.botOffHome and u0.SEGMENT <= a2.sinceMark then
            if not (u0.WAIT_FAR < a2.playerToBot) then
                return {action = "go", mark = true, say = v4, event = v3}
            end

            a1.pauseAt = now

            if not v4 and u0.PING_EVERY <= now - a1.pingAt then
                v4 = "ping"
            end

            if v4 then
                a1.pingAt = now
            end

            return {action = "pause", mark = true, say = v4, event = v3}
        end

        return {action = "go", say = v4, event = v3}
    end

    if u0.FOLLOW_WINDOW <= now - a1.startedAt then
        a1.nudgedAt = now
        v4 = "nudge"
    end

    if a1.phase ~= "bridge" then
        v1 = now - (a1.bedAt or now)
        playerAlive = a2.playerAlive and a2.playerToBed <= u0.BED_NEAR
        v2 = true

        if not (v1 < u0.BED_WINDOW) then
            v2 = playerAlive and v1 < u0.BED_WINDOW_NEAR
        end

        if a2.open and not a1.opened then
            a1.opened = true

            if v2 and not v4 then
                v4 = "open"
            end
        end

        return {action = "bed", spare = v2, say = v4, event = v3}
    end

    if a2.botToBed <= u0.ARRIVE then
        if followedAt then
            a1.phase = "bed"
            a1.bedAt = now
            a1.pauseAt = nil

            return {action = "bed", spare = true, say = v4 or "bed", event = v3}
        end

        if not v4 and u0.PING_EVERY <= now - a1.pingAt then
            v4 = "ping"
        end

        if v4 then
            a1.pingAt = now
        end

        return {action = "wait", say = v4, event = v3}
    end

    pauseAt = a1.pauseAt

    if pauseAt then
        if not (a2.playerToBot <= u0.WAIT_NEAR) and not (u0.PAUSE_MAX <= now - pauseAt) then
            return {action = "pause", say = v4, event = v3}
        end

        a1.pauseAt = nil

        return {action = "go", mark = true, say = v4, event = v3}
    end

    if a2.botOffHome and u0.SEGMENT <= a2.sinceMark then
        if not (u0.WAIT_FAR < a2.playerToBot) then
            return {action = "go", mark = true, say = v4, event = v3}
        end

        a1.pauseAt = now

        if not v4 and u0.PING_EVERY <= now - a1.pingAt then
            v4 = "ping"
        end

        if v4 then
            a1.pingAt = now
        end

        return {action = "pause", mark = true, say = v4, event = v3}
    end

    return {action = "go", say = v4, event = v3}
end

function u0.hudLine(a1) -- Line: 297; upvalues: u0 (val); types: a1: string
    if not u0.HUD[a1] then
        return nil
    end

    local v1 = u0.LINES[a1]

    if v1 then
        return (("&eYour teammate: %*"):format(v1))
    end

    return nil
end

return u0