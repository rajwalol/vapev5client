-- Script path: game:GetService("ReplicatedStorage").Shared.ShopRobuxItems
-- Decompile time: 22.68 ms

local v1
local u231 = {KEY = "m10_shop_items"}
u231.ARMS = table.freeze({"control", "top1", "top2", "top4"})
u231.PRICE_KEY = "m15_shop_prices_v2"
u231.PRICE_ARMS = table.freeze({"control", "high"})
u231.LIMIT_FOR_ARM = table.freeze({control = 0, top1 = 1, top2 = 2, top4 = 4})
u231.OP_BED_AFTER = 5
u231.OP_BED_UNTIL = 90
u231.OP_BED_ID = "op_bed"
u231.OP_BED_BLOCKS = table.freeze({"obsidian", "endstone", "blastglass"})
u231.BED_SHIELD_ID = "bed_shield"
u231.BED_SHIELD_BLOCKS = table.freeze({"endstone", "blastglass"})
u231.PENDING_TTL = 900

local function offer(a1) -- Line: 78; types: a1: table
    return table.freeze(a1)
end

local v2 = table.freeze({
    table.freeze({
        id = "op_bed",
        category = "blocks",
        name = "OP Bed",
        tier = "opBedHigh",
        robux = 39,
        tag = "-50%",
        kind = "op_bed",
        boostArt = "bedFortress",
        perTeam = 1,
        toastTitle = "OP BED DEFENSE!",
        toastSub = "3-layer Obsidian, Blast Stone & Blast Glass + Alarm Trap",
    }),
    table.freeze({
        id = "obsidian_8",
        category = "blocks",
        name = "Obsidian",
        tier = "tier39",
        robux = 14,
        tag = "-50%",
        kind = "items",
        itemId = "obsidian",
        count = 8,
        toastTitle = "8x OBSIDIAN!",
        toastSub = "Dropped straight into your inventory",
        items = table.freeze({(table.freeze({id = "obsidian", count = 8}))}),
    }),
    table.freeze({
        id = "bed_shield",
        category = "blocks",
        name = "Bed Shield",
        tier = "bedShield",
        robux = 9,
        tag = "QUICK",
        kind = "bed_shield",
        boostArt = "bedFortress",
        perTeam = 1,
        toastTitle = "QUICK BED SHIELD!",
        toastSub = "2-layer Blast Stone & Blast Glass around your bed",
    }),
    table.freeze({
        id = "sword_netherite",
        category = "weapons",
        name = "Netherite Sword",
        tier = "tier59High",
        robux = 29,
        tag = "-50%",
        kind = "sword",
        itemId = "sword_netherite",
        toastTitle = "NETHERITE SWORD!",
        toastSub = "Strongest blade in the match, equipped now",
    }),
    table.freeze({
        id = "sword_diamond",
        category = "weapons",
        name = "Diamond Sword",
        tier = "tier39",
        robux = 14,
        tag = "-50%",
        kind = "sword",
        itemId = "sword_diamond",
        toastTitle = "DIAMOND SWORD!",
        toastSub = "Equipped straight into your hotbar",
    }),
    table.freeze({
        id = "bow_punch",
        category = "weapons",
        name = "Punch Bow",
        tier = "tier39",
        robux = 14,
        tag = "-50%",
        kind = "items",
        itemId = "bow_punch",
        toastTitle = "PUNCH BOW + 16 ARROWS!",
        toastSub = "Ready to knock enemies into the void",
        items = table.freeze({
            table.freeze({id = "bow_punch", count = 1}),
            table.freeze({id = "arrow", count = 16}),
        }),
    }),
    table.freeze({
        id = "stick_kb",
        category = "weapons",
        name = "KB Stick",
        tier = "tier19",
        robux = 4,
        tag = "-50%",
        kind = "items",
        itemId = "stick_knockback",
        toastTitle = "KNOCKBACK STICK!",
        toastSub = "Straight into your inventory",
        items = table.freeze({(table.freeze({id = "stick_knockback", count = 1}))}),
    }),
    table.freeze({
        id = "armor_diamond",
        category = "armor",
        name = "Diamond Armor",
        tier = "tier59High",
        robux = 29,
        tag = "-50%",
        kind = "armor",
        icon = "icon_armor_diamond",
        armor = 4,
        toastTitle = "DIAMOND ARMOR!",
        toastSub = "Permanent Diamond Armor, kept on death",
    }),
    table.freeze({
        id = "armor_iron",
        category = "armor",
        name = "Iron Armor",
        tier = "tier19",
        robux = 4,
        tag = "-50%",
        kind = "armor",
        icon = "icon_armor_iron",
        armor = 3,
        toastTitle = "IRON ARMOR!",
        toastSub = "Permanent Iron Armor, kept on death",
    }),
    table.freeze({
        id = "pickaxe_netherite",
        category = "tools",
        name = "Netherite Pick",
        tier = "tier39",
        robux = 14,
        tag = "-50%",
        kind = "pickaxe",
        itemId = "pickaxe_netherite",
        toolTier = 5,
        toastTitle = "NETHERITE PICKAXE!",
        toastSub = "Max-tier pickaxe — melts Obsidian",
    }),
    table.freeze({
        id = "axe_netherite",
        category = "tools",
        name = "Netherite Axe",
        tier = "tier29",
        robux = 9,
        tag = "-50%",
        kind = "axe",
        itemId = "axe_netherite",
        toolTier = 5,
        toastTitle = "NETHERITE AXE!",
        toastSub = "Max-tier axe — shreds defenses",
    }),
    table.freeze({
        id = "ender_pearl",
        category = "utility",
        name = "Ender Pearl",
        tier = "tier39",
        robux = 14,
        tag = "-50%",
        kind = "items",
        itemId = "ender_pearl",
        count = 1,
        toastTitle = "ENDER PEARL!",
        toastSub = "Instant teleport clutch, ready now",
        items = table.freeze({(table.freeze({id = "ender_pearl", count = 1}))}),
    }),
    table.freeze({
        id = "fireball_4",
        category = "utility",
        name = "Fireball",
        tier = "tier19",
        robux = 4,
        tag = "-50%",
        kind = "items",
        itemId = "fireball",
        count = 4,
        toastTitle = "4x FIREBALLS!",
        toastSub = "Straight into your inventory",
        items = table.freeze({(table.freeze({id = "fireball", count = 4}))}),
    }),
    table.freeze({
        id = "golem_2",
        category = "utility",
        name = "Golem",
        tier = "tier29",
        robux = 9,
        tag = "-50%",
        kind = "items",
        itemId = "dream_defender",
        count = 2,
        toastTitle = "2x DREAM DEFENDERS!",
        toastSub = "Drop your golem squad anywhere",
        items = table.freeze({(table.freeze({id = "dream_defender", count = 2}))}),
    }),
    (offer({
        id = "rush_potions",
        category = "utility",
        name = "Rush Potions",
        tier = "tier29",
        robux = 9,
        tag = "-50%",
        kind = "items",
        itemId = "potion_invisibility",
        count = 3,
        toastTitle = "RUSH POTION KIT!",
        toastSub = "Invisibility + Jump + Speed in your inventory",
        items = table.freeze({
            table.freeze({id = "potion_invisibility", count = 1}),
            table.freeze({id = "potion_jump", count = 1}),
            (table.freeze({id = "potion_speed", count = 1})),
        }),
    })),
})
u231.TIER_FALLBACK = table.freeze({
    opBed = "op_bed",
    opBedHigh = "op_bed",
    opBed49 = "op_bed",
    bedShield = "bed_shield",
    tier19 = "fireball_4",
    tier19High = "fireball_4",
    tier29 = "golem_2",
    tier39 = "ender_pearl",
    tier39High = "ender_pearl",
    tier59 = "sword_netherite",
    tier59High = "sword_netherite",
})
local u232 = {}
local u234 = {}
local v3 = nil
local v4 = nil

for i, j in v2, v3, v4 do
    u232[j.id] = j
    v1 = u234[j.category]

    if not v1 then
        u234[j.category] = {}
    end

    table.insert(v1, j)
end

u231.OFFERS = v2

function u231.get(a1) -- Line: 325; upvalues: u232 (val); types: a1: string
    return u232[a1]
end

function u231.savedKey(a1) -- Line: 329; types: a1: string
    return "rx_" .. a1
end

function u231.limit(a1) -- Line: 333; upvalues: u231 (val); types: a1: string?
    if not a1 then
        return 0
    end

    return u231.LIMIT_FOR_ARM[a1] or 0
end

function u231.active(a1, a2) -- Line: 340; upvalues: u231 (val); types: a1: string?, a2: boolean
    return a2 and 0 < (u231.limit(a1))
end

function u231.forCategory(a1, a2, a3)
    -- Line: 345
    -- upvalues: u231 (val), u234 (val)
    -- types: a1: string, a2: string?, a3: boolean
    if not a3 then
        return {}
    end

    local v1 = u231.limit(a2)

    if v1 <= 0 then
        return {}
    end

    local v2 = u234[a1]

    if not v2 then
        return {}
    end

    local v3 = {}

    for i = 1, (math.min(v1, #v2)) do
        table.insert(v3, v2[i])
    end

    return v3
end

function u231.blocksPick(a1, a2, a3) -- Line: 365; upvalues: u231 (val); types: a1: string?, a2: number, a3: boolean
    if a1 == "upgrade" and a2 < 4 then
        return u231.get(if not (a2 < 3) then "armor_diamond" else "armor_iron")
    end

    if a1 == "bridge" and a3 then
        return u231.get("ender_pearl")
    end

    return nil
end

function u231.tierFor(a1, a2) -- Line: 377; types: a1: table, a2: string?
    if a2 ~= "high" then
        return a1.tier
    end

    if a1.tier ~= "opBedHigh" and a1.tier ~= "opBed" then
        if a1.tier == "tier39" then
            return "tier39High"
        end

        if a1.tier == "tier19" then
            return "tier19High"
        end

        return a1.tier
    end

    return "opBed49"
end

function u231.robuxFor(a1, a2) -- Line: 391; types: a1: table, a2: string?
    if a2 ~= "high" then
        return a1.robux
    end

    if a1.tier ~= "opBedHigh" and a1.tier ~= "opBed" then
        if a1.tier == "tier39" then
            return 19
        end

        if a1.tier == "tier19" then
            return 9
        end

        return a1.robux
    end

    return 49
end

local function tierMatches(a1, a2) -- Line: 404; types: a1: string, a2: string
    if a2 == a1 then
        return true
    end

    if a1 == "tier19High" and a2 == "tier19" then
        return true
    end

    if a1 == "tier39High" and a2 == "tier39" then
        return true
    end

    if a1 ~= "tier59" and a1 ~= "tier59High" then
        return false
    end

    if a2 ~= "tier59" and a2 ~= "tier59High" then
        return false
    end

    return true
end

function u231.resolvePending(a1, a2, a3)
    -- Line: 424
    -- upvalues: u232 (val), u231 (val)
    -- types: a1: string, a2: table?, a3: number
    if a1 ~= "opBed" and a1 ~= "opBedHigh" and a1 ~= "opBed49" then
        local v1

        if a1 == "bedShield" then
            return u232[u231.BED_SHIELD_ID]
        end

        if a2 and a2.tier == a1 then
            v1 = a3 - a2.at

            if v1 <= u231.PENDING_TTL then
                v1 = u232[a2.id]

                if v1 then
                    local tier = v1.tier

                    if if tier ~= a1 then
                        if a1 ~= "tier19High" then
                            if a1 ~= "tier39High" then
                                if a1 == "tier59" then
                                    if tier == "tier59" then true else not (tier ~= "tier59High")
                                else
                                    if a1 ~= "tier59High" then
                                        false
                                    else
                                        if tier == "tier59" then true else not (tier ~= "tier59High")
                            else
                                if tier ~= "tier39" then
                                    if a1 == "tier59" then
                                        if tier == "tier59" then true else not (tier ~= "tier59High")
                                    else
                                        if a1 ~= "tier59High" then
                                            false
                                        else
                                            if tier == "tier59" then true else not (tier ~= "tier59High")
                                else
                                    true
                        else
                            if tier ~= "tier19" then
                                if a1 ~= "tier39High" then
                                    if a1 == "tier59" then
                                        if tier == "tier59" then true else not (tier ~= "tier59High")
                                    else
                                        if a1 ~= "tier59High" then
                                            false
                                        else
                                            if tier == "tier59" then true else not (tier ~= "tier59High")
                                else
                                    if tier ~= "tier39" then
                                        if a1 == "tier59" then
                                            if tier == "tier59" then true else not (tier ~= "tier59High")
                                        else
                                            if a1 ~= "tier59High" then
                                                false
                                            else
                                                if tier == "tier59" then true else not (tier ~= "tier59High")
                                    else
                                        true
                            else
                                true
                    else
                        true then
                        return v1
                    end
                end
            end
        end

        v1 = u231.TIER_FALLBACK[a1]

        if v1 then
            return u232[v1]
        end

        return nil
    end

    return u232[u231.OP_BED_ID]
end

function u231.floatOfferId(a1) -- Line: 446; upvalues: u231 (val); types: a1: boolean
    if a1 then
        return u231.BED_SHIELD_ID
    end

    return u231.OP_BED_ID
end

function u231.showOpBedFloat(a1) -- Line: 451; upvalues: u231 (val); types: a1: table
    if not u231.active(a1.arm, a1.eligible) then
        return false
    end

    if a1.alive and a1.bedAlive and not a1.teamBuilt and not a1.dismissed then
        local v1 = false

        if u231.OP_BED_AFTER <= a1.matchTime then
            v1 = a1.matchTime <= u231.OP_BED_UNTIL
        end

        return v1
    end

    return false
end

function u231.shouldExposeOpBed(a1) -- Line: 470; upvalues: u231 (val); types: a1: table
    local eligible = a1.eligible

    if eligible then
        eligible = a1.alive

        if eligible then
            eligible = a1.bedAlive

            if eligible then
                eligible = false

                if u231.OP_BED_AFTER <= a1.matchTime then
                    eligible = a1.matchTime <= u231.OP_BED_UNTIL
                end
            end
        end
    end

    return eligible
end

local u215 = table.freeze({
    "p2w",
    "pay to win",
    "pay2win",
    "pay 2 win",
    "robux",
    "credit card",
    "moms card",
    "mom's card",
    "unfair",
    "rigged",
    "trash game",
    "bad game",
    "stupid game",
    "hacker",
    "cheater",
    "bought bed",
    "bought pearl",
    "bought sword",
    "bought armor",
})

function u231.isAngerChat(a1) -- Line: 506; upvalues: u215 (val); types: a1: string?
    if type(a1) == "string" and #a1 ~= 0 then
        local v1 = string.lower(a1)

        for i, j in u215 do
            if string.find(v1, j, 1, true) ~= nil then
                return true
            end
        end

        return false
    end

    return false
end

return table.freeze(u231)