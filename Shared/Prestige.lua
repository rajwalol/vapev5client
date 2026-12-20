-- Script path: game:GetService("ReplicatedStorage").Shared.Prestige
-- Decompile time: 17.73 ms

local Config = require(script.Parent.Config)
local u5 = {}
u5.TIERS = table.freeze({
    table.freeze({
        id = "stone",
        name = "Stone",
        minLevel = 1,
        icon = "*",
        code = "&7",
        bracketCode = "&8",
        color = Color3.fromRGB(170, 175, 186),
        bg = Color3.fromRGB(82, 86, 98),
        textColor = Color3.fromRGB(235, 238, 245),
    }),
    table.freeze({
        id = "iron",
        name = "Iron",
        minLevel = 10,
        icon = "*",
        code = "&f",
        bracketCode = "&7",
        color = Color3.fromRGB(235, 240, 248),
        bg = Color3.fromRGB(115, 122, 136),
        textColor = Color3.fromRGB(255, 255, 255),
    }),
    table.freeze({
        id = "gold",
        name = "Gold",
        minLevel = 25,
        icon = "*",
        code = "&6&l",
        bracketCode = "&e",
        color = Color3.fromRGB(255, 200, 56),
        bg = Color3.fromRGB(154, 108, 20),
        textColor = Color3.fromRGB(255, 232, 130),
    }),
    table.freeze({
        id = "diamond",
        name = "Diamond",
        minLevel = 50,
        icon = "*",
        code = "&b&l",
        bracketCode = "&3",
        color = Color3.fromRGB(78, 226, 255),
        bg = Color3.fromRGB(22, 108, 138),
        textColor = Color3.fromRGB(200, 250, 255),
    }),
    table.freeze({
        id = "emerald",
        name = "Emerald",
        minLevel = 75,
        icon = "*",
        code = "&a&l",
        bracketCode = "&2",
        color = Color3.fromRGB(72, 232, 126),
        bg = Color3.fromRGB(22, 114, 56),
        textColor = Color3.fromRGB(200, 255, 215),
    }),
    table.freeze({
        id = "sapphire",
        name = "Sapphire",
        minLevel = 100,
        icon = "*",
        code = "&9&l",
        bracketCode = "&1",
        color = Color3.fromRGB(92, 148, 255),
        bg = Color3.fromRGB(32, 62, 148),
        textColor = Color3.fromRGB(215, 232, 255),
    }),
    table.freeze({
        id = "ruby",
        name = "Ruby",
        minLevel = 150,
        icon = "*",
        code = "&c&l",
        bracketCode = "&4",
        color = Color3.fromRGB(255, 86, 98),
        bg = Color3.fromRGB(142, 26, 36),
        textColor = Color3.fromRGB(255, 218, 222),
    }),
    (table.freeze({
        id = "obsidian",
        name = "Obsidian",
        minLevel = 200,
        icon = "*",
        code = "&d&l",
        bracketCode = "&5",
        color = Color3.fromRGB(214, 120, 255),
        bg = Color3.fromRGB(96, 32, 136),
        textColor = Color3.fromRGB(250, 222, 255),
    })),
})

function u5.displayLevel(a1) -- Line: 124; types: a1: number?
    if type(a1) == "number" and a1 == a1 and math.abs(a1) ~= (1 / 0) then
        return (math.max(1, (math.floor(a1))))
    end

    return 1
end

function u5.tierOf(a1) -- Line: 132; upvalues: u5 (val); types: a1: number?
    local v1 = u5.displayLevel(a1)
    local v2 = u5.TIERS[1]

    for i, j in u5.TIERS do
        if not (j.minLevel <= v1) then
            break
        end

        v2 = j
    end

    return v2
end

function u5.nextTier(a1) -- Line: 146; upvalues: u5 (val); types: a1: number?
    local v1 = u5.displayLevel(a1)

    for i, j in u5.TIERS do
        if v1 < j.minLevel then
            return j
        end
    end

    return nil
end

function u5.chatTag(a1) -- Line: 157; upvalues: u5 (val); types: a1: number?
    if type(a1) == "number" and a1 == a1 and math.abs(a1) ~= (1 / 0) then
        local v1 = u5.displayLevel(a1)
        local v2 = u5.tierOf(v1)

        return (("%*[%*%*%*&r%*]"):format(v2.bracketCode, v2.code, v1, v2.icon, v2.bracketCode))
    end

    return "&8[&7?&8]"
end

u5.MILESTONES = table.freeze({
    [5] = table.freeze({coins = 200, crate = "brawl", milestone = "Lv. 5 Milestone"}),
    [10] = table.freeze({
        coins = 500,
        crate = "brawl",
        crateCount = 2,
        rentalTickets = 1,
        milestone = "Iron Prestige",
    }),
    [15] = table.freeze({coins = 350, crate = "brawl", milestone = "Lv. 15 Milestone"}),
    [20] = table.freeze({coins = 500, crate = "brawl", milestone = "Lv. 20 Milestone"}),
    [25] = table.freeze({
        coins = 1000,
        crate = "brawl",
        crateCount = 2,
        item = "title_prestige_gold",
        milestone = "Gold Prestige",
    }),
    [50] = table.freeze({
        coins = 2000,
        crate = "brawl",
        crateCount = 2,
        item = "title_prestige_diamond",
        rentalTickets = 2,
        milestone = "Diamond Prestige",
    }),
    [75] = table.freeze({
        coins = 3000,
        crate = "brawl",
        crateCount = 2,
        item = "title_prestige_emerald",
        milestone = "Emerald Prestige",
    }),
    [100] = table.freeze({
        coins = 5000,
        crate = "brawl",
        crateCount = 2,
        item = "title_prestige_sapphire",
        milestone = "Sapphire Prestige",
    }),
    [150] = table.freeze({
        coins = 7500,
        crate = "brawl",
        crateCount = 2,
        item = "title_prestige_ruby",
        milestone = "Ruby Prestige",
    }),
    [200] = table.freeze({
        coins = 10000,
        crate = "mythic",
        crateCount = 1,
        item = "title_prestige_obsidian",
        milestone = "Obsidian Prestige",
    }),
})

function u5.levelCoins(a1) -- Line: 235; upvalues: Config (val); types: a1: number
    local v1 = math.max(1, (math.floor(a1)))
    local level = Config.level

    return (math.min(level.coinsCap, (math.floor((level.coinsBase + level.coinsLinear * v1 + level.coinsSquare * v1 * v1) / 25 + 0.5)) * 25))
end

function u5.unpaidLevels(a1, a2) -- Line: 245; types: a1: number, a2: number
    local v1 = {}

    for i = math.max(0, (math.floor(a1))) + 1, (math.floor(a2)) do
        table.insert(v1, i)
    end

    return v1
end

function u5.levelReward(a1) -- Line: 256; upvalues: u5 (val); types: a1: number
    local v1 = math.max(1, (math.floor(a1)))
    local v2 = u5.levelCoins(v1)
    local v3 = u5.MILESTONES[v1]

    if v3 then
        return {
            coins = v2 + v3.coins,
            crate = v3.crate,
            crateCount = v3.crateCount,
            item = v3.item,
            rentalTickets = v3.rentalTickets,
            milestone = v3.milestone,
        }
    end

    v3 = nil

    if v1 % 5 == 0 then
        v3 = "brawl"
    end

    return {coins = v2, crate = v3, crateCount = if not v3 then nil else 1}
end

return table.freeze(u5)