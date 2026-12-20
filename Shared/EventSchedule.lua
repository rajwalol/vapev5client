-- Script path: game:GetService("ReplicatedStorage").Shared.EventSchedule
-- Decompile time: 12.28 ms

local u0 = {ANCHOR_KEY = "special_gamemodes", PERIOD = 259200}
local fromRGB = Color3.fromRGB
u0.LIVE_FEATURED = table.freeze({
    id = "knockout",
    name = "1V1 KNOCKOUT",
    line = "8-player 1v1 bracket tournament",
    subline = "1st: 1,200c + Mythic Crate + Title · 2nd: 400c + Brawl Crate · +75c/win",
    poster = "solo",
    modeId = "knockout",
    playable = true,
    kind = "8P BRACKET",
    cta = "PLAY KNOCKOUT",
    color = fromRGB(255, 196, 36),
    facts = table.freeze({"1ST: 1,200c + CRATE", "100% HUMANS", "+75c / WIN"}),
})
u0.TWENTY = table.freeze({
    id = "20v20",
    name = "20 VS 20",
    line = "Two armies, two giant islands",
    poster = "20v20",
    modeId = "20v20",
    playable = true,
    kind = "40 PLAYERS",
    cta = "PLAY 20 VS 20",
    color = fromRGB(170, 180, 255),
    facts = table.freeze({"RED VS BLUE", "GIANT ISLANDS", "NEW"}),
})
u0.BRIDGE = table.freeze({
    id = "bridge",
    name = "THE BRIDGE",
    line = "Build across. Dive into their goal!",
    poster = "4v4",
    modeId = "bridge_1v1",
    partnerId = "bridge_2v2",
    playable = true,
    kind = "NEW",
    cta = "1V1",
    color = fromRGB(78, 232, 251),
    facts = table.freeze({"FAST RESPAWNS", "SAME GEAR"}),
})
u0.LIVE = table.freeze({u0.BRIDGE, u0.TWENTY, u0.LIVE_FEATURED})

function u0.live(a1) -- Line: 95; upvalues: u0 (val)
    for i, j in u0.LIVE do
        if j.modeId == a1 then
            return j
        end

        if j.partnerId ~= nil and j.partnerId == a1 then
            return j
        end
    end

    return nil
end

u0.LIST = table.freeze({
    table.freeze({
        id = "rush",
        name = "RUSH",
        line = "Fast forges, free upgrades",
        poster = "solo",
        color = fromRGB(255, 214, 40),
    }),
    table.freeze({
        id = "lucky",
        name = "LUCKY BLOCKS",
        line = "Break Lucky Blocks for loot",
        poster = "doubles",
        color = fromRGB(255, 150, 40),
    }),
    table.freeze({
        id = "voidless",
        name = "VOIDLESS",
        line = "The void throws you back",
        poster = "squads",
        color = fromRGB(200, 120, 255),
    }),
    (table.freeze({
        id = "swappage",
        name = "SWAPPAGE",
        line = "Swap places every 30s",
        poster = "doubles",
        color = fromRGB(255, 110, 220),
    })),
})

function u0.anchor(a1, a2) -- Line: 137; upvalues: u0 (val); types: a1: table, a2: number?
    if type(a2) == "number" and a2 > 0 then
        return a2
    end

    for i, j in a1 do
        if type(j) == "table"
            and j.key == u0.ANCHOR_KEY
            and type(j.fallbackStart) == "number" then
            return j.fallbackStart
        end
    end

    return 0
end

function u0.slot(a1, a2) -- Line: 150; upvalues: u0 (val); types: a1: number, a2: number
    local LIST = u0.LIST
    local v1 = a1 + a2 * u0.PERIOD

    return {
        event = LIST[a2 % #LIST + 1],
        start = v1,
        finish = v1 + u0.PERIOD,
        turn = a2,
    }
end

function u0.upcoming(a1, a2, a3) -- Line: 163; upvalues: u0 (val); types: a1: number, a2: number, a3: number
    if a1 <= 0 then
        return {}
    end

    local v1 = if not (a2 < a1) then math.floor((a2 - a1) / u0.PERIOD) else 0
    local v2 = {}
    local v3 = a3 - 1

    for i = 0, v3 do
        table.insert(v2, (u0.slot(a1, v1 + i)))
    end

    return v2
end

function u0.countdown(a1, a2) -- Line: 176; types: a1: number, a2: number
    local v1 = math.floor(a1 - a2)

    if v1 <= 0 then
        return "now"
    end

    local v2 = v1 // 86400
    local v3 = v1 % 86400 // 3600
    local v4 = v1 % 3600 // 60

    if v2 > 0 then
        return (("in %*d %*h"):format(v2, v3))
    end

    if v3 > 0 then
        return (("in %*h %*m"):format(v3, v4))
    end

    return (("in %*m"):format((math.max(1, v4))))
end

local u91 = {"SUNDAY", "MONDAY", "TUESDAY", "WEDNESDAY", "THURSDAY", "FRIDAY", "SATURDAY"}
local u99 = {"JAN", "FEB", "MAR", "APR", "MAY", "JUN", "JUL", "AUG", "SEP", "OCT", "NOV", "DEC"}

local function dayOf(a1, a2) -- Line: 194; types: a1: number, a2: number
    return (a1 + a2) // 86400
end

function u0.weekday(a1, a2) -- Line: 199; upvalues: u91 (val); types: a1: number, a2: number?
    return u91[((a1 + (a2 or 0)) // 86400 + 4) % 7 + 1]
end

function u0.date(a1, a2) -- Line: 203; upvalues: u99 (val); types: a1: number, a2: number?
    local v1 = os.date("!*t", (math.floor(a1 + (a2 or 0))))
    return (("%* %*"):format(u99[v1.month], v1.day))
end

function u0.when(a1, a2, a3) -- Line: 210; upvalues: u0 (val); types: a1: number, a2: number, a3: number?
    if a1 <= a2 then
        return "LIVE NOW"
    end

    local v1 = (a1 + (a3 or 0)) // 86400 - (a2 + (a3 or 0)) // 86400

    if v1 <= 0 then
        return "COMING TODAY"
    end

    if v1 == 1 then
        return "COMING TOMORROW"
    end

    if v1 < 7 then
        return (("COMING THIS %*"):format((u0.weekday(a1, a3))))
    end

    return (("COMING %*"):format((u0.date(a1, a3))))
end

return table.freeze(u0)