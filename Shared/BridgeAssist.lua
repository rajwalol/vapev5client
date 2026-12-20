-- Script path: game:GetService("ReplicatedStorage").Shared.BridgeAssist
-- Decompile time: 17.83 ms

local Bridging = require(script.Parent.Bridging)
local Grid = require(script.Parent.Grid)
local u10 = {KEY = "t2_bridge_assist", MAX_LOOK_UP = 0.5, MIN_FLAT = 0.1}

function u10.active(a1, a2) -- Line: 20; types: a1: boolean, a2: string?
    local v1 = false

    if a1 == true then
        v1 = a2 == "test"
    end

    return v1
end

function u10.cardinal(a1) -- Line: 26; upvalues: u10 (val); types: a1: vector
    local Magnitude = a1.Magnitude

    if Magnitude < 1e-06 then
        return nil
    end

    local v1 = a1.X / Magnitude
    local v2 = a1.Z / Magnitude

    if (math.sqrt(v1 * v1 + v2 * v2)) < u10.MIN_FLAT then
        return nil
    end

    local v3 = math.abs(v1)

    if math.abs(v2) <= v3 then
        return (Vector3.new(math.sign(v1), 0, 0))
    end

    return (Vector3.new(0, 0, (math.sign(v2))))
end

function u10.target(a1, a2, a3, a4, a5, a6)
    -- Line: 50
    -- upvalues: u10 (val), Bridging (val)
    -- types: a1: vector, a2: vector, a3: function, a4: function?, a5: vector?, a6: vector?
    if not (a2.Magnitude < 1e-06) and not (u10.MAX_LOOK_UP < a2.Unit.Y) then
        local v1, v2, v3, v4, v5
        local v6 = Bridging.heading(a2, a6)

        if not v6 then
            return nil, nil
        end

        if not Bridging.straight(v6) then
            return u10.angled(
                a1,
                v6,
                a3,
                function(a1) -- Line: 65; upvalues: a3 (val), a4 (val); types: a1: vector
                    local v1 = not a3(a1)

                    if v1 then
                        local v2 = false

                        if a4 ~= nil then
                            v2 = a4(a1)
                        end

                        v1 = not v2
                    end

                    return v1
                end,
                a5
            )
        end

        if a3(a1) then
            v4 = a1 + v6
            v5 = not a3(v4)

            if v5 then
                v1 = false

                if a4 ~= nil then
                    v1 = a4(v4)
                end

                v5 = not v1
            end

            if v5 then
                return v4, v6
            end

            return nil, nil
        end

        v4 = Vector3.new(v6.Z, 0, v6.X)
        v5 = {v6, v4, -v4, -v6}
        v1 = nil
        local v7 = nil

        for i, j in v5, v1, v7 do
            if a3(a1 - j) then
                v2 = not a3(a1)

                if v2 then
                    v3 = false

                    if a4 ~= nil then
                        v3 = a4(a1)
                    end

                    v2 = not v3
                end

                if v2 then
                    return a1, j
                end

                return nil, nil
            end
        end

        v4 = a1 - Vector3.new(0, 1, 0)

        if a3(v4) then
            v5 = v4 + v6
            v1 = not a3(v5)

            if v1 then
                v7 = false

                if a4 ~= nil then
                    v7 = a4(v5)
                end

                v1 = not v7
            end

            if v1 then
                return v5, v6
            end

            return nil, nil
        end

        if a3(v4 - v6) then
            v5 = not a3(v4)

            if v5 then
                v1 = false

                if a4 ~= nil then
                    v1 = a4(v4)
                end

                v5 = not v1
            end

            if v5 then
                return v4, v6
            end
        end

        return nil, nil
    end

    return nil, nil
end

function u10.angled(a1, a2, a3, a4, a5)
    -- Line: 113
    -- upvalues: Grid (val), Bridging (val)
    -- types: a1: vector, a2: vector, a3: function, a4: function, a5: vector?
    local X, Z, v1
    local v2 = a5 or (Grid.toWorld(a1)) + Vector3.new(0, Grid.SIZE / 2, 0)
    local Y = a1.Y
    local v3 = a1.Y - 1
    local v4, v5, v6 = a1, a3, a2

    for i = Y, v3, -1 do
        X = v4.X
        Z = v4.Z
        v1 = Vector3.new(X, i, Z)

        if v5(v1) then
            for n, m in Bridging.trace(v2, v6, i, 1.5) do
                if not v5(m.cell) then
                    if v7(m.cell) then
                        return m.cell, m.face
                    end

                    return nil, nil
                end
            end

            return nil, nil
        end

        for j, k in Bridging.edgeFaces(v2, v6) do
            if v5(v1 - k) then
                if v7(v1) then
                    return v1, k
                end

                return nil, nil
            end
        end
    end

    return nil, nil
end

return table.freeze(u10)