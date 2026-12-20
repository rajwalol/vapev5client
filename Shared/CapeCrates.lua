-- Script path: game:GetService("ReplicatedStorage").Shared.CapeCrates
-- Decompile time: 12.83 ms

local u0 = {DUPLICATE_REFUND = 0.4}
local u2 = {
    {
        rarity = "common",
        ids = {"cape_scarlet", "cape_ocean", "cape_checker", "hat_top", "balloon_red", "balloon_sky"},
    },
    {
        rarity = "rare",
        ids = {
            "cape_forest",
            "cape_creeper",
            "cape_honey",
            "cape_ender",
            "hat_propeller",
            "hat_pumpkin",
            "balloon_star",
        },
    },
    {
        rarity = "epic",
        ids = {"cape_flame", "cape_rainbow", "cape_frost", "hat_viking", "balloon_creeper"},
    },
    {rarity = "legendary", ids = {"cape_galaxy", "cape_royal", "hat_crown"}},
}

local function drops(a1) -- Line: 51; upvalues: u2 (val); types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u2, v2, v3 do
        for k, n in j.ids do
            table.insert(
                v1,
                {id = n, weight = v4[j.rarity] or 0, rarity = j.rarity}
            )
        end
    end

    return v1
end

u0.ALL = table.freeze({
    {
        id = "cape_chest",
        name = "Cosmetic Chest",
        coins = 600,
        tint = "orange",
        color = Color3.fromRGB(250, 160, 30),
        drops = drops({common = 20, rare = 12, epic = 7, legendary = 3}),
    },
    {
        id = "epic_cape_chest",
        name = "Epic Cosmetic Chest",
        coins = 2000,
        tint = "purple",
        color = Color3.fromRGB(170, 90, 240),
        drops = drops({common = 12, rare = 28, epic = 50, legendary = 25}),
    },
})

function u0.get(a1) -- Line: 82; upvalues: u0 (val); types: a1: string
    for i, j in u0.ALL do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

local function total(a1) -- Line: 91; types: a1: table
    local v1 = 0

    for i, j in a1.drops do
        v1 = v1 + j.weight
    end

    return v1
end

function u0.roll(a1, a2) -- Line: 99; types: a1: table, a2: userdata?
    local v1 = 0

    for i, j in a1.drops do
        v1 = v1 + j.weight
    end

    local v2 = if not a2 then math.random() * v1 else a2:NextNumber() * v1

    for k, n in a1.drops do
        v2 = v2 - n.weight

        if v2 < 0 then
            return n.id
        end
    end

    return a1.drops[#a1.drops].id
end

function u0.chance(a1, a2) -- Line: 111; types: a1: table, a2: string
    local v1 = 0

    for i, j in a1.drops do
        v1 = v1 + j.weight
    end

    for k, n in a1.drops do
        if n.id == a2 then
            return n.weight / v1
        end
    end

    return 0
end

function u0.rarityChance(a1, a2) -- Line: 121; types: a1: table, a2: string
    local v1 = 0

    for i, j in a1.drops do
        v1 = v1 + j.weight
    end

    local v2 = 0

    for k, n in a1.drops do
        if n.rarity == a2 then
            v2 = v2 + n.weight
        end
    end

    if v1 > 0 then
        return v2 / v1
    end

    return 0
end

function u0.refund(a1) -- Line: 131; upvalues: u0 (val); types: a1: table
    return (math.floor(a1.coins * u0.DUPLICATE_REFUND))
end

return u0