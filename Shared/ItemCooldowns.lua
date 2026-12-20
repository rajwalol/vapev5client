-- Script path: game:GetService("ReplicatedStorage").Shared.ItemCooldowns
-- Decompile time: 12.47 ms

local Config = require(script.Parent.Config)
local u5 = {}

function u5.duration(a1) -- Line: 30; upvalues: Config (val); types: a1: string
    local v1 = Config.itemCooldowns[a1]

    if type(v1) == "number" and v1 > 0 then
        return v1
    end

    return nil
end

function u5.fraction(a1, a2) -- Line: 38; types: a1: table?, a2: number
    if not a1 then
        return 0
    end

    local v1 = a1.endsAt - a1.startsAt

    if not (v1 <= 0) and not (a1.endsAt <= a2) then
        return (math.clamp((a1.endsAt - a2) / v1, 0, 1))
    end

    return 0
end

function u5.overlayHeight(a1, a2) -- Line: 49; types: a1: number, a2: number
    if a1 <= 0 then
        return 0
    end

    return (math.min(a2, (math.ceil(a2 * a1 - 1e-06))))
end

local u9 = {}
u9.__index = u9

function u5.new() -- Line: 70; upvalues: u9 (val)
    return (setmetatable(
        {entries = {}},
        u9
    ))
end

function u9.start(a1, a2, a3, a4)
    -- Line: 74
    -- upvalues: u5 (val)
    -- types: a1: table, a2: string, a3: number, a4: number?
    local v1 = a4 or u5.duration(a2)

    if v1 and not (v1 <= 0) then
        local v2 = a1.entries[a2]
        local v3 = if not v2 then a3 else math.max(a3, v2.endsAt)
        v2 = {startsAt = v3, endsAt = v3 + v1}
        a1.entries[a2] = v2

        return v2
    end

    return nil
end

function u9.set(a1, a2, a3, a4) -- Line: 86; types: a1: table, a2: string, a3: number, a4: number
    if a3 < a4 then
        a1.entries[a2] = {startsAt = a3, endsAt = a4}
        return
    end

    a1.entries[a2] = nil
end

function u9.get(a1, a2) -- Line: 94; types: a1: table, a2: string
    return a1.entries[a2]
end

function u9:remaining(a2, a3) -- Line: 98; types: self: table, a2: string, a3: number
    local v1 = self.entries[a2]

    if not v1 then
        return 0
    end

    if not (v1.endsAt <= a3) then
        return v1.endsAt - a3
    end

    self.entries[a2] = nil

    return 0
end

function u9.fraction(a1, a2, a3) -- Line: 110; upvalues: u5 (val); types: a1: table, a2: string, a3: number
    return u5.fraction(a1.entries[a2], a3)
end

function u9.ready(a1, a2, a3, a4) -- Line: 114; types: a1: table, a2: string, a3: number, a4: number?
    return (a1:remaining(a2, a3)) <= (a4 or 0)
end

function u9.clear(a1) -- Line: 118; types: a1: table
    table.clear(a1.entries)
end

return u5