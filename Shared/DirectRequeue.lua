-- Script path: game:GetService("ReplicatedStorage").Shared.DirectRequeue
-- Decompile time: 16.28 ms

return table.freeze({
    partition = function(a1, a2, a3, a4, a5, a6)
        -- Line: 36
        -- types: a1: table, a2: table?, a3: table, a4: boolean, a5: function, a6: function
        local v1 = {}
        local v2 = {}

        if a4 and a2 then
            local requeue, userId, v3, v4, v5, v6, v7, v8, v9
            local v10 = {}
            local v11 = {}
            local v12 = nil
            local v13 = nil
            local v14, v15, v16, v17 = a2, a5, a6, a3

            for i, j in a1, v12, v13 do
                v3 = v17[j.userId]

                if not v3 then
                    table.insert(
                        v2,
                        {player = j.player, userId = j.userId, requeue = j.requeue}
                    )
                elseif v14.groups[v3] then
                    if not v10[v3] then
                        v10[v3] = {}
                        table.insert(v11, v3)
                    end

                    table.insert(v10[v3], j)
                else
                    table.insert(
                        v2,
                        {player = j.player, userId = j.userId, requeue = j.requeue}
                    )
                end
            end

            local v18 = {}
            v12 = {}
            local v19 = nil
            local v20 = nil

            for k, n in v11, v19, v20 do
                v4 = v10[n]
                v5 = v14.groups[n]
                requeue = v4[1].requeue
                v7 = false

                if requeue ~= nil then
                    v7 = v15(requeue) and #v4 == #v5
                end

                if v7 then
                    v8 = #v4

                    for m = 2, v8 do
                        if v4[m].requeue ~= requeue then
                            v7 = false
                            break
                        end
                    end
                end

                if v7 then
                    v7 = {}
                    userId = v14.leaders[n] or v4[1].userId
                    v8 = false

                    for i5, i6 in v4 do
                        table.insert(v7, i6.userId)

                        if i6.userId == userId then
                            v8 = true
                        end
                    end

                    if not v8 then
                        userId = v7[1]
                    end

                    if not v18[requeue] then
                        v18[requeue] = {}
                        table.insert(v12, requeue)
                    end

                    table.insert(
                        v18[requeue],
                        {mode = requeue, entries = v4, ids = v7, leader = userId}
                    )
                else
                    for i7, i8 in v4 do
                        table.insert(
                            v2,
                            {
                                player = i8.player,
                                userId = i8.userId,
                                requeue = i8.requeue,
                            }
                        )
                    end
                end
            end

            v19 = nil
            v20 = nil

            for i9, i10 in v12, v19, v20 do
                v11 = math.max(1, (v16(i10)))
                v10 = nil
                v4 = v18[i10]
                v5 = nil
                v6 = nil

                for i11, i12 in v4, v5, v6 do
                    if v10 and v11 < #v10.players + #i12.entries then
                        table.insert(v1, v10)

                        v10 = nil
                    end

                    if not v10 then
                        v10 = {mode = i10, players = {}, groups = {}, leaders = {}}
                    end

                    v9 = v10

                    for i13, i14 in i12.entries do
                        table.insert(v9.players, i14.player)
                    end

                    table.insert(v9.groups, i12.ids)
                    table.insert(v9.leaders, i12.leader)
                end

                if v10 then
                    table.insert(v1, v10)
                end
            end

            return v1, v2
        end

        for i15, i16 in a1 do
            table.insert(
                v2,
                {player = i16.player, userId = i16.userId, requeue = i16.requeue}
            )
        end

        return v1, v2
    end,
    pickMap = function(a1, a2, a3) -- Line: 140; types: a1: table, a2: string?, a3: number?
        if #a1 == 0 then
            return nil
        end

        local v1 = {}

        for i, j in a1 do
            if j ~= a2 then
                table.insert(v1, j)
            end
        end

        if #v1 == 0 then
            v1 = a1
        end

        local v2 = if type(a3) ~= "number" then
            math.random()
        else
            math.clamp(a3, 0, 0.999999)

        return v1[math.clamp((math.floor(v2 * #v1)) + 1, 1, #v1)]
    end,
})