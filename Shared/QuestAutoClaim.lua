-- Script path: game:GetService("ReplicatedStorage").Shared.QuestAutoClaim
-- Decompile time: 4.70 ms

local u0 = {KEY = "b5_quest_autoclaim"}

function u0.claimable(a1, a2, a3) -- Line: 31; types: a1: table, a2: table?, a3: table?
    local v1
    local v2 = {}
    local v3 = a2 or {}
    local v4 = a3 or {}

    for i, j in a1 do
        if not v4[j.id] then
            v1 = v3[j.id] or 0

            if j.goal <= v1 then
                table.insert(v2, j)
            end
        end
    end

    return v2
end

function u0.shouldAutoClaim(a1) -- Line: 48; types: a1: string?
    return a1 == "test"
end

function u0.select(a1, a2, a3, a4)
    -- Line: 56
    -- upvalues: u0 (val)
    -- types: a1: string?, a2: table, a3: table?, a4: table?
    local v1
    local v2 = u0.claimable(a2, a3, a4)

    if #v2 > 0 and u0.shouldAutoClaim(a1) then
        return v2, true
    end

    return {}, v1
end

local function escapeRich(a1) -- Line: 70; types: a1: string
    return (((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;"))
end

function u0.toastPayload(a1, a2, a3, a4) -- Line: 75; types: a1: string, a2: number, a3: number, a4: number?
    local v1 = {}

    if a1 ~= "" then
        table.insert(v1, (("<font color=\"#FFFFFF\">%*</font>"):format((((a1:gsub("&", "&amp;")):gsub("<", "&lt;")):gsub(">", "&gt;")))))
    end

    local v2 = {}

    if a2 > 0 then
        table.insert(v2, (("<font color=\"#FFAA00\">+%* COINS</font>"):format(a2)))
    end

    if a3 > 0 then
        table.insert(v2, (("<font color=\"#55FFFF\">+%* XP</font>"):format(a3)))
    end

    if a4 and a4 > 0 then
        table.insert(v2, (("<font color=\"#FFE038\">+%* %*</font>"):format(a4, if a4 ~= 1 then "STARS" else "STAR")))
    end

    if #v2 > 0 then
        table.insert(v1, (table.concat(v2, "  ")))
    end

    return {title = "QUEST COMPLETE!", rich = true, subtitle = table.concat(v1, " · ")}
end

return table.freeze(u0)