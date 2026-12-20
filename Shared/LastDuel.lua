-- Script path: game:GetService("ReplicatedStorage").Shared.LastDuel
-- Decompile time: 5.27 ms

local u0 = {
    KEY = "l1_last_duel",
    ARM = "test",
    ATTR = {userId = "DuelUserId", bot = "DuelBot", color = "DuelColor"},
    FILL_TRANSPARENCY = 0.82,
    OUTLINE_TRANSPARENCY = 0,
}

function u0.pair(a1) -- Line: 33; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if not j.eliminated and 0 < j.standing then
            table.insert(v1, j)

            if #v1 > 2 then
                return nil, nil
            end
        end
    end

    if #v1 == 2 and v1[1].standing == 1 and v1[2].standing == 1 then
        return v1[1].id, v1[2].id
    end

    return nil, nil
end

function u0.shouldShow(a1, a2) -- Line: 50; upvalues: u0 (val); types: a1: string?, a2: boolean
    local v1 = false

    if a1 == u0.ARM then
        v1 = a2 == true
    end

    return v1
end

function u0.result(a1, a2, a3) -- Line: 56; types: a1: string, a2: string?, a3: string
    if a1 ~= "ended" then
        return "open"
    end

    if a2 ~= nil and a2 ~= "" then
        if a2 == a3 then
            return "won"
        end

        return "lost"
    end

    return "draw"
end

return u0