-- Script path: game:GetService("ReplicatedStorage").Shared.NextMatchHook
-- Decompile time: 18.29 ms

local Progress = require(script.Parent.Progress)
local QuestFlow = require(script.Parent.QuestFlow)
local u10 = {}
local u11 = {
    game = {unit = "GAME", perMatch = 1},
    win = {unit = "WIN", perMatch = 1},
    kill = {unit = "KILL", perMatch = 3},
    finalKill = {unit = "FINAL KILL", perMatch = 1},
    bed = {unit = "BED", perMatch = 0.6},
}
local u17 = {quest = 1, crate = 2, pass = 3}

local function units(a1, a2) -- Line: 46; types: a1: number, a2: string
    if a2 ~= "XP" and a1 ~= 1 then
        return (("%* %*S"):format(a1, a2))
    end

    return (("%* %*"):format(a1, a2))
end

function u10.more(a1, a2) -- Line: 54; types: a1: number, a2: string
    return (("%* MORE %*"):format(a1, if a1 == 1 then a2 else if a2 ~= "XP" then ("%*S"):format(a2) else a2))
end

local function passReward(a1) -- Line: 60; upvalues: Progress (val); types: a1: number
    local v1 = Progress.PASS[a1]

    if not v1 then
        return nil
    end

    local part = Progress.rewardHeadline(v1.free).part

    if not part then
        return nil
    end

    if part.kind == "coins" then
        return (("+%* coins"):format(part.amount))
    end

    return part.text
end

function u10.candidates(a1, a2)
    -- Line: 72
    -- upvalues: Progress (val), u10 (val), u11 (val), QuestFlow (val)
    -- types: a2: boolean?
    local v1, v2, v3, v4, v5, v6, v7
    local v8 = {}

    if not a1 then
        return v8
    end

    local crates = a1.crates

    if crates then
        for i, j in Progress.CRATES do
            if not crates.claimed[j.id] and crates.wins < j.wins then
                v7 = j.wins - crates.wins
                table.insert(
                    v8,
                    {
                        kind = "crate",
                        unit = "WIN",
                        id = j.id,
                        need = v7,
                        goal = j.wins,
                        have = crates.wins,
                        text = ("%* → %*"):format(u10.more(v7, "WIN"), if not j.key then ("+%* COINS"):format(j.coins[1]) else "BRAWL KEY"),
                        icon = j.icon,
                        effort = v7 / u11.win.perMatch,
                    }
                )
                break
            end
        end
    end

    local v9 = nil
    local quests = a1.quests or {}
    local v10 = 0
    local v11 = quests
    local v12 = nil

    for k, n in v11, nil, v12 do
        v2 = Progress.quest(n.id)

        if v2 and v2.tier and n.progress < v2.goal then
            v10 = v10 + 1
        end
    end

    local questFlow = a1.questFlow
    local v13 = nil

    if questFlow and questFlow.streakRisk then
        v12, v7 = QuestFlow.nextStreakMilestone(questFlow.streak)
        v1 = Progress.crate((QuestFlow.crateOf(v7)))

        if v12 == questFlow.streak + 1 then
            v13 = ("DAY %*: %*"):format(v12, (string.upper(if not v1 then v7 else v1.name)))
        end
    end

    v7 = nil
    v1 = nil

    for m, i5 in quests, v7, v1 do
        v11 = Progress.quest(i5.id)

        if not a2 or not v11 or v11.stat ~= "bed" and v11.stat ~= "finalKill" then
            v3 = v11 and u11[v11.stat]

            if v11 and v3 and not i5.claimed and i5.progress < v11.goal then
                v4 = v11.goal - i5.progress
                v5 = {
                    kind = "quest",
                    icon = "ui_quests",
                    id = v11.id,
                    need = v4,
                    unit = v3.unit,
                    goal = v11.goal,
                    have = i5.progress,
                }
                v6 = if v13 then
                    ("%* → %*"):format(u10.more(v4, v3.unit), v13)
                else
                    if not v11.tier or v10 ~= 1 then
                        ("%* → DAILY QUEST"):format((u10.more(v4, v3.unit)))
                    else
                        ("%* → DAILY CHEST"):format((u10.more(v4, v3.unit)))
                v5.text = v6
                v6 = if not v11.tier or v10 ~= 1 then
                    ("+%* coins"):format(v11.coins)
                else
                    ("+%* coins"):format(v11.coins + (Progress.QUEST_BONUS.coins or 0))
                v5.sub = v6
                v5.effort = math.ceil(v4 / v3.perMatch)

                if not v9
                    or v5.effort < v9.effort
                    or v5.effort == v9.effort and v5.need < v9.need then
                    v9 = v5
                end
            end
        end
    end

    if v9 then
        table.insert(v8, v9)
    end

    v12, v7, v1 = Progress.passTier(a1.passXP or 0)

    if v12 < #Progress.PASS then
        local text
        v13 = math.max(1, v1 - v7)
        local v14 = Progress.PASS[v12 + 1]

        if v14 then
            local part = Progress.rewardHeadline(v14.free).part
            text = if not part then
                nil
            else
                if part.kind ~= "coins" then part.text else ("+%* coins"):format(part.amount)
        else
            text = nil
        end

        table.insert(
            v8,
            {
                kind = "pass",
                unit = "XP",
                icon = "ui_pass",
                id = ("tier_%*"):format(v12 + 1),
                need = v13,
                goal = v1,
                have = v7,
                text = ("%* TO PASS TIER %*"):format(("%* XP"):format(v13), v12 + 1),
                sub = if not text then nil else ("Free: %*"):format(text),
                effort = math.ceil(v13 / 150),
            }
        )
    end

    return v8
end

function u10.pick(a1, a2) -- Line: 177; upvalues: u10 (val), u17 (val); types: a2: boolean?
    local v1 = u10.candidates(a1, a2)
    table.sort(
        v1,
        function(a1, a2) -- Line: 179; upvalues: u17 (upval)
            if a1.effort ~= a2.effort then
                return a1.effort < a2.effort
            end

            return u17[a1.kind] < u17[a2.kind]
        end
    )

    return v1[1]
end

function u10.progress(a1) -- Line: 189; types: a1: table
    if a1.goal <= 0 then
        return 1
    end

    return (math.clamp(a1.have / a1.goal, 0, 1))
end

return table.freeze(u10)