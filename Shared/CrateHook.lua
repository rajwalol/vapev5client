-- Script path: game:GetService("ReplicatedStorage").Shared.CrateHook
-- Decompile time: 3.82 ms

local Progress = require(script.Parent.Progress)
local u5 = {KEY = "crate_hook"}

function u5.unopenedCount(a1) -- Line: 14; upvalues: Progress (val)
    local v1

    if type(a1) ~= "table" then
        return 0
    end

    local crates = a1.crates

    if type(crates) ~= "table" then
        return 0
    end

    local wins_2 = if type(crates.wins) ~= "number" then 0 else crates.wins
    local claimed_2 = if type(crates.claimed) ~= "table" then {} else crates.claimed
    local bonus_2 = if type(crates.bonus) ~= "table" then {} else crates.bonus
    local v2 = 0
    local v3 = nil
    local v4 = nil

    for i, j in Progress.CRATES, v3, v4 do
        if j.wins <= wins_2 and not claimed_2[j.id] then
            v2 = v2 + 1
        end

        v1 = bonus_2[j.id]

        if type(v1) == "number" and v1 > 0 then
            v2 = v2 + math.floor(v1)
        end
    end

    return v2
end

function u5.shouldExpose(a1, a2) -- Line: 39; types: a1: boolean, a2: number
    local v1 = false

    if a1 == true then
        v1 = a2 > 0
    end

    return v1
end

function u5.shouldShow(a1, a2, a3) -- Line: 44; upvalues: u5 (val); types: a1: string?, a2: boolean, a3: number
    local v1 = false

    if a1 == "test" then
        v1 = u5.shouldExpose(a2, a3)
    end

    return v1
end

return u5