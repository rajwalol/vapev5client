-- Script path: game:GetService("ReplicatedStorage").Shared.Advent
-- Decompile time: 37.98 ms

local v1, v2, v3, v4, v5
require(script.Parent.Progress)

local u223 = {}

function u223.lobbyPart(a1, a2) -- Line: 32; types: a1: table
    if type(a2) == "boolean" then
        for i, j in a1 do
            if j:IsA("BasePart") and j:GetAttribute("FrostFair") == a2 then
                return j
            end
        end
    end

    return nil
end

u223.START = 1796083200
u223.CHRISTMAS = u223.START + 2073600
u223.FINISH = u223.START + 3110400
u223.COUNT = 24
u223.GOLD_ID = 25
u223.TOTAL = 25
u223.WELCOME = 2
u223.LATE_EVERY = 3
u223.LATE_MAX = 6
u223.GOLD_NEEDS = 7
u223.FRIENDS_PER_DAY = 2
u223.FRIENDS_MAX = 6
local u21 = {
    {item = "spray_gingerbread", coins = 250},
    {item = "trail_snow", coins = 250},
    {item = "shot_snow", xpBoost = 900},
    {coins = 350, crate = "brawl"},
    {coins = 300, streakFreezes = 1},
    {item = "bed_frost", coins = 250},
    {item = "cape_giftwrap", coins = 600, crate = "brawl"},
    {coins = 400, xpBoost = 900},
    {coins = 250, crate = "brawl"},
    {item = "title_nicelist", coins = 300},
    {coins = 450, crate = "brawl"},
    {item = "bed_peppermint", coins = 750, coinBoost = 900},
    {coins = 400, streakFreezes = 1},
    {item = "weapon_candy"},
    {item = "kill_frost", coins = 300},
    {coins = 500, xpBoost = 1800},
    {crate = "brawl", crateCount = 2},
    {item = "kill_giftpop", coins = 900, crate = "brawl", crateCount = 2},
    {coins = 450, crate = "brawl"},
    {coins = 600, coinBoost = 900},
    {item = "killmsg_naughty", coins = 350},
    {crate = "brawl", xpBoost = 1800},
    {coins = 700, crate = "brawl"},
    {item = "win_holidayfireworks", coins = 1200, crate = "brawl", crateCount = 2},
}
u223.REWARDS = u21
u223.GOLD = {item = "pskin_frostyclaus", coins = 1500, crate = "mythic"}

function u223.day(a1) -- Line: 117; types: a1: number
    return a1 // 86400
end

function u223.active(a1) -- Line: 121; upvalues: u223 (val); types: a1: number
    local v1 = false

    if u223.START <= a1 then
        v1 = a1 < u223.FINISH
    end

    return v1
end

local function count(a1) -- Line: 125; types: a1: table?
    local v1 = 0

    if a1 then
        for i in a1 do
            v1 = v1 + 1
        end
    end

    return v1
end

local function openedCount(a1) -- Line: 136; types: a1: table
    local AdventOpened = a1.AdventOpened
    local v1 = 0

    if AdventOpened then
        for i in AdventOpened do
            v1 = v1 + 1
        end
    end

    return v1
end

function u223.friendCount(a1) -- Line: 141; upvalues: u223 (val); types: a1: table
    local FRIENDS_MAX = u223.FRIENDS_MAX
    local AdventFriends = a1.AdventFriends
    local v1 = 0

    if AdventFriends then
        for i in AdventFriends do
            v1 = v1 + 1
        end
    end

    return (math.min(FRIENDS_MAX, v1))
end

function u223.welcome(a1) -- Line: 147; upvalues: u223 (val); types: a1: table
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = nil

    for i in a1.AdventDays, v3, v4 do
        v1 = tonumber(i)

        if v1 then
            if not v2 or v1 < v2 then
                v2 = v1
            end
        end
    end

    if not v2 then
        return 0
    end

    return u223.WELCOME
        + math.min(u223.LATE_MAX, (math.max(0, v2 - (u223.day(u223.START)))) // u223.LATE_EVERY)
end

function u223.earned(a1) -- Line: 162; upvalues: u223 (val); types: a1: table
    local AdventDays = a1.AdventDays
    local v1 = 0

    if AdventDays then
        for i in AdventDays do
            v1 = v1 + 1
        end
    end

    if v1 == 0 then
        return 0
    end

    return (math.min(u223.COUNT, v1 + u223.welcome(a1) + (u223.friendCount(a1))))
end

function u223.touch(a1, a2) -- Line: 171; upvalues: u223 (val); types: a1: table, a2: number
    if not u223.active(a2) then
        return false
    end

    local v1 = tostring((u223.day(a2)))

    if a1.AdventDays[v1] then
        return false
    end

    a1.AdventDays[v1] = true

    return true
end

function u223.addFriend(a1, a2, a3) -- Line: 185; upvalues: u223 (val); types: a1: table, a2: number, a3: number
    if u223.active(a3) and not (a2 <= 0) then
        local v1 = tostring(a2)

        if a1.AdventFriends[v1] ~= nil then
            return false
        end

        local v2 = u223.day(a3)
        local v3 = 0
        local v4 = 0

        for i, j in a1.AdventFriends do
            v3 = v3 + 1

            if j == v2 then
                v4 = v4 + 1
            end
        end

        if not (u223.FRIENDS_MAX <= v3) and not (u223.FRIENDS_PER_DAY <= v4) then
            a1.AdventFriends[v1] = v2
            return true
        end

        return false
    end

    return false
end

function u223.state(a1, a2) -- Line: 208; upvalues: u223 (val); types: a1: table, a2: number
    local v1
    local v2 = u223.active(a2)
    local v3 = {}

    if not a1 then
        return {
            openedCount = 0,
            available = 0,
            friends = 0,
            goldOpened = false,
            active = v2,
            opened = v3,
            friendsMax = u223.FRIENDS_MAX,
            goldReady = v2 and u223.CHRISTMAS <= a2,
            goldNeeds = u223.GOLD_NEEDS,
            nextAt = (u223.day(a2) + 1) * 86400,
            christmasAt = u223.CHRISTMAS,
            finishAt = u223.FINISH,
        }
    end

    for i, j in a1.AdventOpened or {} do
        v1 = tonumber(i)

        if v1 then
            v3[v1] = j
        end
    end

    local AdventOpened_2 = a1.AdventOpened
    local v4 = 0

    if AdventOpened_2 then
        for k in AdventOpened_2 do
            v4 = v4 + 1
        end
    end

    return {
        active = v2,
        opened = v3,
        openedCount = v4 + (if not a1.AdventGold then 0 else 1),
        available = if not v2 then 0 else math.max(0, (u223.earned(a1)) - v4),
        friends = u223.friendCount(a1),
        friendsMax = u223.FRIENDS_MAX,
        goldReady = v2 and u223.CHRISTMAS <= a2,
        goldNeeds = math.max(0, u223.GOLD_NEEDS - v4),
        goldOpened = a1.AdventGold == true,
        nextAt = (u223.day(a2) + 1) * 86400,
        christmasAt = u223.CHRISTMAS,
        finishAt = u223.FINISH,
    }
end

function u223.encode(a1) -- Line: 252; types: a1: table
    local v1 = table.clone(a1)
    local v2 = {}

    for i, j in a1.opened do
        v2[tostring(i)] = j
    end

    v1.opened = v2

    return v1
end

function u223.decode(a1) -- Line: 262
    if type(a1) == "table" and type(a1.opened) == "table" then
        local v1
        local v2 = table.clone(a1)
        local v3 = {}

        for i, j in a1.opened do
            v1 = tonumber(i)

            if v1 and type(j) == "number" then
                v3[v1] = j
            end
        end

        v2.opened = v3

        return v2
    end

    return nil
end

function u223.canOpen(a1, a2, a3) -- Line: 283; upvalues: u223 (val); types: a1: table, a2: number, a3: number
    if not u223.active(a3) then
        return false, "over"
    end

    if a2 == u223.GOLD_ID then
        if a1.AdventGold then
            return false, "opened"
        end

        if a3 < u223.CHRISTMAS then
            return false, "early"
        end

        local AdventOpened = a1.AdventOpened
        local v1 = 0

        if AdventOpened then
            for j in AdventOpened do
                v1 = v1 + 1
            end
        end

        if v1 < u223.GOLD_NEEDS then
            return false, "locked"
        end

        return true, nil
    end

    if a2 == math.floor(a2) and not (a2 < 1) and not (u223.COUNT < a2) then
        if a1.AdventOpened[tostring(a2)] ~= nil then
            return false, "opened"
        end

        local v2 = u223.earned(a1)
        local AdventOpened_2 = a1.AdventOpened
        local v3 = 0

        if AdventOpened_2 then
            for i in AdventOpened_2 do
                v3 = v3 + 1
            end
        end

        if v2 - v3 <= 0 then
            return false, "none"
        end

        return true, nil
    end

    return false, "bad"
end

function u223.open(a1, a2, a3)
    -- Line: 313
    -- upvalues: u223 (val), u21 (val)
    -- types: a1: table, a2: number, a3: number
    if a2 == u223.GOLD_ID then
        a1.AdventGold = true
        return u223.GOLD, u223.TOTAL
    end

    local AdventOpened = a1.AdventOpened
    local v1 = 0

    if AdventOpened then
        for i in AdventOpened do
            v1 = v1 + 1
        end
    end

    local v2 = v1 + 1
    a1.AdventOpened[tostring(a2)] = v2

    return u21[v2], v2
end

function u223.reward(a1) -- Line: 324; upvalues: u223 (val), u21 (val); types: a1: number
    if a1 == u223.TOTAL then
        return u223.GOLD
    end

    return u21[a1]
end

u223.PAD_RADIUS = 7
u223.TIER1_RADIUS = 4
u223.TIER2_RADIUS = 2
u223.REACH = 48
u223.CAMERA_EYE = Vector3.new(0, 19.200000762939453, 34.5)
u223.CAMERA_AT = Vector3.new(0, 5.099999904632568, 0)
u223.CAMERA_FOV = 55
local fromRGB = Color3.fromRGB
local v6 = {
    {wrap = fromRGB(214, 44, 52), ribbon = fromRGB(255, 208, 64)},
    {wrap = fromRGB(46, 160, 78), ribbon = fromRGB(226, 48, 56)},
    {wrap = fromRGB(52, 112, 224), ribbon = fromRGB(240, 244, 250)},
    {wrap = fromRGB(142, 70, 204), ribbon = fromRGB(255, 208, 64)},
}
local v7 = {12, 3, 19, 8, 22, 15, 1, 10, 24, 6, 17, 4, 21, 13, 9, 2, 18, 7, 23, 11, 5, 16, 20, 14}
local u225 = {}
local v8 = 0
local v9 = {
    {radius = 17.700000000000003, y = 0, size = 3, angles = {26, 48, 70, 92, 114}},
    {radius = 10.5, y = 3, size = 2.6, angles = {15, 44, 73, 102}},
    {radius = 5.1, y = 6, size = 2.4, angles = {22, 62, 100}},
}
local v10 = nil
local v11 = nil

for i, j in v9, v10, v11 do
    v1 = nil
    v2 = nil

    for k, n in j.angles, v1, v2 do
        for m, i5 in {-1, 1} do
            v8 = v8 + 1
            v3 = math.rad(n * i5)
            v4 = v7[v8]
            v5 = v6[(v4 - 1) % #v6 + 1]

            table.insert(
                u225,
                {
                    id = v4,
                    at = Vector3.new((math.sin(v3)) * j.radius, j.y, (math.cos(v3)) * j.radius),
                    turn = v4 * 37 % 50 - 25 + n * i5,
                    size = j.size,
                    wrap = v5.wrap,
                    ribbon = v5.ribbon,
                }
            )
        end
    end
end

table.insert(
    u225,
    {
        at = Vector3.new(0, 0, 17.700000762939453),
        turn = 0,
        size = 5.6,
        gold = true,
        id = u223.GOLD_ID,
        wrap = fromRGB(250, 190, 40),
        ribbon = fromRGB(222, 44, 50),
    }
)

table.sort(
    u225,
    function(a1, a2) -- Line: 406
        return a1.id < a2.id
    end
)

u223.PRESENTS = u225

function u223.inStep(a1, a2, a3) -- Line: 413; types: a1: number, a2: number, a3: number
    return a1 * a1 + a2 * a2 <= a3 * a3 + a3
end

function u223.present(a1) -- Line: 417; upvalues: u225 (val); types: a1: number
    return u225[a1]
end

return u223