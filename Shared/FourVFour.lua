-- Script path: game:GetService("ReplicatedStorage").Shared.FourVFour
-- Decompile time: 11.73 ms

local u0 = {KEY = "mm_4v4_bots", MODE_ID = "4v4"}
u0.MAPS = table.freeze({"compass4", "oldtown4"})
u0.CONTROL_ARM = "control"
u0.MIXED_ARM = "mixed"
u0.MIXED_SUFFIX = "_mixed"
u0.MIN_HUMANS = 4
u0.MIN_GROUPS = 2
u0.HUMANS_CAP = 8
u0.MIXED_CAP = 4
u0.MIXED_HUMANS_PER_TEAM = 2

function u0.isMode(a1) -- Line: 45; upvalues: u0 (val)
    return a1 == u0.MODE_ID
end

function u0.isMixedPool(a1) -- Line: 49; upvalues: u0 (val); types: a1: string
    local v1 = #u0.MIXED_SUFFIX
    local v2 = false

    if v1 <= #a1 then
        v2 = (string.sub(a1, -v1)) == u0.MIXED_SUFFIX
    end

    return v2
end

function u0.eligiblePartySize(a1) -- Line: 55; upvalues: u0 (val); types: a1: number
    local v1 = false

    if a1 >= 1 then
        v1 = a1 <= u0.MIXED_HUMANS_PER_TEAM
    end

    return v1
end

function u0.decide(a1, a2) -- Line: 60; upvalues: u0 (val); types: a1: string, a2: number
    if not u0.eligiblePartySize(a2) then
        return "global", "ineligible", false
    end

    if a1 == u0.MIXED_ARM then
        return "global" .. u0.MIXED_SUFFIX, u0.MIXED_ARM, true
    end

    return "global", u0.CONTROL_ARM, true
end

function u0.settings(a1, a2, a3) -- Line: 71; upvalues: u0 (val); types: a1: string, a2: boolean, a3: boolean
    if u0.isMixedPool(a1) then
        return {
            mixed = true,
            humanShare = 0.5,
            minHumans = 1,
            minGroups = 1,
            arm = u0.MIXED_ARM,
            cap = u0.MIXED_CAP,
            botsEnabled = a2,
            maxHumansPerTeam = u0.MIXED_HUMANS_PER_TEAM,
        }
    end

    return {
        mixed = false,
        humanShare = 1,
        botsEnabled = false,
        maxHumansPerTeam = 4,
        arm = u0.CONTROL_ARM,
        cap = u0.HUMANS_CAP,
        minHumans = if not a3 then u0.MIN_HUMANS else 1,
        minGroups = if not a3 then u0.MIN_GROUPS else 1,
    }
end

function u0.assignTeams(a1, a2, a3) -- Line: 100; types: a1: table, a2: number, a3: number
    if #a1 ~= 0 and not (a2 <= 0) then
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = #a1

        for i = 1, v6 do
            table.insert(v5, i)
        end

        table.sort(
            v5,
            function(a1_2, a2) -- Line: 108; upvalues: a1 (val)
                if #a1[a1_2] == #a1[a2] then
                    return a1_2 < a2
                end

                local v1 = #a1[a1_2]

                return #a1[a2] < v1
            end
        )

        v6 = {}
        local v7 = {}

        for j = 1, a2 do
            v6[j] = {}
            v7[j] = 0
        end

        local v8 = nil
        local v9 = nil

        for k, n in v5, v8, v9 do
            v1 = a1[n]
            v2 = nil
            v3 = (1 / 0)

            for m = 1, a2 do
                v4 = #v6[m]

                if v4 + #v1 <= a3 and v4 < v3 then
                    v2 = m
                    v3 = v4
                end
            end

            if not v2 then
                for i5 = 1, a2 do
                    if #v6[i5] < v3 then
                        v2 = i5
                        v3 = #v6[i5]
                    end
                end
            end

            v3 = v2
            v2 = v6[v3]

            table.move(v1, 1, #v1, #v2 + 1, v2)

            if #v1 == 1 then
                v7[v3] = v7[v3] + 1
            end
        end

        v5 = {}
        local v10 = 0

        for i6 = 1, a2 do
            if #v6[i6] > 0 then
                table.insert(v5, v6[i6])

                if #v6[i6] > 1 then
                    v10 = v10 + v7[i6]
                end
            end
        end

        return v5, v10
    end

    return {}, 0
end

return table.freeze(u0)