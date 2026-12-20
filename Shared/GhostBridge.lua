-- Script path: game:GetService("ReplicatedStorage").Shared.GhostBridge
-- Decompile time: 36.44 ms

local v1
local u0 = {KEY = "ba_bridge_assist"}
u0.ARMS = table.freeze({"control", "ghost", "auto"})
u0.DEFAULTS = table.freeze({
    delay = 20,
    maxGames = 5,
    maxLength = 40,
    offPath = 3,
    autoAhead = 1.6,
})

local function settingsOf(a1) -- Line: 78; upvalues: u0 (val); types: a1: table?
    return a1 or u0.DEFAULTS
end

function u0.newState() -- Line: 82
    return {phase = "idle"}
end

function u0.reset(a1, a2) -- Line: 86; types: a1: table, a2: string?
    a1.matchId = a2
    a1.phase = "idle"
    a1.woolSince = nil
    a1.shownAt = nil
    a1.reason = nil
end

function u0.drawsPath(a1) -- Line: 95; types: a1: string?
    local v1 = true

    if a1 ~= "ghost" then
        v1 = a1 == "auto"
    end

    return v1
end

function u0.autoPlaces(a1) -- Line: 98; types: a1: string?
    return a1 == "auto"
end

function u0.eligible(a1, a2) -- Line: 103; upvalues: u0 (val); types: a1: number, a2: table?
    return a1 < (a2 or u0.DEFAULTS).maxGames
end

local function result(a1, a2) -- Line: 107; types: a1: string, a2: boolean
    return {exposeNow = false, bridgedNow = false, phase = a1, show = a2}
end

function u0.evaluate(a1, a2, a3) -- Line: 112; upvalues: u0 (val); types: a1: table, a2: table, a3: table?
    local DEFAULTS = a3 or u0.DEFAULTS

    if a1.matchId ~= a2.matchId then
        u0.reset(a1, a2.matchId)
    end

    if a2.real and a2.matchId ~= nil and u0.eligible(a2.gamesPlayed, DEFAULTS) then
        local now, shownAt, v1, v2

        if a1.phase == "done" then
            return {phase = "done", show = false, exposeNow = false, bridgedNow = false}
        end

        if not a2.started then
            return {show = false, exposeNow = false, bridgedNow = false, phase = a1.phase}
        end

        if not a2.alive then
            a1.woolSince = nil
            return {show = false, exposeNow = false, bridgedNow = false, phase = a1.phase}
        end

        local v3 = a2.homeRadius < a2.homeDist

        if a1.phase ~= "active" then
            if not a2.placedOffIsland and not a2.otherIsland and not v3 then
                if 0 < a2.wool and a1.woolSince == nil then
                    a1.woolSince = a2.now
                end

                local woolSince = a1.woolSince

                if woolSince ~= nil
                    and not (a2.wool <= 0)
                    and not (a2.now - woolSince < DEFAULTS.delay) then
                    a1.phase = "active"
                    a1.shownAt = a2.now
                    v2 = {phase = "active", show = true, exposeNow = false, bridgedNow = false}
                    v2.exposeNow = true

                    return v2
                end

                a1.phase = if woolSince == nil then "idle" else "waiting"

                return {show = false, exposeNow = false, bridgedNow = false, phase = a1.phase}
            end

            a1.phase = "done"
            a1.reason = "before"

            return {phase = "done", show = false, exposeNow = false, bridgedNow = false}
        end

        v2 = true

        if a2.pathDist ~= nil then
            v2 = DEFAULTS.offPath < a2.pathDist
        end

        if a2.otherIsland then
            a1.phase = "done"
            a1.reason = if not a2.otherIsland then "left" else "bridged"
            v1 = {phase = "done", show = false, exposeNow = false, bridgedNow = false}
            v1.bridgedNow = true
            now = a2.now
            shownAt = a1.shownAt or a2.now
            v1.seconds = now - shownAt

            return v1
        end

        if v3 and v2 then
            a1.phase = "done"
            a1.reason = if not a2.otherIsland then "left" else "bridged"
            v1 = {phase = "done", show = false, exposeNow = false, bridgedNow = false}
            v1.bridgedNow = true
            now = a2.now
            shownAt = a1.shownAt or a2.now
            v1.seconds = now - shownAt

            return v1
        end

        return {phase = "active", exposeNow = false, bridgedNow = false, show = 0 < a2.wool}
    end

    return {show = false, exposeNow = false, bridgedNow = false, phase = a1.phase}
end

function u0.path(a1, a2, a3, a4)
    -- Line: 174
    -- upvalues: u0 (val)
    -- types: a1: vector, a2: vector, a3: function, a4: number?
    local v1, v2
    local v3 = {}
    local v4 = a2.X - a1.X
    local v5 = a2.Z - a1.Z
    local v6 = math.abs(v4)
    local v7 = math.abs(v5)

    if v6 + v7 == 0 then
        return v3
    end

    local v8 = if not (v4 >= 0) then -1 else 1
    local v9 = if not (v5 >= 0) then -1 else 1
    local maxLength = a4 or u0.DEFAULTS.maxLength
    local v10 = 0
    local v11 = 0
    local X = a1.X
    local Z = a1.Z

    while #v3 < maxLength do
        if not (v10 < v6) and not (v11 < v7) then
            break
        end

        if v6 <= v10 then
            v1 = false
        elseif not (v7 <= v11) then
            v2 = true

            if not ((v10 * 2 + 1) * v7 < (v11 * 2 + 1) * v6) then
                v2 = false

                if (v10 * 2 + 1) * v7 == (v11 * 2 + 1) * v6 then
                    v2 = v7 <= v6
                end
            end

            v1 = v2
        else
            v1 = true
        end

        if not v1 then
            v11 = v11 + 1
            Z = Z + v9
        else
            v10 = v10 + 1
            X = X + v8
        end

        v1 = Vector3.new(X, v12.Y, Z)

        if v13(v1) then
            break
        end

        table.insert(v3, v1)
    end

    return v3
end

function u0.nextIndex(a1, a2) -- Line: 218; types: a1: table, a2: function
    for i, j in a1 do
        if not a2(j) then
            return i
        end
    end

    return #a1 + 1
end

local function flatDist(a1, a2) -- Line: 227; types: a1: vector, a2: vector
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z

    return (math.sqrt(v1 * v1 + v2 * v2))
end

function u0.distToPath(a1, a2, a3) -- Line: 234; types: a1: table, a2: vector, a3: vector
    local v1, v2

    if #a1 == 0 then
        return (1 / 0)
    end

    local v3 = a3.X - a2.X
    local v4 = a3.Z - a2.Z
    local v5 = math.sqrt(v3 * v3 + v4 * v4)

    for i, j in a1 do
        v1 = a3.X - j.X
        v2 = a3.Z - j.Z
        v5 = math.min(v5, (math.sqrt(v1 * v1 + v2 * v2)))
    end

    return v5
end

function u0.autoStep(a1, a2, a3, a4, a5, a6)
    -- Line: 249
    -- upvalues: u0 (val)
    -- types: a1: table, a2: vector, a3: number, a4: vector, a5: number, a6: table?
    local v1 = a1[a3]

    if not v1 then
        return nil, nil
    end

    local v2 = if not (a3 > 1) then a2 else a1[a3 - 1]

    if a5 ~= v1.Y then
        return nil, nil
    end

    local v3 = a4.X - v2.X
    local v4 = a4.Z - v2.Z
    local v5 = math.sqrt(v3 * v3 + v4 * v4)

    if (a6 or u0.DEFAULTS).autoAhead < v5 then
        return nil, nil
    end

    return v1, v1 - v2
end

function u0.walkDirection(a1, a2, a3) -- Line: 273; types: a1: table, a2: number, a3: vector
    local v1 = a1[math.min(a2, #a1)]

    if not v1 then
        return nil
    end

    local v2 = Vector3.new(v1.X - a3.X, 0, v1.Z - a3.Z)

    if v2.Magnitude < 0.2 then
        return nil
    end

    return v2.Unit
end

return table.freeze(u0)