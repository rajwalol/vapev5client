-- Script path: game:GetService("ReplicatedStorage").Shared.TeamPack
-- Decompile time: 16.76 ms

return {
    pickTeam = function(a1, a2, a3, a4, a5) -- Line: 13; types: a1: table, a2: number, a3: number, a4: number, a5: boolean
        if not (a3 <= 1) and not (a3 <= a2) then
            local v1

            if not a5 and a4 == 0 then
                v1 = 0

                for i, j in a1 do
                    if j > 0 then
                        v1 = v1 + 1
                    end
                end

                if v1 == 1 then
                    for k, n in a1 do
                        if n == 0 and a2 <= a3 then
                            return k
                        end
                    end
                end
            end

            v1 = nil
            local v2 = 0

            for m, i5 in a1 do
                if i5 > 0 and i5 + a2 <= a3 and v2 < i5 then
                    v1 = m
                    v2 = i5
                end
            end

            if v1 then
                return v1
            end

            v2 = nil
            v1 = (1 / 0)

            for i6, i7 in a1 do
                if i7 + a2 <= a3 and i7 < v1 then
                    v2 = i6
                    v1 = i7
                end
            end

            return v2
        end

        for i8, i9 in a1 do
            if i9 + a2 <= a3 then
                return i8
            end
        end

        return nil
    end,
    fitsTeams = function(a1, a2, a3) -- Line: 72; types: a1: table, a2: number, a3: number
        local v1, v2
        local v3 = table.clone(a1)

        table.sort(
            v3,
            function(a1, a2) -- Line: 74
                return a2 < a1
            end
        )

        local v4 = table.create(a2, 0)
        local v5 = nil
        local v6 = nil

        for i, j in v3, v5, v6 do
            v1 = nil
            v2 = -1

            for k, n in v4 do
                if n + j <= v7 and v2 < n then
                    v1 = k
                    v2 = n
                end
            end

            if not v1 then
                return false
            end

            v4[v1] = v4[v1] + j
        end

        return true
    end,
    pairFriends = function(a1, a2, a3, a4) -- Line: 100; types: a1: table, a2: number, a3: function, a4: function
        local v1, v2, v3, v4, v5, v6

        if a2 <= 1 then
            return a1, 0
        end

        local u118 = {}
        local v7 = {}
        local v8 = 0

        local function sizesIf(a1_2, a2)
            -- Line: 113
            -- upvalues: u118 (val), a1 (val)
            -- types: a1_2: table, a2: number
            local v1 = {}
            local v2 = nil
            local v3 = nil
            local v4, v5 = a2, a1_2

            for i, j in u118, v2, v3 do
                table.insert(v1, if j ~= v5 then #j else #j + 1)
            end

            v3 = v4 + 1
            local v6 = #a1

            for k = v3, v6 do
                table.insert(v1, #a1[k])
            end

            return v1
        end

        local v9 = nil
        local v10 = nil
        local v11, v12, v13 = a2, a3, a4

        for i, j in a1, v9, v10 do
            if #j == 1 then
                v1 = j[1]
                v2 = false
                v3 = v7
                v4 = nil
                v5 = nil

                for k, n in v3, v4, v5 do
                    if #n < v11 then
                        v6 = false

                        for m, i5 in n do
                            if v12(i5, v1) then
                                v6 = true
                                break
                            end
                        end

                        if v6 and v13((sizesIf(n, i))) then
                            table.insert(n, v1)

                            v8 = v8 + 1
                            v2 = true
                            break
                        end
                    end
                end

                if not v2 then
                    v3 = {v1}
                    table.insert(u118, v3)
                    table.insert(v7, v3)
                end
            else
                table.insert(u118, (table.clone(j)))
            end
        end

        return u118, v8
    end,
    pairHumans = function(a1, a2, a3, a4) -- Line: 165; types: a1: table, a2: number, a3: number, a4: boolean
        if not (a2 <= 1) and a4 and not (#a1 <= 1) then
            local v1, v2, v3, v4, v5, v6
            local v7 = {}

            for i in a1 do
                table.insert(v7, i)
            end

            table.sort(
                v7,
                function(a1_2, a2) -- Line: 179; upvalues: a1 (val)
                    if #a1[a1_2] == #a1[a2] then
                        return a1_2 < a2
                    end

                    local v1 = #a1[a1_2]

                    return #a1[a2] < v1
                end
            )

            local v8 = {}
            local v9 = {}
            local v10 = nil
            local v11 = nil
            local v12, v13 = a2, a3

            for j, k in v7, v10, v11 do
                v1 = a1[k]

                if v12 < #v1 then
                    return a1, 0
                end

                v2 = nil
                v3 = v8
                v4 = nil
                v5 = nil

                for n, m in v3, v4, v5 do
                    if #m + #v1 <= v12 then
                        if v2 == nil then
                            v2 = m
                        else
                            v6 = #m

                            if #v2 < v6 then
                                v2 = m
                            end
                        end
                    end
                end

                if not v2 then
                    if v13 <= #v8 then
                        return a1, 0
                    end

                    v3 = {}
                    table.insert(v8, v3)

                    v2 = v3
                end

                v3 = v2
                table.move(v1, 1, #v1, #v3 + 1, v3)

                if #v1 == 1 then
                    v9[v3] = (v9[v3] or 0) + 1
                end
            end

            v7 = 0

            for i5, i6 in v9 do
                if #i5 > 1 then
                    v7 = v7 + i6
                end
            end

            return v8, v7
        end

        return a1, 0
    end,
}