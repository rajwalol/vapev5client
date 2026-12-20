-- Script path: game:GetService("ReplicatedStorage").Shared.Objectives
-- Decompile time: 12.11 ms

local u170 = {DEFEND_RANGE = 3}
u170.LIST = table.freeze({
    {
        id = "iron",
        title = "COLLECT IRON",
        text = "Stand on your base's iron.",
        goal = 4,
        coins = 2,
        xp = 10,
        icon = "icon_iron",
    },
    {
        id = "wool",
        title = "BUY WOOL",
        text = "Talk to the ITEM SHOP keeper.",
        goal = 1,
        coins = 2,
        xp = 10,
        icon = "icon3d_wool",
    },
    {
        id = "defend",
        title = "PROTECT YOUR BED",
        text = "Place blocks around your bed.",
        goal = 5,
        coins = 3,
        xp = 15,
        icon = "icon3d_bed_red",
    },
    {
        id = "sword",
        title = "GET A SWORD",
        text = "Buy a stone sword or better.",
        goal = 1,
        coins = 3,
        xp = 15,
        icon = "icon_sword_stone",
    },
    {
        id = "armor",
        title = "BUY ARMOR",
        text = "Armor is in the ITEM SHOP.",
        goal = 1,
        coins = 3,
        xp = 15,
        icon = "icon_armor_chain",
    },
    {
        id = "diamonds",
        title = "GET DIAMONDS",
        text = "Grab them on diamond islands.",
        goal = 2,
        coins = 5,
        xp = 20,
        icon = "icon_diamond",
    },
    {
        id = "upgrade",
        title = "UPGRADE YOUR TEAM",
        text = "Diamonds go to TEAM UPGRADES.",
        goal = 1,
        coins = 5,
        xp = 20,
        icon = "icon_armor_iron",
    },
    {
        id = "kills",
        title = "GET KILLS",
        text = "Take down 3 enemies.",
        goal = 3,
        coins = 4,
        xp = 20,
        icon = "icon_sword_iron",
    },
    {
        id = "bed",
        title = "BREAK A BED",
        text = "Break an enemy team's bed.",
        goal = 1,
        coins = 8,
        xp = 30,
        icon = "icon3d_bed_red",
    },
    {
        id = "emeralds",
        title = "GET EMERALDS",
        text = "Grab 4 in the middle.",
        goal = 4,
        coins = 4,
        xp = 25,
        icon = "icon_emerald",
    },
    {
        id = "gear",
        title = "BUY DIAMOND GEAR",
        text = "Spend emeralds at ITEM SHOP.",
        goal = 1,
        coins = 5,
        xp = 25,
        icon = "icon_armor_diamond",
    },
    {
        id = "final",
        title = "GET A FINAL KILL",
        text = "Kill an enemy with no bed.",
        goal = 1,
        coins = 8,
        xp = 30,
        icon = "icon_sword_diamond",
    },
    {
        id = "finals",
        title = "FINAL KILLS",
        text = "Knock out 3 enemies for good.",
        goal = 3,
        coins = 6,
        xp = 35,
        icon = "icon_sword_netherite",
    },
    {
        id = "win",
        title = "WIN THE GAME",
        text = "Be the last team standing.",
        goal = 1,
        coins = 8,
        xp = 50,
        icon = "icon_sword_diamond",
    },
})
u170.TUTORIAL = table.freeze({
    {
        id = "iron",
        title = "COLLECT IRON",
        text = "Stand on your forge's iron.",
        goal = 8,
        coins = 10,
        xp = 15,
        icon = "icon_iron",
    },
    {
        id = "wool",
        title = "BUY WOOL",
        text = "Talk to the ITEM SHOP keeper.",
        goal = 1,
        coins = 10,
        xp = 15,
        icon = "icon3d_wool",
    },
    {
        id = "defend",
        title = "PROTECT YOUR BED",
        text = "Place wool around your bed.",
        goal = 4,
        coins = 10,
        xp = 15,
        icon = "icon3d_bed_red",
    },
    {
        id = "sword",
        title = "GET A SWORD",
        text = "The ITEM SHOP sells swords.",
        goal = 1,
        coins = 10,
        xp = 15,
        icon = "icon_sword_stone",
    },
    {
        id = "diamonds",
        title = "BRIDGE TO DIAMONDS",
        text = "Place wool to bridge over.",
        goal = 2,
        coins = 15,
        xp = 20,
        icon = "icon_diamond",
    },
    {
        id = "upgrade",
        title = "UPGRADE YOUR TEAM",
        text = "Diamonds go to TEAM UPGRADES.",
        goal = 1,
        coins = 15,
        xp = 20,
        icon = "icon_armor_iron",
    },
    {
        id = "bed",
        title = "BREAK THEIR BED",
        text = "Bridge over and mine it.",
        goal = 1,
        coins = 25,
        xp = 30,
        icon = "icon3d_bed_red",
    },
    {
        id = "final",
        title = "FINISH THEM",
        text = "No bed: one kill wins it.",
        goal = 1,
        coins = 40,
        xp = 50,
        icon = "icon_sword_diamond",
    },
})
u170.TUTORIAL_SHORT = table.freeze({
    {
        id = "iron",
        title = "COLLECT IRON",
        text = "Stand on your forge's iron.",
        goal = 4,
        coins = 10,
        xp = 15,
        icon = "icon_iron",
    },
    {
        id = "wool",
        title = "BUY WOOL",
        text = "Walk up to the ITEM SHOP.",
        goal = 1,
        coins = 10,
        xp = 15,
        icon = "icon3d_wool",
    },
    {
        id = "bed",
        title = "BREAK THEIR BED",
        text = "Bridge over and mine it.",
        goal = 1,
        coins = 40,
        xp = 50,
        icon = "icon3d_bed_red",
    },
})
u170.TUTORIAL_MICRO = table.freeze({
    {
        id = "iron",
        title = "COLLECT IRON",
        text = "Stand on your forge's iron.",
        goal = 4,
        coins = 10,
        xp = 15,
        icon = "icon_iron",
    },
    {
        id = "place_block",
        title = "PLACE A BLOCK",
        text = "Buy wool, then place a block.",
        goal = 1,
        coins = 40,
        xp = 50,
        icon = "icon3d_wool",
    },
})
u170.FIRST_MATCH = table.freeze({
    {
        id = "iron",
        title = "COLLECT IRON",
        text = "Stand on your forge.",
        goal = 4,
        coins = 5,
        xp = 10,
        icon = "icon_iron",
    },
    {
        id = "wool",
        title = "BUY WOOL",
        text = "ITEM SHOP: Wool for 4 iron.",
        goal = 1,
        coins = 10,
        xp = 15,
        icon = "icon3d_wool",
    },
    {
        id = "fm_cover",
        title = "COVER YOUR BED",
        text = "Fill the 8 glowing blocks.",
        goal = 8,
        coins = 15,
        xp = 20,
        icon = "icon3d_bed_red",
    },
    {
        id = "fm_bridge",
        title = "BRIDGE TO GRAY",
        text = "Place the last 3 blocks.",
        goal = 1,
        coins = 15,
        xp = 20,
        icon = "icon3d_wool",
    },
    {
        id = "fm_neighbor",
        title = "ELIMINATE GRAY",
        text = "Break their bed, then kill.",
        goal = 2,
        coins = 25,
        xp = 30,
        icon = "icon_sword_stone",
    },
})
local freeze_6 = table.freeze
local v1 = {}
local v2 = {}
local v3 = {
    u170.LIST,
    u170.TUTORIAL,
    u170.TUTORIAL_SHORT,
    u170.TUTORIAL_MICRO,
    u170.FIRST_MATCH,
}
local v4 = nil
local v5 = nil

for i, j in v3, v4, v5 do
    for k, n in j do
        if not v2[n.id] then
            v2[n.id] = true
            table.insert(v1, n.id)
        end
    end
end

u170.IDS = freeze_6(v1)
local u71 = {}

for m, i5 in u170.LIST do
    u71[i5.id] = i5
end

local u82 = {}

for i6, i7 in u170.TUTORIAL do
    u82[i7.id] = i7
end

local u94 = {}

for i8, i9 in u170.TUTORIAL_SHORT do
    u94[i9.id] = i9
end

local u106 = {}

for i10, i11 in u170.TUTORIAL_MICRO do
    u106[i11.id] = i11
end

local u118 = {}

for i12, i13 in u170.FIRST_MATCH do
    u118[i13.id] = i13
end

function u170.get(a1) -- Line: 408; upvalues: u71 (val); types: a1: string
    return u71[a1]
end

function u170.listFor(a1) -- Line: 415; upvalues: u170 (val); types: a1: string?
    if a1 == "tutorial" then
        return u170.TUTORIAL
    end

    if a1 == "tutorial_short" then
        return u170.TUTORIAL_SHORT
    end

    if a1 == "tutorial_micro" then
        return u170.TUTORIAL_MICRO
    end

    if a1 == "first_match" then
        return u170.FIRST_MATCH
    end

    return u170.LIST
end

function u170.nameOf(a1) -- Line: 429; upvalues: u170 (val); types: a1: table
    if a1 == u170.TUTORIAL then
        return "tutorial"
    end

    if a1 == u170.TUTORIAL_SHORT then
        return "tutorial_short"
    end

    if a1 == u170.TUTORIAL_MICRO then
        return "tutorial_micro"
    end

    if a1 == u170.FIRST_MATCH then
        return "first_match"
    end

    return nil
end

function u170.isTutorial(a1) -- Line: 443; upvalues: u170 (val); types: a1: table
    local v1 = true

    if a1 ~= u170.TUTORIAL then
        v1 = true

        if a1 ~= u170.TUTORIAL_SHORT then
            v1 = true

            if a1 ~= u170.TUTORIAL_MICRO then
                v1 = a1 == u170.FIRST_MATCH
            end
        end
    end

    return v1
end

function u170.find(a1, a2)
    -- Line: 451
    -- upvalues: u170 (val), u82 (val), u94 (val), u106 (val), u118 (val), u71 (val)
    -- types: a1: table, a2: string
    if a1 == u170.TUTORIAL then
        return u82[a2]
    end

    if a1 == u170.TUTORIAL_SHORT then
        return u94[a2]
    end

    if a1 == u170.TUTORIAL_MICRO then
        return u106[a2]
    end

    if a1 == u170.FIRST_MATCH then
        return u118[a2]
    end

    return u71[a2]
end

function u170.attribute(a1) -- Line: 464; types: a1: string
    return (("Obj_%*"):format(a1))
end

return table.freeze(u170)