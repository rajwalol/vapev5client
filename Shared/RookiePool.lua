-- Script path: game:GetService("ReplicatedStorage").Shared.RookiePool
-- Decompile time: 2.48 ms

local u0 = {KEY = "mm_rookie_pool", FLAG = "ab-mm-rookie-pool", CONTROL = "control", GLOBAL = "global"}

function u0.isRookie(a1, a2) -- Line: 23; types: a1: number, a2: number
    return a1 < a2
end

function u0.route(a1, a2) -- Line: 28; upvalues: u0 (val); types: a1: table, a2: number
    local v1 = {}
    local v2 = #a1 > 0

    for i, j in a1 do
        if not u0.isRookie(j.games, a2) then
            v2 = false
        else
            table.insert(v1, i)

            if j.arm ~= u0.CONTROL then
                v2 = false
            end
        end
    end

    return if not v2 then "global" else "rookie", v1
end

function u0.armOf(a1, a2) -- Line: 45; upvalues: u0 (val); types: a1: table, a2: number
    for i, j in a1 do
        if u0.isRookie(j.games, a2) then
            return j.arm
        end
    end

    return "none"
end

return table.freeze(u0)