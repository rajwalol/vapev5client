-- Script path: game:GetService("ReplicatedStorage").Shared.DoublesPace
-- Decompile time: 3.14 ms

local u0 = {KEY = "doubles_fast_pace", FLAG = "ab-doubles-fast-pace"}
u0.EVENTS = table.freeze({
    table.freeze({at = 150, id = "diamond2"}),
    table.freeze({at = 240, id = "emerald2"}),
    table.freeze({at = 300, id = "diamond3"}),
    table.freeze({at = 360, id = "emerald3"}),
    table.freeze({at = 420, id = "bedgone"}),
    table.freeze({at = 540, id = "suddendeath"}),
    (table.freeze({at = 660, id = "gameend"})),
})
u0.FORGE_MULT = 1.3

function u0.shouldExpose(a1, a2) -- Line: 27; types: a1: string, a2: boolean?
    local v1 = false

    if a1 == "doubles" then
        v1 = not a2
    end

    return v1
end

function u0.eventsFor(a1, a2) -- Line: 32; upvalues: u0 (val); types: a1: string?
    if a1 == "test" then
        return u0.EVENTS
    end

    return a2
end

function u0.forgeMultiplier(a1) -- Line: 40; upvalues: u0 (val); types: a1: boolean?
    if a1 then
        return u0.FORGE_MULT
    end

    return 1
end

return table.freeze(u0)