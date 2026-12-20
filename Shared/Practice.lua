-- Script path: game:GetService("ReplicatedStorage").Shared.Practice
-- Decompile time: 9.98 ms

local u94 = {}
u94.COURSES = table.freeze({
    practice_bridge = table.freeze({
        id = "practice_bridge",
        gap = 30,
        rise = 0,
        width = 7,
        depth = 7,
    }),
    practice_fireball = table.freeze({
        id = "practice_fireball",
        gap = 6,
        rise = 2,
        width = 7,
        depth = 6,
    }),
    practice_tnt = table.freeze({
        id = "practice_tnt",
        gap = 4,
        rise = 2,
        width = 7,
        depth = 6,
    }),
})
u94.START = 3
local v1 = {
    {
        id = "bots",
        name = "Bot Match",
        blurb = "A bed game against 3 bots at your level",
        item = "sword_diamond",
        bots = 3,
        maps = {"compass", "oldtown"},
    },
    {
        id = "duel",
        name = "1v1 Duel",
        blurb = "One bot on a small map",
        item = "sword_iron",
        bots = 1,
        maps = {"tutorial"},
    },
    {
        id = "bridge",
        name = "Bridging",
        blurb = "Bridge over the void. Beat your best time",
        item = "wool",
        bots = 0,
        course = "practice_bridge",
        maps = {"practice_bridge"},
        kit = {{id = "wool", count = 64}, {id = "wool", count = 64}},
    },
    {
        id = "fireball",
        name = "Fireball Jump",
        blurb = "Throw a fireball at your feet to reach the platform",
        item = "fireball",
        bots = 0,
        course = "practice_fireball",
        maps = {"practice_fireball"},
        kit = {{id = "fireball", count = 16}},
    },
    {
        id = "tnt",
        name = "TNT Jump",
        blurb = "Stand by your TNT to be blown onto the platform",
        item = "tnt",
        bots = 0,
        course = "practice_tnt",
        maps = {"practice_tnt"},
        kit = {{id = "tnt", count = 8}},
    },
}
local u92 = {}
local v2 = nil
local v3 = nil

for i, j in v1, v2, v3 do
    if j.kit then
        for k, n in j.kit do
            table.freeze(n)
        end

        table.freeze(j.kit)
    end

    table.freeze(j.maps)
    table.freeze(j)

    u92[j.id] = j
end

u94.DRILLS = table.freeze(v1)
u94.FIRST = "bots"

function u94.get(a1) -- Line: 111; upvalues: u92 (val)
    if type(a1) == "string" then
        return u92[a1]
    end

    return nil
end

function u94.goalBox(a1) -- Line: 116; upvalues: u94 (val); types: a1: table
    local v1 = (a1.width - 1) // 2
    local v2 = -(u94.START + 1 + a1.gap)

    return v1, v2, v2 - (a1.depth - 1)
end

function u94.zone(a1, a2) -- Line: 126; upvalues: u94 (val); types: a1: table, a2: vector
    if a2.Y < -4 then
        return "void"
    end

    local v1 = (a1.width - 1) // 2
    local v2 = -(u94.START + 1 + a1.gap)
    local v3 = v2 - (a1.depth - 1)

    if a2.Z <= v2 and v3 <= a2.Z and math.abs(a2.X) <= v1 then
        local Y = a2.Y

        if a1.rise + 1 <= Y then
            return "goal"
        end
    end

    local START = u94.START

    if math.abs(a2.X) <= START
        and math.abs(a2.Z) <= START
        and 1 <= a2.Y then
        return "start"
    end

    return "lane"
end

function u94.better(a1, a2) -- Line: 143; types: a1: number?, a2: number
    if a2 < 0.1 then
        return false
    end

    local v1 = true

    if a1 ~= nil then
        v1 = a2 < a1
    end

    return v1
end

function u94.clock(a1) -- Line: 151; types: a1: number
    local v1 = math.max(0, a1)

    if v1 < 60 then
        return string.format("%.2f", math.floor(v1 * 100) / 100)
    end

    local v2 = v1 // 60

    return string.format("%d:%04.1f", v2, math.floor((v1 - v2 * 60) * 10) / 10)
end

return table.freeze(u94)