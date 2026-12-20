-- Script path: game:GetService("ReplicatedStorage").Shared.SeasonTop
-- Decompile time: 10.83 ms

local Ranked = require(script.Parent.Ranked)
local u5 = {}
local fromRGB = Color3.fromRGB
u5.SEASONS = table.freeze({
    table.freeze({
        season = 1,
        item = "balloon_s1_top10",
        name = "Season 1 Top 10 Balloon",
        top = 10,
        main = fromRGB(255, 198, 40),
        accent = fromRGB(132, 74, 226),
        gem = fromRGB(232, 44, 76),
    }),
})
u5.GRACE = 600
u5.STORE = "RankedSeasonTop"
u5.BOARD = "RankedRP"
local u31 = {}
local u32 = {}

for i, j in u5.SEASONS do
    assert(not u31[j.season], (("two rewards for season %*"):format(j.season)))

    u31[j.season] = j
    u32[j.item] = j
end

function u5.forSeason(a1) -- Line: 79; upvalues: u31 (val); types: a1: number
    return u31[a1]
end

function u5.byItem(a1) -- Line: 83; upvalues: u32 (val); types: a1: string?
    if type(a1) == "string" then
        return u32[a1]
    end

    return nil
end

function u5.current(a1) -- Line: 87; upvalues: u31 (val), Ranked (val); types: a1: number?
    return u31[Ranked.season(a1)]
end

function u5.key(a1) -- Line: 91; types: a1: number
    return (("S%*"):format(a1))
end

function u5.due(a1, a2) -- Line: 95; upvalues: Ranked (val), u5 (val); types: a1: number, a2: number
    return (Ranked.seasonEnds(a1)) + u5.GRACE <= a2
end

function u5.select(a1, a2) -- Line: 101; types: a1: table, a2: number
    local v1, value
    local v2 = {}
    local v3 = {}

    for i, j in a1 do
        if type(j) == "table" then
            v1 = tonumber(j.key)
            value = j.value

            if v1
                and v1 > 0
                and v1 == math.floor(v1)
                and type(value) == "number"
                and value > 0
                and not v3[v1] then
                v3[v1] = true
                table.insert(
                    v2,
                    {userId = v1, value = value, i = i}
                )
            end
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 122
            if a1.value ~= a2.value then
                return a2.value < a1.value
            end

            return a1.i < a2.i
        end
    )

    v3 = {}

    for k = 1, (math.min(#v2, (math.max(0, (math.floor(a2)))))) do
        v3[k] = v2[k].userId
    end

    return v3
end

function u5.record(a1, a2, a3) -- Line: 135; upvalues: u31 (val), u5 (val); types: a1: number, a2: table, a3: number
    local v1 = u31[a1]

    if not v1 then
        return nil
    end

    return {season = a1, item = v1.item, top = u5.select(a2, v1.top), at = a3}
end

function u5.valid(a1) -- Line: 143
    if type(a1) == "table"
        and type(a1.season) == "number"
        and type(a1.item) == "string" then
        if type(a1.top) ~= "table" then
            return false
        end

        for i, j in a1.top do
            if type(j) ~= "number" then
                return false
            end
        end

        return true
    end

    return false
end

function u5.keep(a1, a2) -- Line: 161; upvalues: u5 (val); types: a2: table
    if u5.valid(a1) then
        return a1, false
    end

    return a2, true
end

function u5.placeOf(a1, a2) -- Line: 168; types: a1: table?, a2: number
    if not a1 then
        return nil
    end

    return table.find(a1.top, a2)
end

function u5.grant(a1, a2, a3) -- Line: 178; upvalues: u31 (val), u5 (val); types: a2: table, a3: number
    local v1, v2, v3, v4
    local v5 = {}
    local RankedTopAwards = a1.RankedTopAwards or {}
    a1.RankedTopAwards = RankedTopAwards
    local Owned = a1.Owned or {}
    a1.Owned = Owned
    local v6 = {}

    for i in a2 do
        table.insert(v6, i)
    end

    table.sort(v6)

    for j, k in v6 do
        v1 = a2[k]
        v2 = tostring(k)
        v3 = u31[k]

        if v3 and a1.RankedTopAwards[v2] == nil and u5.valid(v1) then
            v4 = u5.placeOf(v1, a3)

            if v4 and v4 <= v3.top then
                a1.RankedTopAwards[v2] = v4
                a1.Owned[v3.item] = true

                table.insert(
                    v5,
                    {season = k, item = v3.item, place = v4}
                )
            end
        end
    end

    return v5
end

return table.freeze(u5)