-- Script path: game:GetService("ReplicatedStorage").Shared.WaitingRewards
-- Decompile time: 5.24 ms

local Progress = require(script.Parent.Progress)
return table.freeze({
    KEY = "waiting_rewards",
    OPENED = "WaitingKeyOpened",
    skyOpen = function(a1, a2, a3) -- Line: 7; types: a3: number
        local v1 = false

        if a1 == "filling" then
            v1 = false

            if type(a2) == "number" then
                v1 = true

                if a2 ~= 0 then
                    v1 = a3 + 5 < a2
                end
            end
        end

        return v1
    end,
    actions = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 13
        -- upvalues: Progress (val)
        -- types: a1: string, a2: number, a3: table, a4: table, a5: table?, a6: boolean, a7: boolean?
        local v1
        local v2 = {}

        if a1 == "results" and not a7 then
            v1 = (a4.brawl or 0) - math.max(0, a5 and a5.brawl or 0)

            if v1 > 0 then
                return {{id = "brawl", count = v1}}
            end
        end

        local v3 = nil
        local v4 = nil

        for i, j in Progress.CRATES, v3, v4 do
            if j.wins <= a2 and not a3[j.id] then
                if a1 ~= "sky" and j.id ~= "wood" then
                    continue
                end

                table.insert(
                    v2,
                    {id = "win", count = j.wins, step = j.id}
                )
                break
            end
        end

        if a1 == "sky" then
            local v5
            v1 = {"brawl", "mythic"}
            v3 = nil
            v4 = nil

            for k, n in v1, v3, v4 do
                v5 = (a4[n] or 0) - math.max(0, a5 and a5[n] or 0)

                if v5 > 0 then
                    table.insert(
                        v2,
                        {id = n, count = v5}
                    )
                end
            end

            if not a6 then
                table.insert(
                    v2,
                    {id = "daily", count = 1}
                )
            end
        end

        return v2
    end,
})