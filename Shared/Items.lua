-- Script path: game:GetService("ReplicatedStorage").Shared.Items
-- Decompile time: 13.74 ms

require(script.Parent.Blocks)

local function item(a1) -- Line: 54; types: a1: table
    return table.freeze(a1)
end

local u6 = {}
u6.wool = table.freeze({
    id = "wool",
    name = "Wool",
    description = "Cheap, fast block for bridging.",
    icon = "block_wool",
    kind = "block",
    stack = 64,
    block = "wool",
    tint = true,
})
u6.endless_wool = table.freeze({
    id = "endless_wool",
    name = "Endless Wool",
    description = "Unlimited wool for this match. Kept on respawn.",
    icon = "block_wool",
    kind = "block",
    stack = 1,
    block = "wool",
    tint = true,
    reusable = true,
})
u6.clay = table.freeze({
    id = "clay",
    name = "Hardened Clay",
    description = "Sturdy bed defence.",
    icon = "block_clay",
    kind = "block",
    stack = 64,
    block = "clay",
    tint = true,
})
u6.glass = table.freeze({
    id = "glass",
    name = "Glass",
    description = "See-through, but shatters easily.",
    icon = "block_glass",
    kind = "block",
    stack = 64,
    block = "glass",
})
u6.blastglass = table.freeze({
    id = "blastglass",
    name = "Blast-Proof Glass",
    description = "Immune to TNT and fireballs.",
    icon = "block_blastglass",
    kind = "block",
    stack = 64,
    block = "blastglass",
})
u6.endstone = table.freeze({
    id = "endstone",
    name = "Blast Stone",
    description = "Resists explosions.",
    icon = "block_endstone",
    kind = "block",
    stack = 64,
    block = "endstone",
})
u6.planks = table.freeze({
    id = "planks",
    name = "Oak Planks",
    description = "Breaks faster with an axe.",
    icon = "block_planks",
    kind = "block",
    stack = 64,
    block = "planks",
})
u6.stonebrick = table.freeze({
    id = "stonebrick",
    name = "Stone Bricks",
    description = "Solid stone defence.",
    icon = "block_stonebrick",
    kind = "block",
    stack = 64,
    block = "stonebrick",
})
u6.obsidian = table.freeze({
    id = "obsidian",
    name = "Obsidian",
    description = "Strongest block. Very slow to break.",
    icon = "block_obsidian",
    kind = "block",
    stack = 64,
    block = "obsidian",
})
u6.ladder = table.freeze({
    id = "ladder",
    name = "Ladder",
    description = "Place on a wall to climb it.",
    icon = "block_ladder",
    kind = "block",
    stack = 64,
    block = "ladder",
})
u6.slime = table.freeze({
    id = "slime",
    name = "Slime Block",
    description = "Bouncy. Cancels fall damage.",
    icon = "block_slime",
    kind = "block",
    stack = 64,
    block = "slime",
})
u6.sword_wood = table.freeze({
    id = "sword_wood",
    name = "Wooden Sword",
    description = "Your starting sword.",
    icon = "icon_sword_wood",
    kind = "sword",
    stack = 1,
    damage = 20,
    tier = 1,
})
u6.sword_stone = table.freeze({
    id = "sword_stone",
    name = "Stone Sword",
    description = "Replaces your sword.",
    icon = "icon_sword_stone",
    kind = "sword",
    stack = 1,
    damage = 25,
    tier = 2,
})
u6.sword_iron = table.freeze({
    id = "sword_iron",
    name = "Iron Sword",
    description = "Replaces your sword.",
    icon = "icon_sword_iron",
    kind = "sword",
    stack = 1,
    damage = 30,
    tier = 3,
})
u6.sword_diamond = table.freeze({
    id = "sword_diamond",
    name = "Diamond Sword",
    description = "Replaces your sword.",
    icon = "icon_sword_diamond",
    kind = "sword",
    stack = 1,
    damage = 35,
    tier = 4,
})
u6.sword_netherite = table.freeze({
    id = "sword_netherite",
    name = "Nether Sword",
    description = "The strongest sword.",
    icon = "icon_sword_netherite",
    kind = "sword",
    stack = 1,
    damage = 40,
    tier = 5,
})
u6.bow = table.freeze({
    id = "bow",
    name = "Bow",
    description = "Needs arrows.",
    icon = "icon_bow",
    kind = "bow",
    stack = 1,
})
u6.bow_power = table.freeze({
    id = "bow_power",
    name = "Bow (Power I)",
    description = "Arrows hit harder.",
    icon = "icon_bow",
    kind = "bow",
    stack = 1,
    power = 1,
})
u6.bow_punch = table.freeze({
    id = "bow_punch",
    name = "Bow (Power I, Punch I)",
    description = "Arrows hit harder and knock back.",
    icon = "icon_bow",
    kind = "bow",
    stack = 1,
    power = 1,
    punch = 1,
})
u6.crossbow_light = table.freeze({
    id = "crossbow_light",
    name = "Light Crossbow",
    description = "Quick to reload. Needs arrows.",
    icon = "icon_bow",
    kind = "bow",
    stack = 1,
    drawTime = 0.45,
    arrowSpeed = 175,
    arrowDamage = 1.6,
})
u6.crossbow_heavy = table.freeze({
    id = "crossbow_heavy",
    name = "Heavy Crossbow",
    description = "Hits harder, reloads slower. Needs arrows.",
    icon = "icon_bow",
    kind = "bow",
    stack = 1,
    drawTime = 1,
    arrowSpeed = 220,
    arrowDamage = 2.6,
})
u6.stick_knockback = table.freeze({
    id = "stick_knockback",
    name = "Knockback Stick",
    description = "Knocks enemies far back.",
    icon = "icon_stick",
    kind = "stick",
    stack = 1,
    knockback = 1,
})
u6.arrow = table.freeze({
    id = "arrow",
    name = "Arrow",
    description = "Ammo for your bow.",
    icon = "icon_arrow",
    kind = "arrow",
    stack = 64,
})
u6.pickaxe_wood = table.freeze({
    id = "pickaxe_wood",
    name = "Wooden Pickaxe",
    description = "Mines stone faster.",
    icon = "icon_pickaxe_wood",
    kind = "pickaxe",
    stack = 1,
    tier = 1,
    tool = "pickaxe",
    damage = 10,
})
u6.pickaxe_iron = table.freeze({
    id = "pickaxe_iron",
    name = "Iron Pickaxe",
    description = "Mines stone faster.",
    icon = "icon_pickaxe_iron",
    kind = "pickaxe",
    stack = 1,
    tier = 3,
    tool = "pickaxe",
    damage = 20,
})
u6.pickaxe_gold = table.freeze({
    id = "pickaxe_gold",
    name = "Golden Pickaxe",
    description = "Very fast mining.",
    icon = "icon_pickaxe_gold",
    kind = "pickaxe",
    stack = 1,
    tier = 5,
    tool = "pickaxe",
    damage = 15,
})
u6.pickaxe_diamond = table.freeze({
    id = "pickaxe_diamond",
    name = "Diamond Pickaxe",
    description = "Mines very fast. Breaks obsidian.",
    icon = "icon_pickaxe_diamond",
    kind = "pickaxe",
    stack = 1,
    tier = 4,
    tool = "pickaxe",
    damage = 25,
})
u6.pickaxe_netherite = table.freeze({
    id = "pickaxe_netherite",
    name = "Nether Pickaxe",
    description = "Fastest mining. Breaks obsidian.",
    icon = "icon_pickaxe_netherite",
    kind = "pickaxe",
    stack = 1,
    tier = 6,
    tool = "pickaxe",
    damage = 30,
})
u6.axe_wood = table.freeze({
    id = "axe_wood",
    name = "Wooden Axe",
    description = "Chops wood faster.",
    icon = "icon_axe_wood",
    kind = "axe",
    stack = 1,
    tier = 1,
    tool = "axe",
    damage = 15,
})
u6.axe_stone = table.freeze({
    id = "axe_stone",
    name = "Stone Axe",
    description = "Chops wood faster.",
    icon = "icon_axe_stone",
    kind = "axe",
    stack = 1,
    tier = 2,
    tool = "axe",
    damage = 20,
})
u6.axe_iron = table.freeze({
    id = "axe_iron",
    name = "Iron Axe",
    description = "Chops wood faster.",
    icon = "icon_axe_iron",
    kind = "axe",
    stack = 1,
    tier = 3,
    tool = "axe",
    damage = 25,
})
u6.axe_diamond = table.freeze({
    id = "axe_diamond",
    name = "Diamond Axe",
    description = "Chops wood very fast.",
    icon = "icon_axe_diamond",
    kind = "axe",
    stack = 1,
    tier = 4,
    tool = "axe",
    damage = 30,
})
u6.axe_netherite = table.freeze({
    id = "axe_netherite",
    name = "Nether Axe",
    description = "Chops wood fastest.",
    icon = "icon_axe_netherite",
    kind = "axe",
    stack = 1,
    tier = 6,
    tool = "axe",
    damage = 35,
})
u6.shears = table.freeze({
    id = "shears",
    name = "Shears",
    description = "Cuts wool fast. Kept on death.",
    icon = "icon_shears",
    kind = "shears",
    stack = 1,
    tool = "shears",
})
u6.tnt = table.freeze({
    id = "tnt",
    name = "TNT",
    description = "Self-lighting. Blows up nearby blocks.",
    icon = "icon_tnt",
    kind = "tnt",
    stack = 64,
})
u6.fireball = table.freeze({
    id = "fireball",
    name = "Fireball",
    description = "Explodes and knocks players back.",
    icon = "icon_fireball",
    kind = "fireball",
    stack = 64,
})
u6.golden_apple = table.freeze({
    id = "golden_apple",
    name = "Golden Apple",
    description = "Heals and gives 2 golden hearts.",
    icon = "icon_golden_apple",
    kind = "golden_apple",
    stack = 64,
})
u6.water_bucket = table.freeze({
    id = "water_bucket",
    name = "Water Bucket",
    description = "Landing in water cancels fall damage.",
    icon = "icon_water_bucket",
    kind = "water_bucket",
    stack = 1,
})
u6.ender_pearl = table.freeze({
    id = "ender_pearl",
    name = "Telepearl",
    description = "Teleports you where it lands.",
    icon = "icon_ender_pearl",
    kind = "ender_pearl",
    stack = 16,
})
u6.bridge_egg = table.freeze({
    id = "bridge_egg",
    name = "Bridge Egg",
    description = "Lays a wool bridge as it flies.",
    icon = "icon_bridge_egg",
    kind = "bridge_egg",
    stack = 16,
})
u6.potion_invisibility = table.freeze({
    id = "potion_invisibility",
    name = "Invisibility Potion",
    description = "Invisible for 30s. Taking damage reveals you.",
    icon = "icon_potion_invisibility",
    kind = "potion",
    stack = 1,
    effect = "invisibility",
    duration = 30,
})
u6.potion_jump = table.freeze({
    id = "potion_jump",
    name = "Jump Boost Potion",
    description = "Jump higher for 45s.",
    icon = "icon_potion_jump",
    kind = "potion",
    stack = 1,
    effect = "jump",
    duration = 45,
})
u6.potion_speed = table.freeze({
    id = "potion_speed",
    name = "Speed Potion",
    description = "Run faster for 45s.",
    icon = "icon_potion_speed",
    kind = "potion",
    stack = 1,
    effect = "speed",
    duration = 45,
})
u6.bedbug = table.freeze({
    id = "bedbug",
    name = "Bedbug",
    description = "Throw to unleash a bug that bites enemies for 15s.",
    icon = "icon_bedbug",
    kind = "ender_pearl",
    stack = 16,
    utility = "bedbug",
})
u6.dream_defender = table.freeze({
    id = "dream_defender",
    name = "Dream Defender",
    description = "Summon a golem to guard your base for 4 min.",
    icon = "icon_dream_defender",
    kind = "bridge_egg",
    stack = 16,
    utility = "dream_defender",
})
u6.sponge = table.freeze({
    id = "sponge",
    name = "Sponge",
    description = "Soaks up nearby water.",
    icon = "block_sponge",
    kind = "block",
    stack = 64,
    block = "sponge",
    utility = "sponge",
})
u6.popup_tower = table.freeze({
    id = "popup_tower",
    name = "Compact Pop-up Tower",
    description = "Builds a wool tower with a ladder inside.",
    icon = "icon_popup_tower",
    kind = "block",
    stack = 16,
    block = "popup_tower",
    utility = "popup_tower",
})
u6.milk = table.freeze({
    id = "milk",
    name = "Milk Bucket",
    description = "Clears effects. Ignore traps for 30s.",
    icon = "icon_milk_bucket",
    kind = "milk",
    stack = 1,
})
u6.tracker = table.freeze({
    id = "tracker",
    name = "Player Tracker",
    description = "Hold to track the nearest alive enemy player.",
    icon = "icon_tracker",
    kind = "tracker",
    stack = 1,
})
u6.iron = table.freeze({
    id = "iron",
    name = "Iron Ingot",
    description = "Item shop currency.",
    icon = "icon_iron",
    kind = "resource",
    stack = 64,
})
u6.gold = table.freeze({
    id = "gold",
    name = "Gold Ingot",
    description = "Item shop currency.",
    icon = "icon_gold",
    kind = "resource",
    stack = 64,
})
u6.diamond = table.freeze({
    id = "diamond",
    name = "Diamond",
    description = "Buys team upgrades and traps.",
    icon = "icon_diamond",
    kind = "resource",
    stack = 64,
})
u6.emerald = table.freeze({
    id = "emerald",
    name = "Emerald",
    description = "Item shop currency.",
    icon = "icon_emerald",
    kind = "resource",
    stack = 64,
})

return table.freeze({
    ALL = table.freeze(u6),
    get = function(a1) -- Line: 576; upvalues: u6 (val); types: a1: string
        return u6[a1]
    end,
    RESOURCES = table.freeze({"iron", "gold", "diamond", "emerald"}),
    RESOURCE_NAMES = table.freeze({iron = "Iron", gold = "Gold", diamond = "Diamond", emerald = "Emerald"}),
    RESOURCE_COLORS = table.freeze({
        iron = Color3.fromRGB(230, 230, 230),
        gold = Color3.fromRGB(255, 210, 60),
        diamond = Color3.fromRGB(80, 230, 220),
        emerald = Color3.fromRGB(60, 220, 100),
    }),
    PICKAXES = table.freeze({"pickaxe_wood", "pickaxe_iron", "pickaxe_gold", "pickaxe_diamond", "pickaxe_netherite"}),
    AXES = table.freeze({"axe_wood", "axe_stone", "axe_iron", "axe_diamond", "axe_netherite"}),
    DIAMOND_TOOL_TIER = 4,
    toolAfterDeath = function(a1, a2) -- Line: 597; types: a1: number, a2: number?
        if a1 <= 1 then
            return a1
        end

        return (math.max(a1 - 1, (math.min(a1, a2 or 0))))
    end,
    ARMOR = table.freeze({
        {
            id = "leather",
            name = "Leather Armor",
            points = 7,
            icon = "",
            color = Color3.fromRGB(150, 96, 56),
        },
        {
            id = "chain",
            name = "Chainmail Armor",
            points = 12,
            icon = "icon_armor_chain",
            color = Color3.fromRGB(130, 134, 142),
        },
        {
            id = "iron",
            name = "Iron Armor",
            points = 15,
            icon = "icon_armor_iron",
            color = Color3.fromRGB(214, 214, 214),
        },
        {
            id = "diamond",
            name = "Diamond Armor",
            points = 20,
            icon = "icon_armor_diamond",
            color = Color3.fromRGB(80, 220, 210),
        },
    }),
})