-- Script path: game:GetService("ReplicatedStorage").Shared.TwentyVTwenty
-- Decompile time: 6.77 ms

local FourVFour = require(script.Parent.FourVFour)
local u5 = {MODE_ID = "20v20"}
u5.MAPS = table.freeze({"compass20", "oldtown20"})
u5.TEAMS = 2
u5.PER_TEAM = 20
u5.CAPACITY = u5.TEAMS * u5.PER_TEAM
u5.FORGES = 4
u5.ITEM_SHOPS = 3
u5.UPGRADE_SHOPS = 2
u5.HUMAN_SHARE = 1
u5.STAGING = table.freeze({countdown = 30})

function u5.humanCap(a1) -- Line: 45; upvalues: u5 (val); types: a1: number?
    local v1 = math.floor(u5.CAPACITY * u5.HUMAN_SHARE + 1e-09)

    if a1 and a1 > 0 then
        v1 = math.min(v1, a1)
    end

    return (math.max(1, v1))
end

function u5.assignTeams(a1) -- Line: 56; upvalues: FourVFour (val), u5 (val); types: a1: table
    return FourVFour.assignTeams(a1, u5.TEAMS, u5.PER_TEAM)
end

u5.SQUADS_FORGE_RATE = 1.5
u5.SQUADS_PER_TEAM = 4
u5.FORGE_RATE = u5.SQUADS_FORGE_RATE * (u5.PER_TEAM / u5.FORGES) / u5.SQUADS_PER_TEAM
u5.ISLAND_SUPPLY = table.freeze({players = 16, diamond = 4, emerald = 3.5})
u5.UPGRADE_PRICE = 3
u5.BASE_RADIUS = 42
u5.REWARD_KILLS = 25
u5.EVENTS = table.freeze({
    table.freeze({at = 150, id = "diamond2"}),
    table.freeze({at = 270, id = "emerald2"}),
    table.freeze({at = 390, id = "diamond3"}),
    table.freeze({at = 480, id = "emerald3"}),
    table.freeze({at = 540, id = "bedgone"}),
    table.freeze({at = 720, id = "suddendeath"}),
    (table.freeze({at = 900, id = "gameend"})),
})
u5.JOIN = table.freeze({
    cutoff = 450,
    arriveGrace = 45,
    resultAfter = 180,
    botCalm = 5,
    botClear = 24,
})

function u5.forgeCells(a1) -- Line: 143; types: a1: table
    local v1 = {a1.generator}

    if type(a1.forges) == "table" then
        for i, j in a1.forges do
            table.insert(v1, j)
        end
    end

    return v1
end

function u5.shopStands(a1, a2) -- Line: 154; types: a1: table, a2: string
    local v1 = {
        if a2 ~= "item" then
            {cell = a1.upgradeShop, facing = a1.upgradeShopFacing}
        else
            {cell = a1.itemShop, facing = a1.itemShopFacing},
    }

    if type(a1.extraShops) == "table" then
        for i, j in a1.extraShops do
            if j.kind == a2 then
                table.insert(
                    v1,
                    {cell = j.cell, facing = j.facing}
                )
            end
        end
    end

    return v1
end

function u5.isMode(a1) -- Line: 179; upvalues: u5 (val)
    return a1 == u5.MODE_ID
end

function u5.isMap(a1) -- Line: 183; upvalues: u5 (val)
    local v1 = false

    if type(a1) == "string" then
        v1 = table.find(u5.MAPS, a1) ~= nil
    end

    return v1
end

return table.freeze(u5)