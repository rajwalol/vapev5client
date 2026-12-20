-- Script path: game:GetService("ReplicatedStorage").Shared.ModeCounts
-- Decompile time: 14.62 ms

local u0 = {
    BEAT = 15,
    ENTRY_TTL = 60,
    STALE = 45,
    TOTAL_TTL = 120,
    PREFIX = "Players_",
    SHARDS = 16,
    PAGE_SIZE = 200,
    MAX_PAGES_PER_SHARD = 12,
}

function u0.shard(a1) -- Line: 31; upvalues: u0 (val); types: a1: string
    return 1 + (tonumber(string.sub(a1, 1, 8), 16) or 0) % u0.SHARDS
end

function u0.scan(a1) -- Line: 37; upvalues: u0 (val); types: a1: function
    local MAX_PAGES_PER_SHARD, key_2, v1, v2, v3
    local v4 = {}

    for i = 1, u0.SHARDS do
        key_2 = nil
        MAX_PAGES_PER_SHARD = u0.MAX_PAGES_PER_SHARD

        for j = 1, MAX_PAGES_PER_SHARD do
            v3 = a1(i, key_2)

            if not v3 then
                return nil
            end

            v1 = nil
            v2 = nil

            for k, n in v3, v1, v2 do
                if type(n.key) ~= "string" then
                    return nil
                end

                if key_2 and n.key <= key_2 then
                    return nil
                end

                key_2 = n.key
                table.insert(v4, n.value)
            end

            if #v3 < u0.PAGE_SIZE then
                break
            end

            if j == u0.MAX_PAGES_PER_SHARD then
                return nil
            end
        end
    end

    return v4
end

function u0.attribute(a1) -- Line: 63; upvalues: u0 (val); types: a1: string
    return u0.PREFIX .. a1
end

function u0.add(a1, a2, a3) -- Line: 67; types: a1: table, a2: string, a3: number
    if a3 ~= 0 then
        a1[a2] = (a1[a2] or 0) + a3
    end
end

local function validCounts(a1) -- Line: 73
    if type(a1) ~= "table" then
        return false
    end

    for i, j in a1 do
        if type(i) == "string" and type(j) == "number" and j == j and not (j < 0) then
            continue
        end

        return false
    end

    return true
end

function u0.validBeat(a1) -- Line: 85; upvalues: validCounts (val)
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.t) == "number" then
            v1 = validCounts(a1.c)
        end
    end

    return v1
end

function u0.validTotal(a1) -- Line: 89; upvalues: validCounts (val)
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.job) == "string" then
            v1 = false

            if type(a1.t) == "number" then
                v1 = validCounts(a1.c)
            end
        end
    end

    return v1
end

function u0.sum(a1, a2, a3) -- Line: 94; upvalues: u0 (val); types: a1: table, a2: number, a3: number
    local v1 = {}
    local v2 = 0
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a3

    for i, j in a1, v3, v4 do
        if u0.validBeat(j) and v5 - j.t <= v6 then
            v2 = v2 + 1

            for k, n in j.c do
                u0.add(v1, k, n)
            end
        end
    end

    return v1, v2
end

function u0.aggregator(a1, a2, a3) -- Line: 109; upvalues: u0 (val); types: a1: table?, a2: string, a3: number
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1.job ~= a2 then
            v1 = u0.STALE < a3 - a1.t
        end
    end

    return v1
end

function u0.fresh(a1, a2) -- Line: 114; upvalues: u0 (val); types: a1: table?, a2: number
    local v1 = false

    if a1 ~= nil then
        v1 = a2 - a1.t <= u0.STALE * 2
    end

    return v1
end

function u0.shown(a1, a2, a3, a4) -- Line: 120; types: a1: table?, a2: table?, a3: table, a4: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6, v7, v8 = a3, a1, a2

    for i, j in a4, v4, v5 do
        v1 = v6[j] or 0

        if not v7 then
            v3[j] = v1
        else
            v2 = (math.max(0, (v7[j] or 0) - (v8 and v8[j] or 0))) + v1
            v3[j] = (math.max(v1, v2))
        end
    end

    return v3
end

function u0.label(a1) -- Line: 135; types: a1: number
    local v1 = if a1 >= 10000 then
        ("%*K"):format((math.floor(a1 / 1000)))
    else
        if not (a1 >= 1000) then
            tostring((math.floor(a1)))
        else
            string.format("%.1fK", math.floor(a1 / 100) / 10)
    return (("%* playing"):format(v1))
end

return table.freeze(u0)