-- Script path: game:GetService("ReplicatedStorage").Shared.Bridging
-- Decompile time: 29.40 ms

local Grid = require(script.Parent.Grid)
local u5 = {
    MAX_LOOK_UP = 0.5,
    MIN_FLAT = 0.1,
    AHEAD = 3,
    PILLAR_LOOK = -0.96,
    PILLAR_HOLD_LOOK = -0.9,
    DIAGONAL = 22.5,
    DIAGONAL_SLACK = 7.5,
}
local u13 = {}
u13[1] = (Vector3.new(1, 0, 0))
u13[2] = (Vector3.new(-1, -0, -0))
u13[3] = (Vector3.new(0, 0, 1))
u13[4] = (Vector3.new(-0, -0, -1))

function u5.ownRow(a1, a2) -- Line: 40; upvalues: Grid (val), u5 (val); types: a1: vector, a2: vector
    local v1 = Grid.toCell(a2)
    local v2 = u5.AHEAD + 1
    local v3 = false

    if a1.Y <= u5.layer(a2) then
        v3 = false

        if math.abs(a1.X - v1.X) <= v2 then
            v3 = math.abs(a1.Z - v1.Z) <= v2
        end
    end

    return v3
end

function u5.forward(a1) -- Line: 49; upvalues: u5 (val); types: a1: vector
    local Magnitude = a1.Magnitude

    if Magnitude < 1e-06 then
        return nil
    end

    local v1 = a1.X / Magnitude
    local v2 = a1.Z / Magnitude

    if (math.sqrt(v1 * v1 + v2 * v2)) < u5.MIN_FLAT then
        return nil
    end

    local v3 = math.abs(v1)

    if math.abs(v2) <= v3 then
        return (Vector3.new(math.sign(v1), 0, 0))
    end

    return (Vector3.new(0, 0, (math.sign(v2))))
end

function u5.straight(a1) -- Line: 65; types: a1: vector
    local v1 = true

    if a1.X ~= 0 then
        v1 = a1.Z == 0
    end

    return v1
end

function u5.heading(a1, a2) -- Line: 72; upvalues: u5 (val); types: a1: vector, a2: vector?
    local Magnitude = a1.Magnitude

    if Magnitude < 1e-06 then
        return nil
    end

    local v1 = a1.X / Magnitude
    local v2 = a1.Z / Magnitude
    local v3 = math.sqrt(v1 * v1 + v2 * v2)

    if v3 < u5.MIN_FLAT then
        return nil
    end

    v1 = v1 / v3
    v2 = v2 / v3
    local v4 = math.abs(v1)
    local v5 = math.abs(v2)
    v3 = if not (v5 <= v4) then
        Vector3.new(0, 0, (math.sign(v2)))
    else
        Vector3.new(math.sign(v1), 0, 0)
    local v6 = math.deg((math.atan2(math.min(v4, v5), (math.max(v4, v5)))))
    local DIAGONAL = u5.DIAGONAL

    if not a2 or not u5.straight(a2) then
        if a2 then
            DIAGONAL = DIAGONAL - u5.DIAGONAL_SLACK
        end
    elseif a2 == v3 then
        DIAGONAL = DIAGONAL + u5.DIAGONAL_SLACK
    end

    if v6 < DIAGONAL then
        return v3
    end

    return (Vector3.new(v1, 0, v2))
end

function u5.trace(a1, a2, a3, a4)
    -- Line: 103
    -- upvalues: Grid (val)
    -- types: a1: vector, a2: vector, a3: number, a4: number
    local v1, v2
    local v3 = a1.X / Grid.SIZE
    local v4 = a1.Z / Grid.SIZE
    local v5 = math.floor(v3 + 0.5)
    local v6 = math.floor(v4 + 0.5)
    local X = a2.X
    local Z = a2.Z
    local v7 = math.sign(X)
    local v8 = math.sign(Z)
    local v9 = if v7 == 0 then (1 / 0) else (v5 + v7 * 0.5 - v3) / X
    v3 = if v8 == 0 then (1 / 0) else (v6 + v8 * 0.5 - v4) / Z
    v4 = if v7 == 0 then (1 / 0) else 1 / math.abs(X)
    local v10 = if v8 == 0 then (1 / 0) else 1 / math.abs(Z)
    local v11 = math.abs(X)
    local v12 = math.abs(Z) <= v11
    local v13 = {}

    while true do
        v2 = true

        if not (v9 < v3) then
            v2 = false

            if v9 == v3 then
                v2 = v12
            end
        end

        if v14 <= (if not v2 then v3 else v9) then
            break
        end

        if not v2 then
            v6 = v6 + v8
            v3 = v3 + v10
            v1 = Vector3.new(0, 0, v8)
        else
            v5 = v5 + v7
            v9 = v9 + v4
            v1 = Vector3.new(v7, 0, 0)
        end

        table.insert(
            v13,
            {cell = Vector3.new(v5, v15, v6), face = v1}
        )
    end

    return v13
end

function u5.edgeFaces(a1, a2) -- Line: 136; upvalues: Grid (val); types: a1: vector, a2: vector
    local v1 = a1.X / Grid.SIZE
    local v2 = a1.Z / Grid.SIZE
    local v3 = math.floor(v1 + 0.5)
    local v4 = math.floor(v2 + 0.5)
    local v5 = math.sign(a2.X)
    local v6 = math.sign(a2.Z)
    local v7 = Vector3.new(v5, 0, 0)
    local v8 = Vector3.new(0, 0, v6)

    if (v1 - (v3 - v5 * 0.5)) / math.abs(a2.X)
        <= (v2 - (v4 - v6 * 0.5)) / math.abs(a2.Z) then
        return {v7, v8, -v8, -v7}
    end

    return {v8, v7, -v7, -v8}
end

function u5.layer(a1) -- Line: 151; upvalues: Grid (val); types: a1: vector
    return Grid.toCell(a1 - Vector3.new(0, Grid.SIZE / 2, 0)).Y
end

function u5.pillaring(a1, a2) -- Line: 158; upvalues: u5 (val); types: a1: vector, a2: number?
    if a1.Magnitude < 1e-06 then
        return false
    end

    if a2 == 1 then
        return a1.Unit.Y <= u5.PILLAR_HOLD_LOOK
    end

    local v1 = false

    if a2 == nil then
        v1 = a1.Unit.Y <= u5.PILLAR_LOOK
    end

    return v1
end

function u5.target(a1, a2, a3, a4, a5)
    -- Line: 180
    -- upvalues: u5 (val), u13 (val), Grid (val)
    -- types: a1: vector, a2: vector, a3: function, a4: number?, a5: vector?
    if not (a2.Magnitude < 1e-06) and not (u5.MAX_LOOK_UP < a2.Unit.Y) then
        local AHEAD, X_2, Z_2, v1, v2, v3
        local v4 = u5.pillaring(a2, a4)
        local v5 = u5.heading(a2, a5)

        if not v5 and not v4 then
            return nil, nil
        end

        local v6 = false

        if v5 ~= nil then
            v6 = not u5.straight(v5)
        end

        local v7 = u13

        if not v5 then
            if v5 then
                v3 = Vector3.new(v5.Z, 0, v5.X)
                v7 = {v5, v3, -v3, -v5}
            end
        elseif v6 then
            v7 = u5.edgeFaces(a1, v5)
        elseif v5 then
            v3 = Vector3.new(v5.Z, 0, v5.X)
            v7 = {v5, v3, -v3, -v5}
        end

        v3 = Grid.toCell(a1)
        local v8 = u5.layer(a1)
        local v9 = v8 - 1
        local v10, v11 = a3, a1

        for i = v8, v9, -1 do
            X_2 = v3.X
            Z_2 = v3.Z
            v1 = Vector3.new(X_2, i, Z_2)

            if v10(v1) then
                if v4 then
                    return v1 + Vector3.new(0, 1, 0), (Vector3.new(0, 1, 0))
                end

                if v6 then
                    for m, i5 in u5.trace(v11, v5, i, u5.AHEAD) do
                        if not v10(i5.cell) then
                            return i5.cell, i5.face
                        end
                    end

                    return nil, nil
                end

                AHEAD = u5.AHEAD

                for n = 1, AHEAD do
                    v2 = v1 + v5 * n

                    if not v10(v2) then
                        return v2, v5
                    end
                end

                return nil, nil
            end

            if v4 and v10(v1 - Vector3.new(0, 1, 0)) then
                return v1, (Vector3.new(0, 1, 0))
            end

            for j, k in v7 do
                if v10(v1 - k) then
                    return v1, k
                end
            end
        end

        return nil, nil
    end

    return nil, nil
end

return table.freeze(u5)