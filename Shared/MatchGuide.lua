-- Script path: game:GetService("ReplicatedStorage").Shared.MatchGuide
-- Decompile time: 16.92 ms

local u0 = {KEY = "g1_match_guide", STEP_COUNT = 4, DONE = 5, HOLD = 2.6}
u0.STEPS = table.freeze({
    table.freeze({id = "forge", text = "Stand on your forge to collect iron", pointer = "FORGE"}),
    table.freeze({id = "wool", text = "Buy wool at the Item Shop", pointer = "SHOP"}),
    table.freeze({id = "bridge", text = "Bridge to another island", pointer = "BRIDGE"}),
    (table.freeze({id = "bed", text = "Break an enemy bed", pointer = "BED"})),
})
u0.DONE_TEXT = "All done! Now go win the match"
u0.NO_BEDS_TEXT = "No enemy beds left: go win the match"

function u0.newState() -- Line: 51
    return {step = 1}
end

function u0.highestDone(a1) -- Line: 56; types: a1: table
    if a1.bed then
        return 4
    end

    if a1.otherIsland then
        return 3
    end

    if a1.wool then
        return 2
    end

    if a1.iron then
        return 1
    end

    return 0
end

function u0.advance(a1, a2) -- Line: 71; upvalues: u0 (val); types: a1: table, a2: table
    local v1 = {}

    if a1.ended then
        return a1, v1
    end

    local v2 = math.max(a1.step, (u0.highestDone(a2)) + 1)

    for i = a1.step + 1, (math.min(v2, u0.DONE)) do
        table.insert(v1, i)
    end

    if u0.DONE <= v2 then
        return {ended = "done", step = u0.DONE}, v1
    end

    if a2.enemyBeds ~= nil and a2.enemyBeds <= 0 then
        return {ended = "no_beds", step = v2}, v1
    end

    if v2 == a1.step then
        return a1, v1
    end

    return {step = v2}, v1
end

function u0.chip(a1) -- Line: 93; upvalues: u0 (val); types: a1: number
    return (("%*/%*"):format(math.clamp(a1, 1, u0.STEP_COUNT), u0.STEP_COUNT))
end

function u0.text(a1, a2) -- Line: 96; upvalues: u0 (val); types: a1: number, a2: string?
    if a2 == "no_beds" then
        return u0.NO_BEDS_TEXT
    end

    if a2 == "done" then
        return u0.DONE_TEXT
    end

    local v1 = u0.STEPS[a1]

    if v1 then
        return v1.text
    end

    return u0.DONE_TEXT
end

function u0.edgePointer(a1, a2, a3) -- Line: 109; types: a1: userdata, a2: vector, a3: number
    local v1 = false

    if 0 < a2.Z then
        v1 = false

        if a3 <= a2.X then
            v1 = false

            if a2.X <= a1.X - a3 then
                v1 = false

                if a3 <= a2.Y then
                    v1 = a2.Y <= a1.Y - a3
                end
            end
        end
    end

    if v1 then
        return nil, 0
    end

    local v2 = a1.X / 2
    local v3 = a1.Y / 2
    local v4 = a2.X - v2
    local v5 = a2.Y - v3

    if a2.Z < 0 then
        v4 = -v4
        v5 = -v5
    end

    v1 = math.sqrt(v4 * v4 + v5 * v5)

    if not (v1 < 0.001) then
        v4 = v4 / v1
        v5 = v5 / v1
    else
        v4 = 0
        v5 = 1
    end

    v1 = math.max(24, v2 - a3)
    local v6 = math.max(24, v3 - a3)
    v6 = math.min(if not (0.0001 < (math.abs(v4))) then (1 / 0) else v1 / math.abs(v4), if not (0.0001 < (math.abs(v5))) then (1 / 0) else v6 / math.abs(v5))

    return (Vector2.new(v2 + v4 * v6, v3 + v5 * v6)), (math.deg((math.atan2(v4, -v5))))
end

local function flat(a1) -- Line: 138; types: a1: vector
    return (Vector3.new(a1.X, 0, a1.Z))
end

function u0.onOtherIsland(a1) -- Line: 154; types: a1: table
    if a1.grounded and a1.onMap then
        local v1
        local v2 = a1.pos - a1.home
        local Magnitude = Vector3.new(v2.X, 0, v2.Z).Magnitude

        if a1.homeRadius < Magnitude then
            return true
        end

        for i, j in a1.others do
            v1 = a1.pos - j

            if Vector3.new(v1.X, 0, v1.Z).Magnitude < Magnitude - a1.margin then
                return true
            end
        end

        return false
    end

    return false
end

function u0.nearest(a1, a2) -- Line: 171; types: a1: vector, a2: table
    local Magnitude, v1
    local v2 = nil
    local v3 = nil
    local v4 = (1 / 0)

    for i, j in a2 do
        v1 = j - a1
        Magnitude = Vector3.new(v1.X, 0, v1.Z).Magnitude

        if Magnitude < v4 then
            v2 = j
            v3 = i
            v4 = Magnitude
        end
    end

    return v2, v3
end

function u0.edgeToward(a1, a2, a3, a4, a5, a6)
    -- Line: 184
    -- types: a1: vector, a2: vector, a3: function, a4: number, a5: number, a6: number?
    local v1
    local v2 = a2 - a1
    local v3 = Vector3.new(v2.X, 0, v2.Z)

    if v3.Magnitude < 0.001 then
        return nil
    end

    local Unit = v3.Unit
    v3 = a6 or 2
    local v4 = nil
    local v5 = 0
    local v6, v7, v8 = a4, a1, a3

    for i = 0, a5 do
        v1 = v7 + Unit * (i * v6)

        if v8(v1) then
            v4 = v1
            v5 = 0
        elseif v4 then
            v5 = v5 + 1

            if v3 <= v5 then
                return v4
            end
        end
    end

    return nil
end

function u0.bridgeTarget(a1, a2, a3, a4, a5)
    -- Line: 217
    -- types: a1: vector, a2: vector, a3: vector?, a4: vector, a5: number
    if not a3 then
        return a4
    end

    local v1 = a4 - a2
    local v2 = Vector3.new(v1.X, 0, v1.Z)

    if v2.Magnitude < 0.001 then
        return a4
    end

    local Unit = v2.Unit
    local v3 = a1 - a2
    v2 = (Vector3.new(v3.X, 0, v3.Z)):Dot(Unit)
    v3 = a3 - a2

    if v2 < (Vector3.new(v3.X, 0, v3.Z)):Dot(Unit) - a5 then
        return a3
    end

    return a4
end

function u0.coversNudge(a1, a2) -- Line: 234; types: a1: string, a2: string?
    local v1 = true

    if a1 ~= "buy_wool" then
        v1 = true

        if a1 ~= "bridge_out" then
            v1 = false

            if a1 == "attack_enemy" then
                v1 = a2 == "ENEMY ISLAND"
            end
        end
    end

    return v1
end

return table.freeze(u0)