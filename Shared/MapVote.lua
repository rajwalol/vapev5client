-- Script path: game:GetService("ReplicatedStorage").Shared.MapVote
-- Decompile time: 12.36 ms

local u0 = {COUNT = 3}

local function defaultRng(a1) -- Line: 25; types: a1: number
    return math.random(1, a1)
end

function u0.candidates(a1, a2, a3, a4)
    -- Line: 30
    -- upvalues: defaultRng (val)
    -- types: a1: table, a2: number, a3: table?, a4: function?
    local v1 = a4 or defaultRng
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5, v6, v7 = a2, a1, a3

    for i, j in a1, v3, v4 do
        if not v7 then
            if not table.find(v2, j) then
                table.insert(v2, j)
            end
        elseif not table.find(v7, j) and not table.find(v2, j) then
            table.insert(v2, j)
        end
    end

    if #v2 < v5 then
        for k, n in v6 do
            if v5 <= #v2 then
                break
            end

            if not table.find(v2, n) then
                table.insert(v2, n)
            end
        end
    end

    local v8 = {}

    while #v8 < v5 do
        if not (#v2 > 0) then
            break
        end

        table.insert(v8, (table.remove(v2, (v1(#v2)))))
    end

    return v8
end

function u0.cast(a1, a2, a3, a4) -- Line: 56; types: a1: table, a4: table
    if type(a3) == "string" and table.find(a4, a3) then
        local v1 = a1[a2]

        if v1 == a3 then
            return false, v1
        end

        a1[a2] = a3

        return true, v1
    end

    return false, nil
end

function u0.tally(a1, a2) -- Line: 70; types: a1: table, a2: table
    local v1 = {}

    for i, j in a2 do
        v1[j] = 0
    end

    local v2 = 0

    for k, n in a1 do
        if v1[n] ~= nil then
            v1[n] = v1[n] + 1
            v2 = v2 + 1
        end
    end

    return v1, v2
end

function u0.resolve(a1, a2, a3)
    -- Line: 86
    -- upvalues: defaultRng (val), u0 (val)
    -- types: a1: table, a2: table, a3: function?
    local v1

    if #a1 == 0 then
        return nil
    end

    local v2 = a3 or defaultRng
    local v3, v4 = u0.tally(a2, a1)
    local v5 = -1
    local v6 = {}

    for i, j in a1 do
        v1 = v3[j]

        if v5 < v1 then
            v5 = v1
            v6 = {j}
        elseif v1 == v5 then
            table.insert(v6, j)
        end
    end

    local v7 = if #v6 ~= 1 then v6[v2(#v6)] else v6[1]

    return {
        winner = v7,
        winnerVotes = v5,
        total = v4,
        counts = v3,
        tieBroken = #v6 > 1,
    }
end

function u0.encode(a1) -- Line: 114; types: a1: table
    return table.concat(a1, ",")
end

function u0.decode(a1) -- Line: 118
    local v1 = {}

    if type(a1) == "string" then
        for i in string.gmatch(a1, "[^,]+") do
            table.insert(v1, i)
        end
    end

    return v1
end

function u0.victoryMode(a1) -- Line: 128; types: a1: string
    local v1 = true

    if a1 ~= "solo" then
        v1 = true

        if a1 ~= "doubles" then
            v1 = true

            if a1 ~= "trios" then
                v1 = a1 == "squads"
            end
        end
    end

    return v1
end

function u0.allowedPick(a1, a2, a3, a4) -- Line: 132; types: a2: table?, a3: boolean, a4: boolean
    local v1 = a3

    if v1 then
        v1 = a4

        if v1 then
            v1 = false

            if type(a1) == "string" then
                v1 = false

                if a2 ~= nil then
                    v1 = table.find(a2, a1) ~= nil
                end
            end
        end
    end

    return v1
end

return table.freeze(u0)