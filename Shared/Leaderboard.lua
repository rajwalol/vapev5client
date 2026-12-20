-- Script path: game:GetService("ReplicatedStorage").Shared.Leaderboard
-- Decompile time: 62.40 ms

local v1
local u0 = {ROWS = 10}
u0.BOARDS = {
    {
        id = "RankedRP",
        stat = "RankedRP",
        title = "RANKED TOP RP",
        icon = "ui_win",
        mirror = false,
        weekly = false,
        seasonal = true,
        hint = "Win Ranked to claim #1",
        firstTitle = "title_lb_ranked_1",
        top10Title = "title_lb_ranked_10",
        color = Color3.fromRGB(255, 196, 36),
    },
    {
        id = "TopFinals",
        stat = "FinalKills",
        title = "TOP FINALS",
        icon = "ui_kill",
        mirror = true,
        weekly = false,
        hint = "Score a final kill for #1",
        firstTitle = "title_lb_finals_1",
        top10Title = "title_lb_finals_10",
        color = Color3.fromRGB(255, 68, 86),
    },
    {
        id = "TopBeds",
        stat = "BedsDestroyed",
        title = "TOP BED BREAKS",
        icon = "ui_bed_break",
        mirror = false,
        weekly = false,
        hint = "Break a bed to claim #1",
        firstTitle = "title_lb_beds_1",
        top10Title = "title_lb_beds_10",
        color = Color3.fromRGB(255, 152, 44),
    },
    {
        id = "TopWins",
        stat = "Wins",
        title = "TOP WINS",
        icon = "ui_win",
        mirror = false,
        weekly = false,
        hint = "Win a game to claim #1",
        firstTitle = "title_lb_wins_1",
        top10Title = "title_lb_wins_10",
        color = Color3.fromRGB(70, 196, 255),
    },
    {
        id = "DailyWinStreak",
        stat = "DailyBestWinStreak",
        title = "DAILY STREAK",
        icon = "icon_fireball",
        mirror = false,
        weekly = false,
        daily = true,
        hint = "Start a streak today!",
        firstTitle = "title_lb_streak_1",
        top10Title = "title_lb_streak_10",
        color = Color3.fromRGB(255, 114, 48),
    },
    {
        id = "Knockout",
        stat = "TournamentWins",
        title = "KNOCKOUT WINS",
        icon = "ui_badges_trophy",
        mirror = false,
        weekly = false,
        hint = "Win a Knockout tournament!",
        color = Color3.fromRGB(255, 197, 69),
    },
    {
        id = "WeeklyKills",
        stat = "WeekKills",
        title = "WEEKLY KILLS",
        icon = "icon_sword_iron",
        mirror = true,
        weekly = true,
        hint = "Get a kill to claim #1",
        color = Color3.fromRGB(255, 62, 62),
    },
    {
        id = "WeeklyWins",
        stat = "WeekWins",
        title = "WEEKLY WINS",
        icon = "ui_win",
        mirror = false,
        weekly = true,
        hint = "Win a game to claim #1",
        color = Color3.fromRGB(255, 196, 36),
    },
    {
        id = "WinStreak",
        stat = "BestWinStreak",
        title = "WIN STREAKS",
        icon = "icon_fireball",
        mirror = false,
        weekly = false,
        hint = "Win a game to claim #1",
        color = Color3.fromRGB(70, 190, 255),
    },
    {
        id = "Playtime",
        stat = "Playtime",
        title = "PLAYTIME",
        icon = "icon3d_bed_red",
        mirror = false,
        weekly = false,
        hours = true,
        hint = "Play a game to claim #1",
        color = Color3.fromRGB(96, 220, 72),
    },
}

function u0.byId(a1) -- Line: 151; upvalues: u0 (val); types: a1: string
    for i, j in u0.BOARDS do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u0.comma(a1) -- Line: 161; types: a1: number
    local v1, v2
    local v3 = tostring((math.floor(a1)))

    repeat
        v1, v2 = string.gsub(v3, "^(-?%d+)(%d%d%d)", "%1,%2")
        v3 = v1
    until v2 == 0

    return v3
end

local function short(a1) -- Line: 173; types: a1: number
    local v1 = math.floor(a1 * 10)

    if v1 % 10 == 0 then
        return (tostring(v1 // 10))
    end

    return (string.format("%d.%d", v1 // 10, v1 % 10))
end

function u0.formatValue(a1, a2) -- Line: 180; upvalues: u0 (val); types: a1: number, a2: boolean?
    local v1
    local v2 = math.max(0, (math.floor(a1)))

    if a2 then
        local v3 = v2 // 3600

        if v3 >= 100 then
            return (u0.comma(v3)) .. "h"
        end

        return (("%*h %*m"):format(v3, v2 % 3600 // 60))
    end

    if v2 >= 1000000000 then
        v1 = math.floor(v2 / 1000000000 * 10)
        return (if v1 % 10 ~= 0 then
            string.format("%d.%d", v1 // 10, v1 % 10)
        else
            tostring(v1 // 10))
            .. "B"
    end

    if not (v2 >= 1000000) then
        return u0.comma(v2)
    end

    v1 = math.floor(v2 / 1000000 * 10)

    return (if v1 % 10 ~= 0 then
        string.format("%d.%d", v1 // 10, v1 % 10)
    else
        tostring(v1 // 10))
        .. "M"
end

function u0.shownName(a1, a2, a3) -- Line: 199; types: a1: string?, a2: string?, a3: function
    local v1
    local v2 = if type(a2) ~= "string" then nil else if a2 == "" then nil else a2

    if type(a1) == "string" and a1 ~= "" and utf8.len(a1) then
        v1 = true

        for i, j in utf8.codes(a1) do
            if not a3(j) then
                v1 = false
                break
            end
        end

        if v1 then
            return a1
        end
    end

    v1 = if type(a1) ~= "string" then nil else if a1 == "" then nil else a1

    return v2 or v1 or "..."
end

function u0.merge(a1, a2, a3) -- Line: 221; types: a1: table, a2: table, a3: number
    local userId, v1
    local v2 = {}

    for i, j in a1 do
        v2[j.userId] = j
    end

    local v3 = nil
    local v4 = nil

    for k, n in a2, v3, v4 do
        v1 = v2[n.userId]
        userId = n.userId
        v2[userId] = {
            userId = n.userId,
            name = if n.name == "" then if not v1 then "" else v1.name else n.name,
            displayName = if n.displayName == "" then
                if not v1 then "" else v1.displayName
            else
                n.displayName,
            value = n.value,
        }
    end

    local v5 = {}

    for m, i5 in v2 do
        if type(i5.value) == "number" and 0 < i5.value then
            table.insert(v5, i5)
        end
    end

    table.sort(
        v5,
        function(a1, a2) -- Line: 242
            if a1.value ~= a2.value then
                return a2.value < a1.value
            end

            return a1.userId < a2.userId
        end
    )

    while v6 < #v5 do
        table.remove(v5)
    end

    return v5
end

function u0.rankOf(a1, a2) -- Line: 254; types: a1: table?, a2: number
    if not a1 then
        return nil
    end

    for i, j in a1 do
        if j.userId == a2 then
            return i
        end
    end

    return nil
end

function u0.pillText(a1, a2, a3) -- Line: 267; types: a1: boolean, a2: number, a3: number
    if not a1 then
        return "ALL TIME"
    end

    local v1 = math.max(0, a3 - a2)
    local v2 = v1 // 86400
    local v3 = v1 % 86400 // 3600

    if v2 > 0 then
        return (("RESETS IN %*D %*H"):format(v2, v3))
    end

    return (("RESETS IN %*H %*M"):format(v3, v1 % 3600 // 60))
end

function u0.boardPill(a1, a2, a3, a4, a5)
    -- Line: 280
    -- upvalues: u0 (val)
    -- types: a1: table, a2: number, a3: number, a4: number?, a5: number?
    local v1

    if a1.daily then
        v1 = math.max(0, ((math.floor(a2 / 86400)) + 1) * 86400 - a2)
        return (("RESETS IN %*H %*M"):format(v1 // 3600, v1 % 3600 // 60))
    end

    if not a1.seasonal then
        return u0.pillText(a1.weekly, a2, a3)
    end

    local v2 = a4 or 1
    v1 = math.max(0, (a5 or a2) - a2)
    local v3 = v1 // 86400

    if v3 > 0 then
        return (("SEASON %* · %*D LEFT"):format(v2, v3))
    end

    return (("SEASON %* · %*H LEFT"):format(v2, v1 // 3600))
end

return u0