-- Script path: game:GetService("ReplicatedStorage").Shared.MapTrim
-- Decompile time: 26.16 ms

local u0 = {}

local function cellKey(a1, a2, a3) -- Line: 33; types: a1: number, a2: number, a3: number
    return (("%*,%*,%*"):format(a1, a2, a3))
end

function u0.inFootprint(a1, a2, a3) -- Line: 38; types: a1: number, a2: number, a3: table
    local v1 = false

    if a3.minX <= a1 then
        v1 = false

        if a1 <= a3.maxX then
            v1 = false

            if a3.minZ <= a2 then
                v1 = a2 <= a3.maxZ
            end
        end
    end

    return v1
end

function u0.boxInFootprint(a1, a2, a3, a4, a5)
    -- Line: 43
    -- types: a1: number, a2: number, a3: number, a4: number, a5: table
    local v1 = a1 + a2 - 1
    local v2 = a3 + a4 - 1
    local v3 = false

    if a5.minX <= v1 then
        v3 = false

        if a1 <= a5.maxX then
            v3 = false

            if a5.minZ <= v2 then
                v3 = a3 <= a5.maxZ
            end
        end
    end

    return v3
end

function u0.inAnyFootprint(a1, a2, a3) -- Line: 50; upvalues: u0 (val); types: a1: number, a2: number, a3: table
    for i, j in a3 do
        if u0.inFootprint(a1, a2, j) then
            return true
        end
    end

    return false
end

function u0.boxInAnyFootprint(a1, a2, a3, a4, a5)
    -- Line: 60
    -- upvalues: u0 (val)
    -- types: a1: number, a2: number, a3: number, a4: number, a5: table
    for i, j in a5 do
        if u0.boxInFootprint(a1, a2, a3, a4, j) then
            return true
        end
    end

    return false
end

function u0.removedFootprints(a1, a2, a3, a4)
    -- Line: 81
    -- upvalues: u0 (val)
    -- types: a1: table, a2: table, a3: table, a4: table?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
    local u369 = {}
    local v14 = nil
    local v15 = nil
    local v16, v17, v18 = a2, a3, a4

    for i, j in a1, v14, v15 do
        v1 = j.sx - 1

        for k = 0, v1 do
            v2 = j.minX + k
            v3 = j.sy - 1

            for n = 0, v3 do
                v6 = j.minY + n
                v7 = j.sz - 1

                for m = 0, v7 do
                    v10 = j.minZ + m
                    u369[(("%*,%*,%*"):format(v2, v6, v10))] = {v2, v6, v10}
                end
            end
        end
    end

    local function findSeed(a1) -- Line: 101; upvalues: u369 (val); types: a1: table
        local v1, v2, v3, v4
        local v5 = {a1.spawn}

        if a1.center then
            table.insert(v5, a1.center)
        end

        if a1.bed and a1.bed[1] then
            table.insert(v5, a1.bed[1])
        end

        local v6 = nil
        local v7 = nil

        for i, j in v5, v6, v7 do
            v2 = j[1]
            v3 = j[2]
            v4 = j[3]

            for k = 0, -6, -1 do
                v1 = u369[("%*,%*,%*"):format(v2, v3 + k, v4)]

                if v1 then
                    return v1
                end
            end
        end

        return nil
    end

    v14 = {}

    for i5, i6 in v16 do
        if v17[i5] then
            table.insert(v14, i6.spawn)

            if i6.bed and i6.bed[1] then
                table.insert(v14, i6.bed[1])
            end
        end
    end

    if v18 then
        for i7, i8 in v18 do
            table.insert(v14, i8)
        end
    end

    v15 = {}
    local v19 = nil
    v1 = nil

    for i9, i10 in v16, v19, v1 do
        if not v17[i9] then
            v2 = findSeed(i10)

            if v2 then
                v3 = {}
                v5 = v2[1]
                v6 = v2[2]
                v7 = v2[3]
                v3[("%*,%*,%*"):format(v5, v6, v7)] = true
                v4 = {v2}
                v5 = 1
                v6 = v2[1]
                v7 = v2[1]
                v8 = v2[3]
                v9 = v2[3]

                while v5 <= #v4 do
                    v2 = v4[v5]
                    v5 = v5 + 1
                    v10 = v2[1]
                    v11 = v2[2]
                    v12 = v2[3]

                    if v10 < v6 then
                        v6 = v10
                    elseif v7 < v10 then
                        v7 = v10
                    end

                    if v12 < v8 then
                        v8 = v12
                    elseif v9 < v12 then
                        v9 = v12
                    end

                    for i11 = -1, 1 do
                        for i12 = -1, 1 do
                            for i13 = -1, 1 do
                                if i11 ~= 0 or i12 ~= 0 or i13 ~= 0 then
                                    v2 = ("%*,%*,%*"):format(v10 + i11, v11 + i12, v12 + i13)

                                    if not v3[v2] then
                                        v13 = u369[v2]

                                        if v13 then
                                            v3[v2] = true
                                            table.insert(v4, v13)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                v5 = {minX = v6, maxX = v7, minZ = v8, maxZ = v9}
                v9 = false

                for i14, i15 in v14 do
                    if u0.inFootprint(i15[1], i15[3], v5) then
                        v9 = true
                        break
                    end
                end

                if not v9 then
                    table.insert(v15, v5)
                end
            end
        end
    end

    return v15
end

return table.freeze(u0)