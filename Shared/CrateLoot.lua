-- Script path: game:GetService("ReplicatedStorage").Shared.CrateLoot
-- Decompile time: 28.87 ms

local v1
local CapeCrates = require(script.Parent.CapeCrates)
local Catalog = require(script.Parent.Catalog)
local Monetization = require(script.Parent.Monetization)
local Progress = require(script.Parent.Progress)
local Store = require(script.Parent.Store)
local u247 = {MULTI_DROPS = 3, MULTI_ITEM_CHANCE = 0.35, MULTI_ARM = "test"}
u247.RARITIES = table.freeze({"mythic", "legendary", "epic", "rare", "uncommon", "common"})
local u251 = {
    mythic = 0,
    legendary = 1,
    epic = 2,
    rare = 3,
    uncommon = 4,
    common = 5,
}
u247.CATEGORY = table.freeze({
    playerSkin = {name = "Skin", icon = "icon_armor_diamond"},
    weapon = {name = "Weapon Skin", icon = "icon_sword_diamond"},
    killMessage = {name = "Kill Message", icon = "ui_kill"},
    killEffect = {name = "Kill Effect", icon = "ui_kill"},
    bedBreak = {name = "Bed Break", icon = "ui_bed_break"},
    bed = {name = "Bed", icon = "icon3d_bed_red"},
    cape = {name = "Cape", icon = "ui_cosmetics"},
    hat = {name = "Hat", icon = "icon_armor_iron"},
    trail = {name = "Trail", icon = "ui_gadget"},
    balloon = {name = "Balloon", icon = "ui_party"},
    winEffect = {name = "Win Effect", icon = "ui_win"},
    shot = {name = "Projectile Trail", icon = "ui_gadget"},
    spray = {name = "Spray", icon = "ui_cosmetics"},
    emote = {name = "Emote", icon = "ui_emote"},
    gadget = {name = "Lobby Gadget", icon = "ui_gadget"},
    title = {name = "Title", icon = "ui_badges"},
    kit = {name = "Kit", icon = "ui_kit_archer"},
    skin = {name = "Kit Skin", icon = "ui_kit_archer"},
})

local function spinLine(a1) -- Line: 74; upvalues: Monetization (val); types: a1: string
    local v1 = Monetization.product(a1)

    if a1 == "luckySpin3" and v1 then
        return (("%* cosmetics you don't own. Never a repeat."):format(v1.spins))
    end

    return "1 Epic or Legendary cosmetic you don't own."
end

local u223 = {}
local v2 = nil
local v3 = nil

for i, j in CapeCrates.ALL, v2, v3 do
    v1 = j.id == "epic_cape_chest"
    table.insert(
        u223,
        {
            kind = "chest",
            id = j.id,
            name = if not v1 then "Basic Crate" else "Epic Crate",
            short = if not v1 then "BASIC" else "EPIC",
            line = ("A cape, hat or balloon. Dupes refund %* Coins."):format((CapeCrates.refund(j))),
            art = if not v1 then "ui_chest_cosmetic" else "ui_chest_epic",
        }
    )
end

v3 = {
    id = "luckySpin3",
    kind = "spin",
    name = "Lucky Spin",
    short = "LUCKY x3",
    art = "ui_chest_cosmetic",
}
local luckySpin3 = Monetization.product("luckySpin3")
v3.line = if not luckySpin3 then
    "1 Epic or Legendary cosmetic you don't own."
else
    ("%* cosmetics you don't own. Never a repeat."):format(luckySpin3.spins)

table.insert(u223, v3)

v3 = {
    id = "mythicKey",
    kind = "spin",
    name = "Mythic Key",
    short = "MYTHIC",
    art = "ui_chest_epic",
}
Monetization.product("mythicKey")

v3.line = "1 Epic or Legendary cosmetic you don't own."
table.insert(u223, v3)

v2 = nil
v3 = nil

for k, n in Progress.CRATES, v2, v3 do
    table.insert(
        u223,
        {
            kind = "win",
            id = n.id,
            name = n.name,
            short = string.upper((string.gsub(n.name, "%s*Crate$", ""))),
            line = ("Win %* %* this window to open it."):format(n.wins, if n.wins ~= 1 then "matches" else "match"),
            art = "ui_crate_" .. n.id,
        }
    )
end

u247.SOURCES = table.freeze(u223)

function u247.source(a1) -- Line: 122; upvalues: u223 (val); types: a1: string
    for i, j in u223 do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

local function rank(a1) -- Line: 138; upvalues: u251 (val); types: a1: string
    return u251[a1] or 5
end

local function sortLoot(a1) -- Line: 142; upvalues: Catalog (val), u251 (val); types: a1: table
    local id, name, v1
    local u26 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        v1 = Catalog.get(j.id)
        id = j.id
        name = if not v1 then j.id else v1.name
        u26[id] = name
    end

    table.sort(
        a1,
        function(a1, a2) -- Line: 148; upvalues: u251 (upval), u26 (val)
            local rarity = a1.rarity
            local v1 = u251[rarity] or 5
            local rarity_2 = a2.rarity

            if v1 == (u251[rarity_2] or 5) then
                if 1e-09 < (math.abs(a1.chance - a2.chance)) then
                    return a1.chance < a2.chance
                end

                return u26[a1.id] < u26[a2.id]
            end

            local rarity_3 = a1.rarity
            local v2 = u251[rarity_3] or 5
            local rarity_4 = a2.rarity

            return v2 < (u251[rarity_4] or 5)
        end
    )
end

local function winPool(a1) -- Line: 159; upvalues: Catalog (val); types: a1: table
    local v1 = {}

    for i, j in Catalog.all() do
        if j.coins
            and j.slot ~= "kit"
            and j.slot ~= "skin"
            and not j.free
            and not a1[j.id] then
            table.insert(v1, j.id)
        end
    end

    return v1
end

function u247.winDrops(a1, a2) -- Line: 169; upvalues: u247 (val), Progress (val); types: a2: string?
    if a2 ~= u247.MULTI_ARM then
        return {if not a1.item then 0 else Progress.CRATE_ITEM_CHANCE}
    end

    local v1 = {}

    for i = 1, u247.MULTI_DROPS do
        table.insert(v1, if i ~= 1 then u247.MULTI_ITEM_CHANCE else if a1.id == "wood" then u247.MULTI_ITEM_CHANCE else 1)
    end

    return v1
end

function u247.winCoins(a1, a2) -- Line: 180; upvalues: u247 (val); types: a2: string?
    if a2 == u247.MULTI_ARM then
        return (math.max(1, a1.coins[1] // 2)), (math.max(1, a1.coins[2] // 2))
    end

    return a1.coins[1], a1.coins[2]
end

local function winItemChance(a1, a2) -- Line: 189; types: a1: table, a2: number
    local v1, v2, v3, v4, v5, v6

    if a2 <= 0 then
        return 0
    end

    local v7 = {[0] = 1}
    local v8 = 0
    local v9 = nil
    local v10 = nil

    for i, j in a1, v9, v10 do
        v6 = {}
        v1 = nil
        v2 = nil

        for k, n in v7, v1, v2 do
            v3 = a2 - k

            if v3 <= 0 then
                v6[k] = (v6[k] or 0) + n
            elseif not (j <= 0) then
                v5 = v6[k] or 0
                v6[k] = v5 + n * (1 - j)
                v8 = v8 + n * j / v3
                v4 = k + 1
                v6[v4] = (v6[k + 1] or 0) + n * j * (v3 - 1) / v3
            else
                v6[k] = (v6[k] or 0) + n
            end
        end

        v7 = v6
    end

    return v8
end

function u247.loot(a1, a2, a3)
    -- Line: 212
    -- upvalues: CapeCrates (val), Monetization (val), Catalog (val), Store (val), Progress (val), winPool (val)
    -- upvalues: winItemChance (val), u247 (val), sortLoot (val)
    -- types: a1: table, a2: table, a3: string?
    local v1, v2, v3
    local v4 = {}

    if a1.kind == "chest" then
        v1 = CapeCrates.get(a1.id)

        if v1 then
            v2 = nil
            v3 = nil

            for i6, i7 in v1.drops, v2, v3 do
                table.insert(
                    v4,
                    {
                        id = i7.id,
                        rarity = i7.rarity,
                        chance = CapeCrates.chance(v1, i7.id),
                        owned = a2[i7.id] == true,
                    }
                )
            end
        end
    else
        local v5

        if a1.kind ~= "spin" then
            v1 = Progress.crate(a1.id)

            if v1 then
                v5 = winPool(a2)
                v2 = winItemChance(u247.winDrops(v1, a3), #v5)

                if v2 > 0 then
                    local v6

                    for i, j in v5 do
                        v6 = Catalog.get(j)
                        table.insert(
                            v4,
                            {owned = false, id = j, rarity = v6.rarity, chance = v2}
                        )
                    end
                end
            end
        else
            v1 = Monetization.product(a1.id)

            if v1 then
                local weights = v1.weights
                v2 = {}

                for k, n in Catalog.all() do
                    if Store.cosmetic(n) then
                        table.insert(
                            v2,
                            {id = n.id, rarity = n.rarity}
                        )
                    end
                end

                v3 = Monetization.cosmeticPool(v2, a2, weights)
                v2 = Monetization.drawChances(v3, weights, Monetization.draws(a1.id))

                for m, i5 in v3 do
                    v5 = v2[i5.id] or 0

                    if v5 > 0 then
                        table.insert(
                            v4,
                            {owned = false, id = i5.id, rarity = i5.rarity, chance = v5}
                        )
                    end
                end
            end
        end
    end

    sortLoot(v4)

    return v4
end

function u247.rarityOdds(a1) -- Line: 262; upvalues: u247 (val); types: a1: table
    local v1 = 0
    local v2 = {}

    for i, j in a1 do
        v1 = v1 + j.chance
        v2[j.rarity] = (v2[j.rarity] or 0) + j.chance
    end

    local v3 = {}

    for k, n in u247.RARITIES do
        if 0 < (v2[n] or 0) and v1 > 0 then
            table.insert(
                v3,
                {rarity = n, chance = v2[n] / v1}
            )
        end
    end

    return v3
end

function u247.restricted(a1, a2) -- Line: 278; types: a1: table, a2: boolean
    return a2 and a1.kind ~= "win"
end

function u247.percent(a1) -- Line: 282; types: a1: number
    local v1 = a1 * 100

    if v1 <= 0 then
        return "0%"
    end

    if v1 >= 99.995 then
        return "100%"
    end

    if v1 < 0.01 then
        return "<0.01%"
    end

    local v2 = if not (v1 >= 1) then string.format("%.2f", v1) else string.format("%.1f", v1)

    return string.gsub(v2, "%.0+$", "") .. "%"
end

return table.freeze(u247)