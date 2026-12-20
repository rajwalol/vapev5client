-- Script path: game:GetService("ReplicatedStorage").Shared.SpawnSpread
-- Decompile time: 27.00 ms

local u0 = {COUNT = 4, APART = 2, RADIUS = 3, FILL_RADIUS = 9}
local u5 = {}
u5[1] = (Vector3.new(1, 0, 0))
u5[2] = (Vector3.new(-1, 0, 0))
u5[3] = (Vector3.new(0, 0, 1))
u5[4] = (Vector3.new(0, 0, -1))

local function key(a1) -- Line: 30; types: a1: vector
    return (("%*,%*,%*"):format(a1.X, a1.Y, a1.Z))
end

local function flatDistance(a1, a2) -- Line: 34; types: a1: vector, a2: vector
    local v1 = a1.X - a2.X
    local v2 = a1.Z - a2.Z

    return (math.sqrt(v1 * v1 + v2 * v2))
end

function u0.pick(a1, a2, a3, a4, a5)
    -- Line: 41
    -- upvalues: u5 (val), u0 (val)
    -- types: a1: vector, a2: vector, a3: number, a4: function, a5: table?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19
    local v20 = {a1}

    if a3 <= 1 then
        return v20
    end

    local v21 = a5 or {}

    local function standable(a1) -- Line: 53; upvalues: a4 (val); types: a1: vector
        return not a4(a1)
            and not a4(a1 + Vector3.new(0, 1, 0))
                and a4(a1 - Vector3.new(0, 1, 0))
    end

    local v22 = {}
    local X = a1.X
    local Y = a1.Y
    v22[(("%*,%*,%*"):format(X, Y, a1.Z))] = true
    local v23 = {a1}
    local v24 = {}
    local v25 = 1
    local v26, v27 = a2, a3

    while v25 <= #v23 do
        v1 = v23[v25]
        v25 = v25 + 1
        v3 = nil
        v4 = nil

        for i, j in u5, v3, v4 do
            v6 = v1 + j
            v7 = ("%*,%*,%*"):format(v6.X, v6.Y, v6.Z)

            if not v22[v7] then
                v8 = math.max(math.abs(v6.X - a1.X), (math.abs(v6.Z - a1.Z)))

                if v8 <= u0.RADIUS then
                    v8 = not a4(v6)
                        and not a4(v6 + Vector3.new(0, 1, 0))
                            and a4(v6 - Vector3.new(0, 1, 0))

                    if v8 then
                        v22[v7] = true
                        table.insert(v23, v6)

                        v8 = true
                        v11 = nil

                        for k, n in u5, nil, v11 do
                            v14 = v6 + n

                            if not a4(v14) and not a4(v14 - Vector3.new(0, 1, 0)) then
                                v8 = false
                                break
                            end
                        end

                        if v8 and not v21[v7] then
                            v11 = v6 - Vector3.new(0, 1, 0)

                            if not v21[("%*,%*,%*"):format(v11.X, v11.Y, v11.Z)] then
                                table.insert(v24, v6)
                            end
                        end
                    end
                end
            end
        end
    end

    local u496 = Vector3.new(v26.X, 0, v26.Z)

    local function score(a1_2) -- Line: 90; upvalues: a1 (val), u496 (val); types: a1_2: vector
        local v1 = a1_2 - a1
        local v2 = v1.X * u496.X + v1.Z * u496.Z
        local v3 = a1_2.X - a1.X
        local v4 = a1_2.Z - a1.Z

        return (math.sqrt(v3 * v3 + v4 * v4)), (math.abs(v2)), v2
    end

    while #v20 < v27 do
        v22 = nil
        v1 = -1
        v2 = (1 / 0)
        v3 = (1 / 0)
        v4 = (1 / 0)
        v5 = nil
        v6 = nil

        for m, i5 in v24, v5, v6 do
            v19 = (1 / 0)
            v9 = v20
            v10 = nil
            v11 = nil

            for i6, i7 in v9, v10, v11 do
                v17 = i5.X - i7.X
                v18 = i5.Z - i7.Z
                v19 = math.min(v19, (math.sqrt(v17 * v17 + v18 * v18)))
            end

            if not (v19 < 1) then
                v21 = if not (u0.APART <= v19) then 0 else 1
                v9 = if not (u0.APART <= v1) then 0 else 1
                v13 = i5 - a1
                v14 = v13.X * u496.X + v13.Z * u496.Z
                v15 = i5.X - a1.X
                v16 = i5.Z - a1.Z
                v10 = math.sqrt(v15 * v15 + v16 * v16)
                v11 = math.abs(v14)
                v12 = v14

                if v21 ~= v9 then
                    v13 = v9 < v21
                elseif v21 ~= 0 then
                    if v10 ~= v2 then
                        v13 = v10 < v2
                    elseif v11 ~= v3 then
                        v13 = v11 < v3
                    elseif v12 == v4 then
                        v14 = false

                        if v22 ~= nil then
                            v14 = true

                            if not (i5.X < v22.X) then
                                v14 = false

                                if i5.X == v22.X then
                                    v14 = i5.Z < v22.Z
                                end
                            end
                        end

                        v13 = v14
                    else
                        v13 = v12 < v4
                    end
                elseif v19 ~= v1 then
                    v13 = v1 < v19
                elseif v10 ~= v2 then
                    v13 = v10 < v2
                elseif v11 ~= v3 then
                    v13 = v11 < v3
                elseif v12 == v4 then
                    v14 = false

                    if v22 ~= nil then
                        v14 = true

                        if not (i5.X < v22.X) then
                            v14 = false

                            if i5.X == v22.X then
                                v14 = i5.Z < v22.Z
                            end
                        end
                    end

                    v13 = v14
                else
                    v13 = v12 < v4
                end

                if v22 == nil or v13 then
                    v22 = i5
                    v1 = v19
                    v2 = v10
                    v3 = v11
                    v4 = v12
                end
            end
        end

        if not v22 then
            break
        end

        table.insert(v20, v22)
    end

    return v20
end

function u0.fill(a1, a2, a3, a4)
    -- Line: 142
    -- upvalues: u0 (val), u5 (val)
    -- types: a1: table, a2: number, a3: function, a4: table?
    local v1 = table.clone(a1)

    if #v1 ~= 0 and not (a2 <= #v1) then
        local X_3, Y_3, cell, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
        local v16 = a4 or {}

        local function standable(a1) -- Line: 153; upvalues: a3 (val); types: a1: vector
            return not a3(a1)
                and not a3(a1 + Vector3.new(0, 1, 0))
                    and a3(a1 - Vector3.new(0, 1, 0))
        end

        local function inReach(a1_2) -- Line: 156; upvalues: a1 (val), u0 (upval); types: a1_2: vector
            for i, j in a1 do
                if (math.max(math.abs(a1_2.X - j.X), (math.abs(a1_2.Z - j.Z))))
                        <= u0.FILL_RADIUS
                    and (math.abs(a1_2.Y - j.Y)) <= 2 then
                    return true
                end
            end

            return false
        end

        local v17 = {}
        local v18 = {}
        local v19 = nil

        for i, j in a1, nil, v19 do
            X_3 = j.X
            Y_3 = j.Y
            v17[(("%*,%*,%*"):format(X_3, Y_3, j.Z))] = true

            table.insert(v18, j)
        end

        local v20 = {}
        local v21 = 1

        while v21 <= #v18 do
            v19 = v18[v21]
            v21 = v21 + 1
            v2 = nil
            v3 = nil

            for k, n in u5, v2, v3 do
                v4 = {0, -1, 1}
                v5 = nil
                v6 = nil

                for m, i5 in v4, v5, v6 do
                    v7 = v19 + n + Vector3.new(0, 1, 0) * i5
                    v8 = ("%*,%*,%*"):format(v7.X, v7.Y, v7.Z)

                    if not v17[v8] and inReach(v7) then
                        v9 = not a3(v7)
                            and not a3(v7 + Vector3.new(0, 1, 0))
                                and a3(v7 - Vector3.new(0, 1, 0))

                        if v9 then
                            v17[v8] = true
                            table.insert(v18, v7)

                            v9 = true

                            for i6, i7 in u5 do
                                v13 = v7 + i7

                                if not a3(v13)
                                    and not a3(v13 - Vector3.new(0, 1, 0))
                                    and not a3(v13 - Vector3.new(0, 2, 0)) then
                                    v9 = false
                                    break
                                end
                            end

                            if not v9 or v16[v8] then
                                break
                            end

                            v11 = v7 - Vector3.new(0, 1, 0)

                            if v16[("%*,%*,%*"):format(v11.X, v11.Y, v11.Z)] then
                                break
                            end

                            v10 = (1 / 0)

                            for i8, i9 in a1 do
                                v14 = v7.X - i9.X
                                v15 = v7.Z - i9.Z
                                v10 = math.min(v10, (math.sqrt(v14 * v14 + v15 * v15)))
                            end

                            table.insert(
                                v20,
                                {cell = v7, d = v10}
                            )
                            break
                        end
                    end
                end
            end
        end

        table.sort(
            v20,
            function(a1, a2) -- Line: 209
                if a1.d ~= a2.d then
                    return a1.d < a2.d
                end

                if a1.cell.X ~= a2.cell.X then
                    return a1.cell.X < a2.cell.X
                end

                if a1.cell.Z ~= a2.cell.Z then
                    return a1.cell.Z < a2.cell.Z
                end

                return a1.cell.Y < a2.cell.Y
            end
        )

        v19 = {}
        v19[1] = u0.APART
        v19[2] = 1
        local v22 = nil
        v2 = nil

        for i10, i11 in v19, v22, v2 do
            v4 = nil
            v5 = nil

            for i12, i13 in v20, v4, v5 do
                if a2 <= #v1 then
                    return v1
                end

                cell = i13.cell
                v18 = true

                for i14, i15 in v1 do
                    v11 = cell.X - i15.X
                    v12 = cell.Z - i15.Z

                    if math.sqrt(v11 * v11 + v12 * v12) < i11 then
                        v18 = false
                        break
                    end
                end

                if v18 then
                    table.insert(v1, cell)
                end
            end
        end

        return v1
    end

    return v1
end

function u0.at(a1, a2) -- Line: 241; types: a1: table, a2: number
    return a1[(math.max(1, a2) - 1) % #a1 + 1]
end

return table.freeze(u0)