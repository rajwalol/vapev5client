-- Script path: game:GetService("ReplicatedStorage").Shared.FastPace
-- Decompile time: 3.78 ms

local u0 = {KEY = "fast_pace", FLAG = "ab-fast-pace"}
u0.EVENTS = table.freeze({
    table.freeze({at = 150, id = "diamond2"}),
    table.freeze({at = 240, id = "emerald2"}),
    table.freeze({at = 300, id = "diamond3"}),
    table.freeze({at = 360, id = "emerald3"}),
    table.freeze({at = 420, id = "bedgone"}),
    table.freeze({at = 510, id = "suddendeath"}),
    (table.freeze({at = 600, id = "gameend"})),
})
u0.FORGE_BOOST_AT = 120
u0.FORGE_MULT = 1.25

function u0.shouldExpose(a1, a2) -- Line: 29; types: a1: string, a2: boolean?
    if a2 == true then
        return false
    end

    if a1 ~= "" and a1 ~= "tutorial" and a1 ~= "pvp" and a1 ~= "practice" then
        return true
    end

    return false
end

function u0.eventsFor(a1, a2) -- Line: 40; upvalues: u0 (val); types: a1: string?
    if a1 == "test" then
        return u0.EVENTS
    end

    return a2
end

function u0.forgeMultiplier(a1, a2) -- Line: 48; upvalues: u0 (val); types: a1: string?, a2: number
    if a1 == "test" and u0.FORGE_BOOST_AT <= a2 then
        return u0.FORGE_MULT
    end

    return 1
end

return table.freeze(u0)