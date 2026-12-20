-- Script path: game:GetService("ReplicatedStorage").Shared.StarterBridge
-- Decompile time: 21.68 ms

local v1 = {}

local function flatDist(a1, a2) -- Line: 16; types: a1: vector, a2: vector
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z

    return (math.sqrt(v1 * v1 + v2 * v2))
end

local function surfaceY(a1, a2) -- Line: 23; types: a1: vector, a2: function
    local v1 = math.round(a1.X)
    local v2 = math.round(a1.Z)
    local v3 = math.round(a1.Y)

    for i = 0, 6 do
        if a2((Vector3.new(v1, v3 - i, v2))) then
            return v3 - i
        end
    end

    return v3 - 1
end

local function isProtected(a1, a2) -- Line: 35; types: a1: vector, a2: table
    local cell, v1, v2

    for i, j in a2 do
        cell = j.cell
        v2 = a1.X - cell.X
        v1 = a1.Z - cell.Z

        if math.sqrt(v2 * v2 + v1 * v1) <= j.radius then
            return true
        end
    end

    return false
end

function v1.nearestTarget(a1, a2) -- Line: 45; types: a1: vector, a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = (1 / 0)

    for i, j in a2 do
        v1 = a1.X - j.X
        v2 = a1.Z - j.Z
        v3 = math.sqrt(v1 * v1 + v2 * v2)

        if v3 < v5 and v3 > 4 then
            v4 = j
            v5 = v3
        end
    end

    return v4
end

function v1.cells(a1, a2, a3, a4, a5)
    -- Line: 60
    -- upvalues: surfaceY (val)
    -- types: a1: vector, a2: vector, a3: function, a4: table?, a5: number?
    local v1 = math.max(1, a5 or 2)
    local u482 = a4

    if not u482 then
        u482 = {}
    end

    local v2 = surfaceY(a1, a3)
    local v3 = surfaceY(a2, a3)
    local v4 = math.round(a1.X)
    local v5 = math.round(a1.Z)
    local v6 = math.round(a2.X)
    local v7 = math.round(a2.Z)
    local v8 = v6 - v4
    local v9 = v7 - v5
    v7 = math.max(math.abs(v8), (math.abs(v9)))

    if not (v7 < 4) and not (v7 > 80) then
        local v10, v11, v12, v13
        local v14 = math.abs(v8)
        local v15 = if not (math.abs(v9) <= v14) then 1 else 0
        v14 = math.abs(v8)
        local v16 = if not (math.abs(v9) <= v14) then 0 else 1
        v6 = {}

        for i = 0, v7 do
            v10 = i / v7
            v11 = math.round(v4 + v8 * v10)
            v12 = math.round(v5 + v9 * v10)
            v13 = math.round(v2 + (v3 - v2) * v10)
            v10 = false

            for j = -2, 2 do
                if a3((Vector3.new(v11, v13 + j, v12))) then
                    v10 = true
                    break
                end
            end

            table.insert(
                v6,
                {x = v11, y = v13, z = v12, air = not v10}
            )
        end

        v9 = nil
        v8 = nil
        v14 = v6
        local v17 = nil
        local v18 = nil

        for k, n in v14, v17, v18 do
            if n.air then
                if not v9 then
                    v9 = k
                end

                v8 = k
            end
        end

        if v9 and v8 then
            local cell, cell_2, v19, v20, v21
            v7 = math.max(1, v9 - 1)
            v14 = math.min(#v6, v8 + 1)
            local u449 = {}
            local u442 = {}

            local function add(a1)
                -- Line: 119
                -- upvalues: u449 (val), a3 (val), u482 (val), u442 (val)
                -- types: a1: vector
                local v1 = ("%*,%*,%*"):format(a1.X, a1.Y, a1.Z)

                if not u449[v1] and not a3(a1) then
                    local cell, v2, v3

                    for i, j in u482 do
                        cell = j.cell
                        v2 = a1.X - cell.X
                        v3 = a1.Z - cell.Z

                        if math.sqrt(v2 * v2 + v3 * v3) <= j.radius then
                            if true then
                                return
                            end

                            u449[v1] = true
                            table.insert(u442, a1)

                            return
                        end
                    end

                    if true then
                        u449[v1] = true
                        table.insert(u442, a1)
                    end
                end
            end

            v14 = v14

            for m = v7, v14 do
                v3 = v6[m]
                v10 = v1 - 1

                for i5 = 0, v10 do
                    v13 = Vector3.new(v3.x + v15 * i5, v3.y, v3.z + v16 * i5)
                    v2 = ("%*,%*,%*"):format(v13.X, v13.Y, v13.Z)

                    if not u449[v2] and not a3(v13) then
                        for i6, i7 in u482 do
                            cell = i7.cell
                            v20 = v13.X - cell.X
                            v21 = v13.Z - cell.Z

                            if math.sqrt(v20 * v20 + v21 * v21) <= i7.radius then
                                if false then
                                    u449[v2] = true
                                    table.insert(u442, v13)
                                end

                                break
                            end
                        end

                        if true then
                            u449[v2] = true
                            table.insert(u442, v13)
                        end
                    end
                end

                if v7 < m then
                    v10 = v6[m - 1]

                    if v10.x ~= v3.x and v10.z ~= v3.z then
                        v11 = Vector3.new(v3.x, v3.y, v10.z)
                        v12 = ("%*,%*,%*"):format(v11.X, v11.Y, v11.Z)

                        if not u449[v12] and not a3(v11) then
                            for i8, i9 in u482 do
                                cell_2 = i9.cell
                                v19 = v11.X - cell_2.X
                                v20 = v11.Z - cell_2.Z

                                if math.sqrt(v19 * v19 + v20 * v20) <= i9.radius then
                                    if false then
                                        u449[v12] = true
                                        table.insert(u442, v11)
                                    end

                                    break
                                end
                            end

                            if true then
                                u449[v12] = true
                                table.insert(u442, v11)
                            end
                        end
                    end
                end
            end

            return u442
        end

        return {}
    end

    return {}
end

return v1