-- Script path: game:GetService("ReplicatedStorage").Shared.HitAssist
-- Decompile time: 7.68 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local v1 = {KEY = "h1_hit_assist"}
local aimAssist = (require(ReplicatedStorage.Shared.Config)).combat.aimAssist

local function merged(a1, a2) -- Line: 24
    if type(a2) ~= "table" then
        return a1
    end

    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = j
    end

    return v1
end

local u14 = {}

function v1.tuning(a1, a2) -- Line: 37; upvalues: u14 (val), aimAssist (val); types: a1: string, a2: string
    local v1
    local v2 = ("%*/%*"):format(a1, a2)
    local v3 = u14[v2]

    if v3 then
        return v3
    end

    local u13 = aimAssist.arms[a1]

    if not u13 then
        u13 = {}
    end

    local function part(a1) -- Line: 44; upvalues: u13 (val), a2 (val); types: a1: string
        local v1 = u13[a1]

        if type(v1) == "table" then
            return v1[a2]
        end

        return nil
    end

    local mouse = aimAssist.magnet[a2] or aimAssist.magnet.mouse
    local v4 = {}
    local swing = u13.swing
    local v5 = (if type(swing) ~= "table" then nil else swing[a2])
        or aimAssist.swing[a2] or 0
    v4.swing = v5
    local magnet = u13.magnet
    local v6 = if type(magnet) ~= "table" then nil else magnet[a2]

    if type(v6) == "table" then
        v1 = table.clone(mouse)

        for i, j in v6 do
            v1[i] = j
        end

        v5 = v1
    else
        v5 = mouse
    end

    v4.magnet = v5
    local held = aimAssist.held
    local held_2 = u13.held
    v1 = if type(held_2) ~= "table" then nil else held_2[a2]

    if type(v1) == "table" then
        local v7 = table.clone(held)

        for k, n in v1 do
            v7[k] = n
        end

        v5 = v7
    else
        v5 = held
    end

    v4.held = v5
    local friction = u13.friction
    v4.friction = (if type(friction) ~= "table" then nil else friction[a2])
        or aimAssist.friction[a2] or 1
    u14[v2] = v4

    return v4
end

return v1