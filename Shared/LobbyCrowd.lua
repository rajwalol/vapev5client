-- Script path: game:GetService("ReplicatedStorage").Shared.LobbyCrowd
-- Decompile time: 13.53 ms

local u0 = {HOP = 1.6}

function u0.encode(a1, a2, a3, a4) -- Line: 24; types: a1: number, a2: number, a3: number, a4: table
    local v1 = {string.format("%.3f %.2f %.3f", a1, a2, a3)}

    for i, j in a4 do
        table.insert(v1, (string.format("%.2f %.2f %.2f", j.X, j.Y, j.Z)))
    end

    return table.concat(v1, "|")
end

local function measure(a1) -- Line: 32; types: a1: table
    local v1 = {0}
    local v2 = 0
    local v3 = #a1

    for i = 2, v3 do
        v2 = v2 + (a1[i] - a1[i - 1]).Magnitude
        v1[i] = v2
    end

    return v1, v2
end

function u0.decode(a1) -- Line: 43; upvalues: measure (val); types: a1: string?
    if type(a1) ~= "string" then
        return nil
    end

    local v1 = string.split(a1, "|")
    local v2 = string.split(v1[1], " ")
    local v3 = tonumber(v2[1])
    local v4 = tonumber(v2[2])
    local v5 = tonumber(v2[3])

    if v3 and v4 and v5 and not (#v1 < 2) then
        local v6, v7, v8, v9, v10
        v2 = {}
        local v11 = #v1

        for i = 2, v11 do
            v10 = string.split(v1[i], " ")
            v6 = tonumber(v10[1])
            v7 = tonumber(v10[2])
            v8 = tonumber(v10[3])

            if v6 and v7 and v8 then
                continue
            end

            return nil
        end

        v11, v9 = measure(v2)

        return {
            at = v3,
            speed = math.max(v4, 0.1),
            yaw = v5,
            points = v2,
            lengths = v11,
            total = v9,
        }
    end

    return nil
end

function u0.new(a1, a2, a3, a4)
    -- Line: 67
    -- upvalues: measure (val)
    -- types: a1: number, a2: number, a3: number, a4: table
    local v1, v2 = measure(a4)
    return {
        at = a1,
        speed = math.max(a2, 0.1),
        yaw = a3,
        points = a4,
        lengths = v1,
        total = v2,
    }
end

function u0.duration(a1) -- Line: 73; types: a1: table
    return a1.total / a1.speed
end

function u0.yawOf(a1) -- Line: 78; types: a1: vector
    return (math.atan2(-a1.X, -a1.Z))
end

function u0.sample(a1, a2) -- Line: 84; upvalues: u0 (val); types: a1: table, a2: number
    local points = a1.points
    local v1 = #points
    local v2 = (a2 - a1.at) * a1.speed

    if not (v1 < 2) and not (a1.total <= v2) then
        local v3, v4, v5

        if v2 <= 0 then
            v3 = points[2] - points[1]
            v4 = Vector3.new(v3.X, 0, v3.Z)
            v5 = points[1]
            local yaw = if not (0.001 < v4.Magnitude) then a1.yaw else u0.yawOf(v4)

            return v5, yaw, false, 0
        end

        v3 = 2

        while v3 < v1 do
            if not (a1.lengths[v3] < v2) then
                break
            end

            v3 = v3 + 1
        end

        v4 = points[v3 - 1]
        v5 = points[v3]
        v1 = a1.lengths[v3] - a1.lengths[v3 - 1]
        v3 = v4:Lerp(v5, if not (v1 > 1e-06) then 1 else (v2 - a1.lengths[v3 - 1]) / v1)
        v2 = 0

        if 0.5 < v5.Y - v4.Y then
            local v6
            v2 = v6
            v3 = v3 + Vector3.new(0, (math.sin(v6 * 3.141592653589793)) * u0.HOP, 0)
        end

        v1 = Vector3.new(v5.X - v4.X, 0, v5.Z - v4.Z)
        local yaw_2 = if not (0.001 < v1.Magnitude) then a1.yaw else u0.yawOf(v1)

        return v3, yaw_2, true, v2
    end

    return points[v1], a1.yaw, false, 0
end

function u0.times(a1) -- Line: 117; types: a1: table
    local v1 = {}

    for i, j in a1.lengths do
        v1[i] = a1.at + j / a1.speed
    end

    return v1
end

u0.LINES = {
    lobby = {
        "hi!",
        "o/",
        "gl everyone",
        "anyone want to team up?",
        "squads anyone?",
        "gg last game",
        "one more game",
        "wool first, always",
        "protect the bed!",
        "those glowing pads are so cool",
        "who's top of the leaderboard?",
        "need one more win for my streak",
        "nice skin",
        "anyone doing quests?",
        "arena 1v1?",
        "diamonds or emeralds first?",
        "lets goo",
        "back for another round",
        "ready when you are",
        "brb",
    },
    waiting = {
        "gl hf",
        "ready!",
        "lets win this",
        "who's rushing?",
        "i'll defend",
        "stick together",
        "buy wool, cover the bed",
        "gg in advance",
        "almost time",
        "hi!",
        "o/",
        "nice, a full game",
    },
}

return u0