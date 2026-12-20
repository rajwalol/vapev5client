-- Script path: game:GetService("ReplicatedStorage").Shared.Mastery
-- Decompile time: 16.76 ms

local u0 = {}
u0.TIERS = table.freeze({
    table.freeze({
        tier = 1,
        id = "bronze",
        name = "Bronze",
        xp = 250,
        coins = 300,
        crate = "brawl",
        crateCount = 1,
        color = Color3.fromRGB(205, 127, 50),
    }),
    table.freeze({
        tier = 2,
        id = "silver",
        name = "Silver",
        xp = 750,
        coins = 600,
        crate = "brawl",
        crateCount = 1,
        color = Color3.fromRGB(200, 212, 230),
    }),
    table.freeze({
        tier = 3,
        id = "gold",
        name = "Gold",
        xp = 1800,
        coins = 1200,
        crate = "brawl",
        crateCount = 1,
        color = Color3.fromRGB(255, 210, 60),
    }),
    table.freeze({
        tier = 4,
        id = "diamond",
        name = "Diamond",
        xp = 3500,
        coins = 2500,
        crate = "brawl",
        crateCount = 2,
        color = Color3.fromRGB(78, 224, 255),
    }),
    (table.freeze({
        tier = 5,
        id = "master",
        name = "Master",
        xp = 6500,
        coins = 5000,
        crate = "brawl",
        crateCount = 2,
        color = Color3.fromRGB(214, 110, 255),
    })),
})
u0.MAX_TIER = #u0.TIERS
u0.MAX_XP = u0.TIERS[u0.MAX_TIER].xp
u0.XP = table.freeze({
    matchFinish = 30,
    win = 100,
    kill = 25,
    finalKill = 50,
    bed = 60,
    damagePerPoint = 0.08,
    damageCap = 80,
})
u0.TRACKS = table.freeze({
    table.freeze({
        id = "kit_archer",
        kind = "kit",
        name = "Archer",
        subtitle = "Crossbow & ranged precision",
        icon = "ui_kit_archer",
        masterTitle = "title_master_archer",
    }),
    table.freeze({
        id = "kit_builder",
        kind = "kit",
        name = "Builder",
        subtitle = "Fast bridging & fortress defense",
        icon = "block_wool_yellow",
        goldItem = "skin_builder_gold",
        masterTitle = "title_master_builder",
    }),
    table.freeze({
        id = "kit_miner",
        kind = "kit",
        name = "Miner",
        subtitle = "Generator wealth & bed rushes",
        icon = "icon_pickaxe_diamond",
        goldItem = "skin_miner_gold",
        masterTitle = "title_master_miner",
    }),
    table.freeze({
        id = "kit_medic",
        kind = "kit",
        name = "Medic",
        subtitle = "Team sustain & clutch heals",
        icon = "icon_golden_apple",
        goldItem = "skin_medic_gold",
        masterTitle = "title_master_medic",
    }),
    table.freeze({
        id = "kit_pyro",
        kind = "kit",
        name = "Pyro",
        subtitle = "Fireball mastery & scorch combat",
        icon = "icon_fireball",
        goldItem = "skin_pyro_gold",
        masterTitle = "title_master_pyro",
    }),
    table.freeze({
        id = "kit_reaper",
        kind = "kit",
        name = "Reaper",
        subtitle = "Relentless soul harvesting",
        icon = "icon_sword_netherite",
        masterTitle = "title_master_reaper",
    }),
    table.freeze({
        id = "kit_barbarian",
        kind = "kit",
        name = "Barbarian",
        subtitle = "Unstoppable Rageblade brawls",
        icon = "icon_axe_diamond",
        masterTitle = "title_master_barbarian",
    }),
    table.freeze({
        id = "kit_scout",
        kind = "kit",
        name = "Scout",
        subtitle = "Speed on spawn & kills",
        icon = "icon_potion_speed",
        masterTitle = "title_master_scout",
    }),
    table.freeze({
        id = "kit_trapper",
        kind = "kit",
        name = "Trapper",
        subtitle = "Bed defence & counterattacks",
        icon = "block_obsidian",
        masterTitle = "title_master_trapper",
    }),
    table.freeze({
        id = "kit_frostblade",
        kind = "kit",
        name = "Frostbite",
        subtitle = "Chilling strikes & slows",
        icon = "icon_sword_diamond",
        masterTitle = "title_master_frostblade",
    }),
    table.freeze({
        id = "kit_volt",
        kind = "kit",
        name = "Volt",
        subtitle = "Lightning hits & speed bursts",
        icon = "icon_tnt",
        masterTitle = "title_master_volt",
    }),
    table.freeze({
        id = "kit_phantom",
        kind = "kit",
        name = "Phantom",
        subtitle = "Swift escapes & bed breaks",
        icon = "icon_potion_invisibility",
        masterTitle = "title_master_phantom",
    }),
    table.freeze({
        id = "kit_vanguard",
        kind = "kit",
        name = "Vanguard",
        subtitle = "Extra health on every life",
        icon = "icon_armor_diamond",
        masterTitle = "title_master_vanguard",
    }),
    table.freeze({
        id = "kit_dragonlord",
        kind = "kit",
        name = "Dragonlord",
        subtitle = "Dragon flame & healing on kills",
        icon = "icon_fireball",
        masterTitle = "title_master_dragonlord",
    }),
    table.freeze({
        id = "weapon_sword",
        kind = "weapon",
        name = "Sword",
        subtitle = "Melee eliminations & duels",
        icon = "icon_sword_diamond",
        goldItem = "weapon_master_gold",
        diamondItem = "weapon_master_diamond",
        masterTitle = "title_master_sword",
    }),
    table.freeze({
        id = "weapon_bow",
        kind = "weapon",
        name = "Bow & Crossbow",
        subtitle = "Long-range snipes & void knocks",
        icon = "icon_bow",
        masterTitle = "title_master_bow",
    }),
    table.freeze({
        id = "weapon_fireball",
        kind = "weapon",
        name = "Fireball",
        subtitle = "Explosive bridge blasts & kills",
        icon = "icon_fireball",
        masterTitle = "title_master_fireball",
    }),
    (table.freeze({
        id = "weapon_tnt",
        kind = "weapon",
        name = "TNT & Breaching",
        subtitle = "Bed defenses shattered & blasts",
        icon = "icon_tnt",
        masterTitle = "title_master_tnt",
    })),
})
local u110 = {}

for i, j in u0.TRACKS do
    u110[j.id] = j
end

u0.META = table.freeze({
    table.freeze({
        id = "meta_1",
        required = 1,
        name = "First Mastery",
        description = "Reach Master (Tier 5) on any 1 Kit or Weapon.",
        coins = 1500,
        crate = "brawl",
        crateCount = 2,
    }),
    table.freeze({
        id = "meta_3",
        required = 3,
        name = "Dark Matter Arsenal",
        description = "Reach Master (Tier 5) on 3 Kits or Weapons.",
        coins = 5000,
        crate = "brawl",
        crateCount = 2,
        item = "weapon_master_darkmatter",
    }),
    (table.freeze({
        id = "meta_6",
        required = 6,
        name = "Grand Master",
        description = "Reach Master (Tier 5) on 6 Kits or Weapons.",
        coins = 10000,
        crate = "mythic",
        crateCount = 1,
        item = "title_grand_master",
    })),
})

function u0.get(a1) -- Line: 324; upvalues: u110 (val); types: a1: string
    return u110[a1]
end

function u0.byKind(a1) -- Line: 328; upvalues: u0 (val); types: a1: string
    local v1 = {}

    for i, j in u0.TRACKS do
        if j.kind == a1 then
            table.insert(v1, j)
        end
    end

    return v1
end

function u0.metaById(a1) -- Line: 338; upvalues: u0 (val); types: a1: string
    for i, j in u0.META do
        if j.id == a1 then
            return j
        end
    end

    return nil
end

function u0.tierOf(a1) -- Line: 348; upvalues: u0 (val); types: a1: number
    local v1 = math.max(0, (math.floor(a1)))
    local tier = 0
    local xp = 0

    for i, j in u0.TIERS do
        if not (j.xp <= v1) then
            return tier, j, v1 - xp, j.xp - xp
        else
            tier = j.tier
            xp = j.xp
        end
    end

    return u0.MAX_TIER, nil, 1, 1
end

function u0.tierItem(a1, a2) -- Line: 364; types: a1: table, a2: number
    if a2 == 3 then
        return a1.goldItem
    end

    if a2 == 4 then
        return a1.diamondItem
    end

    if a2 == 5 then
        return a1.masterTitle
    end

    return nil
end

function u0.masteredCount(a1) -- Line: 376; upvalues: u0 (val); types: a1: table?
    local v1

    if not a1 then
        return 0
    end

    local v2 = 0

    for i, j in u0.TRACKS do
        v1 = a1[j.id]

        if v1 and u0.MAX_TIER <= (u0.tierOf(v1.xp)) then
            v2 = v2 + 1
        end
    end

    return v2
end

function u0.readyCount(a1, a2) -- Line: 391; upvalues: u0 (val); types: a1: table?, a2: table?
    local v1 = 0

    if a1 then
        local v2, v3

        for i, j in u0.TRACKS do
            v2 = a1[j.id]

            if v2 then
                v3 = u0.tierOf(v2.xp)

                if (v2.claimedTier or 0) < v3 then
                    v1 = v1 + (v3 - (v2.claimedTier or 0))
                end
            end
        end
    end

    local v4 = u0.masteredCount(a1)
    local v5 = nil
    local v6 = nil

    for k, n in u0.META, v5, v6 do
        if n.required <= v4 then
            if not a2 or not a2[n.id] then
                v1 = v1 + 1
            end
        end
    end

    return v1
end

return table.freeze(u0)