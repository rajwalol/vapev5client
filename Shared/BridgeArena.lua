-- Script path: game:GetService("ReplicatedStorage").Shared.BridgeArena
-- Decompile time: 28.83 ms

local v1 = {
    TARGET = 5,
    REGULATION = 300,
    LIMIT = 360,
    GOAL = 23,
    HALF_WIDTH = 2,
    GAP_RADIUS = 4,
    PIT_END = 26,
}

local function direction(a1) -- Line: 20; types: a1: string
    if a1 == "Red" then
        return -1
    end

    return 1
end

local function halfSpan(a1) -- Line: 26; types: a1: number
    if a1 >= 14 then
        return 2
    end

    if a1 >= 12 then
        return 1
    end

    return 0
end

function v1.canPlace(a1, a2, a3) -- Line: 30; types: a1: number, a2: number, a3: number
    local v1 = math.abs(a3)
    local v2 = false
    local v3 = math.abs(a1)

    if v3 <= 8 then
        v2 = false

        if a2 >= 0 then
            v2 = false

            if a2 <= 4 then
                v2 = false

                if v1 <= 13 then
                    v2 = true

                    if not (a2 > 0) then
                        v2 = true

                        if not (v1 <= 4) then
                            v3 = math.abs(a1)
                            v2 = (if not (v1 >= 14) then if not (v1 >= 12) then 0 else 1 else 2) < v3
                        end
                    end
                end
            end
        end
    end

    return v2
end

function v1.build(a1) -- Line: 39; types: a1: function
    local function base(a1_2) -- Line: 40; upvalues: a1 (val); types: a1_2: string
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15
        local v16 = if a1_2 ~= "Red" then 1 else -1

        for i = 5, 14 do
            v14 = if i < 14 then if i < 12 then 0 else 1 else 2

            for j = -v13, v14 do
                v15 = i == 5
                v5 = v16 * i
                v6 = if not v15 then if j ~= 0 then "mapquartz" else "mapwool" else "mapclay"
                v7 = if j ~= 0 then nil else if v15 then nil else v1

                a1(j, 0, v5, v6, v7)

                v8 = (i - 6) / 2

                for k = 1, (math.max(1, (math.floor(v8)))) do
                    v7 = -k
                    v8 = v16 * i
                    v9 = if k ~= 1 then "mapstonebrick" else "mapquartz"

                    a1(j, v7, v8, v9, nil)
                end
            end
        end

        for n = 15, 28 do
            v13 = math.min(7, n - 11, 32 - n)

            for m = -v13, v13 do
                v15 = true

                if math.abs(m) ~= v13 then
                    v15 = n == 28
                end

                v2 = false

                if (math.abs(m)) <= 2 then
                    v2 = false

                    if n >= 23 then
                        v2 = n <= 26
                    end
                end

                v3 = false

                if (math.abs(m)) <= 3 then
                    v3 = false

                    if n >= 22 then
                        v3 = n <= 27
                    end
                end

                if m ~= 0 then
                    v4 = false

                    if math.abs(m) == 1 then
                        v4 = true

                        if n ~= 16 then
                            v4 = n == 20
                        end
                    end
                else
                    v4 = true

                    if n >= 23 then
                        v4 = false

                        if math.abs(m) == 1 then
                            v4 = true

                            if n ~= 16 then
                                v4 = n == 20
                            end
                        end
                    end
                end

                v5 = not v3 and (v4 or v15 and n % 2 == 0)

                if not v2 then
                    v9 = v16 * n
                    v10 = if not v3 then
                        if not v5 then
                            if v15 then
                                "mapquartz"
                            else
                                if math.abs(m) ~= 3 then "mapplanks" else "mapquartz"
                        else
                            "mapwool"
                    else
                        "mapclay"

                    a1(m, 0, v9, v10, if not v5 then nil else v1)
                end

                for i5 = 1, (math.min(v13 - math.abs(m) + 1, n - 14, 29 - n, 4)) do
                    v4 = true

                    if i5 ~= 2 then
                        v4 = v2 and i5 == 1
                    end

                    v11 = -i5
                    v12 = v16 * n

                    a1(m, v11, v12, if not v4 then "mapstonebrick" else "mapwool", if not v4 then nil else v1)
                end
            end
        end

        local v17 = {-1, 1}
        local v18 = nil
        local v19 = nil

        for i6, i7 in v17, v18, v19 do
            for i8 = 1, 4 do
                for i9 = 23, 24 do
                    a1(i7 * 3, i8, v16 * i9, "mapquartz", nil)
                    a1(i7 * 4, i8, v16 * i9, "mapwool", v1)
                end

                v5 = v16 * 22
                v6 = if i8 ~= 1 then "mapclay" else "mapstonebrick"

                a1(i7 * 4, i8, v5, v6, nil)
            end

            for i10 = 1, 9 do
                v5 = v16 * 21
                v6 = if i10 ~= 9 then if i10 ~= 1 then "log" else "mapstonebrick" else "mapclay"

                a1(6 * i7, i10, v5, v6, nil)
            end

            for i11 = 1, 5 do
                for i12 = 6, 8 do
                    if i11 < 5 or i12 ~= 7 then
                        v5 = false

                        if i11 == 2 then
                            v5 = i12 == 7
                        end

                        v9 = v16 * (if i11 <= 2 then 21 else 22)
                        v10 = if not v5 then "mapwool" else "mapquartz"
                        v11 = if not v5 then v1 else nil

                        a1(i7 * (i11 + 6), i12, v9, v10, v11)
                    end
                end
            end
        end

        for i13 = -5, 5 do
            v13 = math.abs(i13)

            for i14 = 22, 25 do
                a1(i13, 5, v16 * i14, "mapwool", v1)

                if v13 <= 4 then
                    a1(i13, 6, v16 * i14, "mapquartz", nil)
                end
            end

            if v13 <= 3 then
                for i15 = 6, 9 do
                    if i15 ~= v13 + 6 then
                        v15 = false

                        if i15 == v13 + 7 then
                            v15 = v13 < 3
                        end
                    else
                        v15 = true

                        if not (v13 < 3) then
                            v15 = false

                            if i15 == v13 + 7 then
                                v15 = v13 < 3
                            end
                        end
                    end

                    if i15 > 6 then
                        a1(i13, i15, v16 * 22, "mapwool", v1)
                    end

                    v5 = v16 * 21
                    a1(i13, i15, v5, if not v15 then "mapwool" else "mapclay", if not v15 then v1 else nil)
                end
            end
        end
    end

    base("Red")
    base("Blue")
end

return table.freeze(v1)