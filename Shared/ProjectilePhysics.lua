-- Script path: game:GetService("ReplicatedStorage").Shared.ProjectilePhysics
-- Decompile time: 16.02 ms

local Grid = require(script.Parent.Grid)
local u5 = {}
local SIZE = Grid.SIZE
u5.TICK = 0.05
u5.SPEED = SIZE * 20
u5.ACCEL = SIZE * 20 * 20
u5.ARROW = table.freeze({drag = 0.99, waterDrag = 0.6, gravity = 0.05 * u5.ACCEL})
u5.THROWABLE = table.freeze({drag = 0.99, waterDrag = 0.8, gravity = 0.03 * u5.ACCEL})
u5.BOW_SPEED = 3 * u5.SPEED
u5.THROW_SPEED = 1.5 * u5.SPEED
u5.HIT_GROW = 0.3 * SIZE
u5.OWNER_TICKS = 5
u5.INACCURACY = 0.0075

function u5.launch(a1, a2, a3, a4, a5, a6)
    -- Line: 73
    -- upvalues: SIZE (val), u5 (val)
    -- types: a1: vector, a2: vector, a3: number, a4: userdata?, a5: vector?, a6: boolean?
    local Unit
    local v1 = Vector3.new((if not (1e-06 < a2.Magnitude) then Vector3.new(0, 0, -1) else a2.Unit).X, 0, Unit.Z)

    if v1.Magnitude < 0.001 and a5 then
        v1 = Vector3.new(a5.X, 0, a5.Z)
    end

    v1 = a1
        + (if not (0.001 < v1.Magnitude) then
            Vector3.new(0, 0, 0)
        else
            Vector3.new(-v1.Z, 0, v1.X).Unit)
            * (0.16 * SIZE)
        - Vector3.new(0, 0.1 * SIZE, 0)

    if a4 then
        local function wobble() -- Line: 90; upvalues: a4 (val), a6 (val), u5 (upval)
            local v1 = (math.sqrt((math.log(1 - (a4:NextNumber()))) * -2))
                * math.cos(6.283185307179586 * (a4:NextNumber()))

            if a6 and (a4:NextNumber()) < 0.5 then
                v1 = -v1
            end

            return v1 * u5.INACCURACY
        end

        Unit = Unit + Vector3.new(wobble(), wobble(), (wobble()))
    end

    return v1, Unit * a3
end

function u5.move(a1) -- Line: 104; upvalues: u5 (val); types: a1: vector
    return a1 * u5.TICK
end

function u5.slow(a1, a2, a3) -- Line: 109; upvalues: u5 (val); types: a1: vector, a2: table, a3: boolean
    local waterDrag = if not a3 then a2.drag else a2.waterDrag
    return a1 * waterDrag - Vector3.new(0, a2.gravity * u5.TICK, 0)
end

function u5.tick(a1, a2, a3, a4)
    -- Line: 115
    -- upvalues: u5 (val)
    -- types: a1: vector, a2: vector, a3: table, a4: boolean
    return a1 + u5.move(a2), u5.slow(a2, a3, a4)
end

function u5.grow(a1, a2) -- Line: 127; types: a1: table, a2: number
    local v1 = Vector3.new(1, 1, 1) * a2
    return {min = a1.min - v1, max = a1.max + v1}
end

function u5.intercept(a1, a2, a3) -- Line: 134; types: a1: vector, a2: vector, a3: table
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = (-1 / 0)
    local v9 = (1 / 0)
    local v10 = {"X", "Y", "Z"}
    local v11 = nil
    local v12 = nil
    local v13, v14, v15 = a1, a2, a3

    for i, j in v10, v11, v12 do
        v1 = v13[j]
        v2 = v14[j]
        v3 = v15.min[j]
        v4 = v15.max[j]

        if (math.abs(v2)) < 1e-09 then
            if not (v1 < v3) and not (v4 < v1) then
                continue
            end

            return nil
        end

        v5 = (v3 - v1) / v2
        v6 = (v4 - v1) / v2

        if v6 < v5 then
            v7 = v6
            v6 = v5
            v5 = v7
        end

        v8 = math.max(v8, v5)
        v9 = math.min(v9, v6)

        if v9 < v8 then
            return nil
        end
    end

    if not (v9 < 0) and not (v8 > 1) then
        if not (v8 < 0) then
            return v8
        end

        if v9 <= 1 then
            return v9
        end

        return nil
    end

    return nil
end

return table.freeze(u5)