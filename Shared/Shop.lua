-- Script path: game:GetService("ReplicatedStorage").Shared.Shop
-- Decompile time: 13.83 ms

local function offer(a1) -- Line: 28; types: a1: table
    return table.freeze(a1)
end

local v1 = {
    {
        id = "blocks",
        name = "Blocks",
        icon = "block_wool",
        offers = {
            table.freeze({
                id = "wool",
                kind = "item",
                item = "wool",
                count = 16,
                cost = 4,
                currency = "iron",
            }),
            table.freeze({
                id = "clay",
                kind = "item",
                item = "clay",
                count = 16,
                cost = 12,
                currency = "iron",
            }),
            table.freeze({
                id = "glass",
                kind = "item",
                item = "glass",
                count = 8,
                cost = 6,
                currency = "iron",
            }),
            table.freeze({
                id = "blastglass",
                kind = "item",
                item = "blastglass",
                count = 4,
                cost = 12,
                currency = "iron",
            }),
            table.freeze({
                id = "endstone",
                kind = "item",
                item = "endstone",
                count = 12,
                cost = 24,
                currency = "iron",
            }),
            table.freeze({
                id = "stonebrick",
                kind = "item",
                item = "stonebrick",
                count = 16,
                cost = 20,
                currency = "iron",
            }),
            table.freeze({
                id = "ladder",
                kind = "item",
                item = "ladder",
                count = 8,
                cost = 4,
                currency = "iron",
            }),
            table.freeze({
                id = "slime",
                kind = "item",
                item = "slime",
                count = 4,
                cost = 8,
                currency = "iron",
            }),
            table.freeze({
                id = "planks",
                kind = "item",
                item = "planks",
                count = 16,
                cost = 4,
                currency = "gold",
            }),
            table.freeze({
                id = "sponge",
                kind = "item",
                item = "sponge",
                count = 4,
                cost = 3,
                currency = "gold",
            }),
            (offer({
                id = "obsidian",
                kind = "item",
                item = "obsidian",
                count = 4,
                cost = 4,
                currency = "emerald",
            })),
        },
    },
    {
        id = "weapons",
        name = "Weapons",
        icon = "icon_sword_iron",
        offers = {
            table.freeze({
                id = "sword_stone",
                kind = "sword",
                item = "sword_stone",
                count = 1,
                cost = 10,
                currency = "iron",
            }),
            table.freeze({
                id = "sword_iron",
                kind = "sword",
                item = "sword_iron",
                count = 1,
                cost = 7,
                currency = "gold",
            }),
            table.freeze({
                id = "sword_diamond",
                kind = "sword",
                item = "sword_diamond",
                count = 1,
                cost = 4,
                currency = "emerald",
            }),
            table.freeze({
                id = "sword_netherite",
                kind = "sword",
                item = "sword_netherite",
                count = 1,
                cost = 8,
                currency = "emerald",
            }),
            table.freeze({
                id = "stick_knockback",
                kind = "item",
                item = "stick_knockback",
                count = 1,
                cost = 5,
                currency = "gold",
            }),
            table.freeze({
                id = "bow",
                kind = "item",
                item = "bow",
                count = 1,
                cost = 12,
                currency = "gold",
            }),
            table.freeze({
                id = "bow_power",
                kind = "item",
                item = "bow_power",
                count = 1,
                cost = 20,
                currency = "gold",
            }),
            table.freeze({
                id = "bow_punch",
                kind = "item",
                item = "bow_punch",
                count = 1,
                cost = 6,
                currency = "emerald",
            }),
            table.freeze({
                id = "crossbow_light",
                kind = "item",
                item = "crossbow_light",
                count = 1,
                cost = 6,
                currency = "gold",
                kit = "kit_archer",
            }),
            table.freeze({
                id = "crossbow_heavy",
                kind = "item",
                item = "crossbow_heavy",
                count = 1,
                cost = 16,
                currency = "gold",
                kit = "kit_archer",
            }),
            (offer({
                id = "arrow",
                kind = "item",
                item = "arrow",
                count = 8,
                cost = 2,
                currency = "gold",
            })),
        },
    },
    {
        id = "armor",
        name = "Armor",
        icon = "icon_armor_iron",
        offers = {
            table.freeze({
                id = "armor_chain",
                kind = "armor",
                armor = 2,
                cost = 24,
                currency = "iron",
                icon = "icon_armor_chain",
                name = "Chainmail Armor",
                description = "Permanent. Kept on death.",
            }),
            table.freeze({
                id = "armor_iron",
                kind = "armor",
                armor = 3,
                cost = 12,
                currency = "gold",
                icon = "icon_armor_iron",
                name = "Iron Armor",
                description = "Permanent. Kept on death.",
            }),
            (offer({
                id = "armor_diamond",
                kind = "armor",
                armor = 4,
                cost = 6,
                currency = "emerald",
                icon = "icon_armor_diamond",
                name = "Diamond Armor",
                description = "Permanent. Kept on death.",
            })),
        },
    },
    {
        id = "tools",
        name = "Tools",
        icon = "icon_pickaxe_iron",
        offers = {
            table.freeze({
                id = "pickaxe",
                kind = "pickaxe",
                cost = 10,
                currency = "iron",
                name = "Pickaxe",
                description = "+1 tier per buy. Drops a tier on death.",
            }),
            table.freeze({
                id = "axe",
                kind = "axe",
                cost = 10,
                currency = "iron",
                name = "Axe",
                description = "+1 tier per buy. Drops a tier on death.",
            }),
            (offer({
                id = "shears",
                kind = "shears",
                item = "shears",
                cost = 20,
                currency = "iron",
                description = "Permanent. Kept on death.",
            })),
        },
    },
    {
        id = "utility",
        name = "Utility",
        icon = "icon_tnt",
        offers = {
            table.freeze({
                id = "golden_apple",
                kind = "item",
                item = "golden_apple",
                count = 1,
                cost = 3,
                currency = "gold",
            }),
            table.freeze({
                id = "bedbug",
                kind = "item",
                item = "bedbug",
                count = 1,
                cost = 24,
                currency = "iron",
            }),
            table.freeze({
                id = "dream_defender",
                kind = "item",
                item = "dream_defender",
                count = 1,
                cost = 120,
                currency = "iron",
            }),
            table.freeze({
                id = "fireball",
                kind = "item",
                item = "fireball",
                count = 1,
                cost = 40,
                currency = "iron",
            }),
            table.freeze({
                id = "tnt",
                kind = "item",
                item = "tnt",
                count = 1,
                cost = 4,
                currency = "gold",
            }),
            table.freeze({
                id = "water_bucket",
                kind = "item",
                item = "water_bucket",
                count = 1,
                cost = 3,
                currency = "gold",
            }),
            table.freeze({
                id = "milk",
                kind = "item",
                item = "milk",
                count = 1,
                cost = 4,
                currency = "gold",
            }),
            table.freeze({
                id = "bridge_egg",
                kind = "item",
                item = "bridge_egg",
                count = 1,
                cost = 1,
                currency = "emerald",
            }),
            table.freeze({
                id = "popup_tower",
                kind = "item",
                item = "popup_tower",
                count = 1,
                cost = 24,
                currency = "iron",
            }),
            table.freeze({
                id = "ender_pearl",
                kind = "item",
                item = "ender_pearl",
                count = 1,
                cost = 4,
                currency = "emerald",
            }),
            table.freeze({
                id = "potion_invisibility",
                kind = "item",
                item = "potion_invisibility",
                count = 1,
                cost = 2,
                currency = "emerald",
            }),
            table.freeze({
                id = "potion_jump",
                kind = "item",
                item = "potion_jump",
                count = 1,
                cost = 1,
                currency = "emerald",
            }),
            table.freeze({
                id = "potion_speed",
                kind = "item",
                item = "potion_speed",
                count = 1,
                cost = 1,
                currency = "emerald",
            }),
            (offer({
                id = "tracker",
                kind = "item",
                item = "tracker",
                count = 1,
                cost = 2,
                currency = "emerald",
            })),
        },
    },
}
local u330 = {
    pickaxe = {
        {cost = 10, currency = "iron"},
        {cost = 10, currency = "iron"},
        {cost = 3, currency = "gold"},
        {cost = 6, currency = "gold"},
        {cost = 6, currency = "emerald"},
    },
    axe = {
        {cost = 10, currency = "iron"},
        {cost = 10, currency = "iron"},
        {cost = 3, currency = "gold"},
        {cost = 6, currency = "gold"},
        {cost = 6, currency = "emerald"},
    },
}
local u331 = {
    {
        id = "sharpness",
        name = "Sharpened Swords",
        description = "Sharpness I on team swords and axes.",
        icon = "icon_sword_iron",
        solo = {4},
        team = {8},
    },
    {
        id = "protection",
        name = "Reinforced Armor",
        description = "+1 Protection on team armor per tier.",
        icon = "icon_armor_iron",
        solo = {2, 4, 8, 16},
        team = {5, 10, 20, 30},
    },
    {
        id = "haste",
        name = "Maniac Miner",
        description = "Team Haste: mine 20% faster, swing faster.",
        icon = "icon_pickaxe_gold",
        solo = {2, 4},
        team = {4, 6},
    },
    {
        id = "forge",
        name = "Forge",
        description = "Faster island generator. Emeralds at tier III.",
        icon = "icon_iron",
        solo = {2, 4, 6, 8},
        team = {4, 8, 12, 16},
        levelNames = {"Iron Forge", "Golden Forge", "Emerald Forge", "Molten Forge"},
    },
    {
        id = "healpool",
        name = "Heal Pool",
        description = "Regeneration around your base.",
        icon = "icon_golden_apple",
        solo = {1},
        team = {3},
    },
    {
        id = "dragon",
        name = "Dragon Buff",
        description = "+1 team dragon in sudden death.",
        icon = "icon_fireball",
        solo = {5},
        team = {5},
    },
}
local u332 = {
    {
        id = "blindness",
        name = "It's a Trap!",
        description = "Blinds and slows an enemy at your bed for 8s.",
        icon = "icon_potion_invisibility",
    },
    {
        id = "fatigue",
        name = "Miner Fatigue",
        description = "Mining Fatigue on an intruder for 10s.",
        icon = "icon_pickaxe_wood",
    },
    {
        id = "alarm",
        name = "Alarm",
        description = "Reveals invisible intruders.",
        icon = "icon_potion_speed",
    },
    {
        id = "counter",
        name = "Counter-Offensive",
        description = "Team Speed and Jump Boost for 15s.",
        icon = "icon_potion_jump",
    },
}
local v2 = {
    CATEGORIES = table.freeze(v1),
    UPGRADES = table.freeze(u331),
    TRAPS = table.freeze(u332),
}
v2.TRAP_COSTS = table.freeze({1, 2, 4})
v2.MAX_TRAPS = 3
local u334 = {}
local v3 = nil
local v4 = nil

for i, j in v1, v3, v4 do
    for k, n in j.offers do
        u334[n.id] = n
    end
end

function v2.offer(a1) -- Line: 367; upvalues: u334 (val); types: a1: string
    return u334[a1]
end

function v2.upgrade(a1) -- Line: 371; upvalues: u331 (val); types: a1: string
    for i, j in u331 do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function v2.trap(a1) -- Line: 380; upvalues: u332 (val); types: a1: string
    for i, j in u332 do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function v2.toolCost(a1, a2) -- Line: 390; upvalues: u330 (val); types: a1: string, a2: number
    local v1 = u330[a1]

    if v1 then
        return v1[a2]
    end

    return nil
end

return table.freeze(v2)