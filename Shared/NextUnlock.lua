-- Script path: game:GetService("ReplicatedStorage").Shared.NextUnlock
-- Decompile time: 21.92 ms

local Config = require(script.Parent.Config)
local Progress = require(script.Parent.Progress)
local u10 = {
    KEY = "l2_next_unlock",
    ARM = "test",
    XP_PER_MATCH = 150,
    WIN_RATE = 0.5,
    DELAY = 0.45,
    GROW = 1.1,
}
local u17 = {game = {unit = "GAME", perMatch = 1}}
u17.win = {unit = "WIN", perMatch = u10.WIN_RATE}
u17.kill = {unit = "KILL", perMatch = 3}
u17.finalKill = {unit = "FINAL KILL", perMatch = 1}
u17.bed = {unit = "BED", perMatch = 0.6}
local u24 = {pass = 1, crate = 2, quest = 3}

local function plural(a1, a2) -- Line: 68; types: a1: number, a2: string
    if a1 == 1 then
        return a2
    end

    if string.sub(a2, -2) == "CH" then
        return (("%*ES"):format(a2))
    end

    return (("%*S"):format(a2))
end

function u10.matchesLabel(a1) -- Line: 76; types: a1: number
    return (("~%* %*"):format(a1, if a1 ~= 1 then "MATCHES" else "MATCH"))
end

function u10.avgXp(a1, a2) -- Line: 82; upvalues: u10 (val), Config (val); types: a1: number?, a2: number?
    return (math.max(Config.rewards.game.xp, (math.floor(((if type(a1) ~= "number" then u10.XP_PER_MATCH else if not (a1 > 0) then u10.XP_PER_MATCH else a1) + u10.XP_PER_MATCH) / 2 * (if type(a2) ~= "number" then 1 else if not (a2 > 0) then 1 else a2)))))
end

local function notable(a1) -- Line: 90
    local v1 = true

    if a1.item == nil then
        v1 = true

        if a1.crate == nil then
            v1 = true

            if not (0 < (a1.xpBoost or 0)) then
                v1 = 0 < (a1.coinBoost or 0)
            end
        end
    end

    return v1
end

local function passUnlock(a1, a2, a3)
    -- Line: 94
    -- upvalues: Progress (val), u10 (val)
    -- types: a1: number, a2: number, a3: number
    local free, v1
    local v2 = Progress.passTier(a1)
    local v3 = nil
    local v4 = v2 + 1
    local v5 = #Progress.PASS

    for i = v4, v5 do
        free = Progress.PASS[i].free
        v1 = true

        if free.item == nil then
            v1 = true

            if free.crate == nil then
                v1 = true

                if not (0 < (free.xpBoost or 0)) then
                    v1 = 0 < (free.coinBoost or 0)
                end
            end
        end

        if v1 then
            v3 = i
            break
        end
    end

    if not v3 and v2 < #Progress.PASS then
        v3 = v2 + 1
    end

    if not v3 then
        return nil
    end

    local v6 = Progress.rewardHeadline(Progress.PASS[v3].free)
    local part = v6.part
    v4 = Progress.passTierTotal(v3)
    v1 = math.max(1, v4 - a1)
    local v7 = math.max(1, (math.ceil(v1 / a3)))
    local v8 = Progress.passTierTotal(v2)
    v2 = math.max(1, v4 - v8)
    local name = if not part or part.kind ~= "coins" then
        v6.name
    else
        ("+%* coins"):format(part.amount)
    local ref = if not part then nil else if part.kind ~= "crate" then nil else part.ref

    return {
        kind = "pass",
        unit = "XP",
        target = ("tier_%*"):format(v3),
        matches = v7,
        need = v1,
        title = u10.matchesLabel(v7),
        sub = ("Tier %*: %*"):format(v3, name),
        icon = if not ref then if not part then "ui_pass" else part.icon else ("ui_crate_%*"):format(ref),
        crate = ref,
        fallback = if not part then "ui_pass" else part.icon,
        before = math.clamp((a1 - a2 - v8) / v2, 0, 1),
        after = math.clamp((a1 - v8) / v2, 0, 1),
        gained = a2,
    }
end

function u10.candidates(a1, a2, a3, a4)
    -- Line: 139
    -- upvalues: u10 (val), passUnlock (val), Progress (val), u17 (val)
    -- types: a2: number?, a3: number?, a4: boolean?
    local v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}

    if not a1 then
        return v9
    end

    local v10 = u10.avgXp(a2, a3)
    local v11 = if type(a3) ~= "number" then 1 else if not (a3 > 0) then 1 else a3
    local v12 = if type(a2) ~= "number" or not (a2 > 0) then 0 else math.floor(a2 * v11)
    v11 = passUnlock(a1.passXP or 0, v12, v10)

    if v11 then
        table.insert(v9, v11)
    end

    local crates = a1.crates

    if crates then
        for i, j in Progress.CRATES do
            if not crates.claimed[j.id] and crates.wins < j.wins then
                v11 = j.wins - crates.wins
                v3 = {
                    kind = "crate",
                    unit = "WIN",
                    gained = 0,
                    target = j.id,
                    matches = math.max(1, (math.ceil(v11 / u10.WIN_RATE))),
                    need = v11,
                    title = ("%* MORE %*"):format(v11, if v11 ~= 1 then "WINS" else "WIN"),
                }
                v4 = if not j.key then
                    ("%*: %* coins"):format(j.name, j.coins[1])
                else
                    ("%*: Brawl Key + %* coins"):format(j.name, j.coins[1])
                v3.sub = v4
                v3.icon = ("ui_crate_%*"):format(j.key or j.id)
                v3.crate = j.id
                v3.fallback = j.icon
                v3.before = math.clamp((if not a4 then crates.wins else crates.wins - 1) / j.wins, 0, 1)
                v3.after = math.clamp(crates.wins / j.wins, 0, 1)
                v3.segments = j.wins

                table.insert(v9, v3)
                break
            end
        end
    end

    v12 = nil
    v10 = 0

    for k, n in a1.quests or {} do
        v1 = Progress.quest(n.id)

        if v1 and v1.tier and n.progress < v1.goal then
            v10 = v10 + 1
        end
    end

    local quests_2 = a1.quests or {}
    local v13 = nil
    local v14 = nil

    for m, i5 in quests_2, v13, v14 do
        v1 = Progress.quest(i5.id)
        v2 = v1 and u17[v1.stat]

        if v1 and v2 and not i5.claimed and i5.progress < v1.goal then
            v3 = v1.goal - i5.progress
            v4 = math.max(1, (math.ceil(v3 / v2.perMatch)))
            v6 = if not (v2.unit == "GAME") then
                u10.matchesLabel(v4)
            else
                ("%* MORE %*"):format(v3, if v3 ~= 1 then "MATCHES" else "MATCH")
            v7 = {
                kind = "quest",
                icon = "ui_quests",
                fallback = "ui_quests",
                gained = 0,
                target = v1.id,
                matches = v4,
                need = v3,
                unit = v2.unit,
                title = v6,
            }
            v8 = if not v1.tier then
                if not v5 then
                    ("%*: +%* coins"):format(v1.name, v1.coins)
                else
                    ("Daily quest: +%* coins"):format(v1.coins)
            else
                if v10 == 1 then
                    ("Daily Chest: +%* coins"):format(v1.coins + (Progress.QUEST_BONUS.coins or 0))
                else
                    if not v5 then
                        ("%*: +%* coins"):format(v1.name, v1.coins)
                    else
                        ("Daily quest: +%* coins"):format(v1.coins)
            v7.sub = v8
            v7.before = math.clamp((if v2.unit ~= "GAME" then i5.progress else i5.progress - 1) / v1.goal, 0, 1)
            v7.after = math.clamp(i5.progress / v1.goal, 0, 1)
            v7.segments = if not (v1.goal <= 12) then nil else v1.goal

            if not v12
                or v7.matches < v12.matches
                or v7.matches == v12.matches and v7.need < v12.need then
                v12 = v7
            end
        end
    end

    if v12 then
        table.insert(v9, v12)
    end

    return v9
end

function u10.pick(a1, a2, a3, a4)
    -- Line: 230
    -- upvalues: u10 (val), u24 (val)
    -- types: a2: number?, a3: number?, a4: boolean?
    local v1 = u10.candidates(a1, a2, a3, a4)
    table.sort(
        v1,
        function(a1, a2) -- Line: 232; upvalues: u24 (upval)
            if a1.matches ~= a2.matches then
                return a1.matches < a2.matches
            end

            return u24[a1.kind] < u24[a2.kind]
        end
    )

    return v1[1]
end

function u10.shouldExpose(a1, a2) -- Line: 242; types: a1: boolean
    local v1 = false

    if a1 == true then
        v1 = a2 ~= nil
    end

    return v1
end

function u10.shows(a1, a2) -- Line: 247; upvalues: u10 (val); types: a1: string?, a2: boolean
    local v1 = false

    if a1 == u10.ARM then
        v1 = a2 == true
    end

    return v1
end

function u10.animated(a1, a2, a3) -- Line: 252; upvalues: u10 (val); types: a1: number, a2: number, a3: number
    if a3 <= u10.DELAY then
        return a1
    end

    local v1 = 1 - (1 - (math.clamp((a3 - u10.DELAY) / u10.GROW, 0, 1))) ^ 3

    return a1 + (a2 - a1) * v1
end

return table.freeze(u10)